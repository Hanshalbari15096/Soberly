import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;

import '../models/chat_message.dart';
import 'mitr_config.dart';

/// Optional online LLM service for Mitr (Groq / xAI Grok OpenAI-compatible API).
///
/// Designed with strict offline-first fallback: returns `null` (or an empty
/// stream) on missing key, offline connectivity, timeout, or any HTTP/parse
/// failure so [ChatController] immediately falls back to
/// [OfflineIntentEngine].
class OnlineMitrService {
  OnlineMitrService({
    http.Client? client,
    String? apiKeyOverride,
    String Function()? keyResolver,
    Duration timeout = const Duration(seconds: 8),
    Future<bool> Function()? connectivityCheck,
  })  : _client = client ?? http.Client(),
        _apiKeyOverride = apiKeyOverride,
        _keyResolver = keyResolver,
        _timeout = timeout,
        _connectivityCheck = connectivityCheck ?? _defaultConnectivityCheck;

  final http.Client _client;
  final String? _apiKeyOverride;

  /// Reads the key at call time so a key entered in Settings takes effect
  /// without rebuilding the chat controller (which would drop the session).
  final String Function()? _keyResolver;

  final Duration _timeout;
  final Future<bool> Function() _connectivityCheck;

  /// How many previous messages are replayed as context. Enough for a real
  /// back-and-forth without sending the whole transcript upstream.
  static const int historyLimit = 12;

  /// Upper bound on a single streamed reply, in characters.
  static const int maxReplyChars = 1200;

  static Future<bool> _defaultConnectivityCheck() async {
    try {
      final results = await Connectivity().checkConnectivity();
      return results.any((r) => r != ConnectivityResult.none);
    } catch (_) {
      // Tests and desktop runners without connectivity plugin fall through to HTTP.
      return true;
    }
  }

  String _resolveKey() {
    final override = _apiKeyOverride?.trim();
    if (override != null && override.isNotEmpty) return override;
    final resolved = _keyResolver?.call().trim();
    if (resolved != null && resolved.isNotEmpty) return resolved;
    return MitrConfig.groqApiKey;
  }

  /// Whether a key is available — from the override, the resolver (Settings),
  /// or `--dart-define`.
  ///
  /// When false the controller skips this service entirely and Mitr stays
  /// offline, so a checkout with no key never attempts an outbound call.
  bool get isConfigured => _resolveKey().isNotEmpty;

  Uri _endpoint(String apiKey) {
    final baseUrl =
        MitrConfig.resolveBaseUrl(apiKey).replaceAll(RegExp(r'/+$'), '');
    return Uri.parse('$baseUrl/chat/completions');
  }

  Map<String, String> _headers(String apiKey) => {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      };

  List<Map<String, String>> _messages({
    required String userMessage,
    required String locale,
    required List<ChatMessage> recentMessages,
  }) {
    final historyTurns = recentMessages
        .where((m) => !m.isCrisis && m.message.trim().isNotEmpty)
        .toList();
    final startIndex = historyTurns.length > historyLimit
        ? historyTurns.length - historyLimit
        : 0;

    return <Map<String, String>>[
      {'role': 'system', 'content': _buildSystemPrompt(locale)},
      for (final msg in historyTurns.sublist(startIndex))
        {
          'role': msg.sender == ChatSender.user ? 'user' : 'assistant',
          'content': msg.message.trim(),
        },
      {'role': 'user', 'content': userMessage.trim()},
    ];
  }

  /// Generates a brief empathetic response, or `null` to trigger offline fallback.
  Future<String?> generateReply({
    required String userMessage,
    required String locale,
    List<ChatMessage> recentMessages = const [],
  }) async {
    final apiKey = _resolveKey();
    if (apiKey.isEmpty) return null;

    if (!await _connectivityCheck()) {
      return null;
    }

    // Try each configured model in turn: providers retire model ids
    // (404 model_not_found), and one dead model must not silently
    // downgrade Mitr to canned offline replies for every message.
    for (final model in MitrConfig.resolveModels(apiKey)) {
      try {
        final response = await _client
            .post(
              _endpoint(apiKey),
              headers: _headers(apiKey),
              body: jsonEncode({
                'model': model,
                'messages': _messages(
                  userMessage: userMessage,
                  locale: locale,
                  recentMessages: recentMessages,
                ),
                'temperature': 0.65,
                'max_tokens': 220,
              }),
            )
            .timeout(_timeout);

        if (response.statusCode == 401 || response.statusCode == 403) {
          return null; // Bad key: retrying other models cannot help.
        }
        if (response.statusCode < 200 || response.statusCode >= 300) {
          continue; // e.g. retired model: try the next one in the chain.
        }

        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is! Map<String, dynamic>) return null;
        final choices = decoded['choices'];
        if (choices is! List || choices.isEmpty) return null;
        final first = choices.first;
        if (first is! Map<String, dynamic>) return null;
        final message = first['message'];
        if (message is! Map<String, dynamic>) return null;
        final content = message['content'];
        if (content is! String) return null;
        final trimmed = content.trim();
        return trimmed.isEmpty ? null : trimmed;
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  /// Streams a reply token by token (server-sent events).
  ///
  /// Yields nothing at all when the key is missing, the device is offline, the
  /// request fails or the body cannot be parsed — the caller treats an empty
  /// stream as "use the offline reply", exactly like [generateReply]'s null.
  Stream<String> streamReply({
    required String userMessage,
    required String locale,
    List<ChatMessage> recentMessages = const [],
  }) async* {
    final apiKey = _resolveKey();
    if (apiKey.isEmpty) return;

    if (!await _connectivityCheck()) return;

    // Same model-chain retry as generateReply: if a model errors before
    // producing anything (e.g. retired id → 404), fall through to the
    // next model instead of emitting an empty stream.
    for (final model in MitrConfig.resolveModels(apiKey)) {
      var emitted = 0;
      try {
        final request = http.Request('POST', _endpoint(apiKey))
          ..headers.addAll(_headers(apiKey))
          ..body = jsonEncode({
            'model': model,
            'messages': _messages(
              userMessage: userMessage,
              locale: locale,
              recentMessages: recentMessages,
            ),
            'temperature': 0.65,
            'max_tokens': 220,
            'stream': true,
          });

        final response = await _client.send(request).timeout(_timeout);
        if (response.statusCode == 401 || response.statusCode == 403) {
          return; // Bad key: retrying other models cannot help.
        }
        if (response.statusCode < 200 || response.statusCode >= 300) {
          continue;
        }

        final lines = response.stream
            .transform(utf8.decoder)
            .transform(const LineSplitter())
            .timeout(_timeout);

        await for (final line in lines) {
          final trimmed = line.trim();
          if (trimmed.isEmpty || !trimmed.startsWith('data:')) continue;
          final payload = trimmed.substring(5).trim();
          if (payload == '[DONE]') break;

          final delta = _extractDelta(payload);
          if (delta == null || delta.isEmpty) continue;

          emitted += delta.length;
          yield delta;
          if (emitted >= maxReplyChars) break;
        }
      } catch (_) {
        // Swallow: a partial reply is still better than an error bubble.
        // An empty one falls through to the next model / offline engine.
      }
      if (emitted > 0) return;
    }
  }

  /// Pulls `choices[0].delta.content` out of one SSE chunk.
  static String? _extractDelta(String payload) {
    try {
      final decoded = jsonDecode(payload);
      if (decoded is! Map<String, dynamic>) return null;
      final choices = decoded['choices'];
      if (choices is! List || choices.isEmpty) return null;
      final first = choices.first;
      if (first is! Map<String, dynamic>) return null;
      final delta = first['delta'];
      if (delta is! Map<String, dynamic>) return null;
      final content = delta['content'];
      return content is String ? content : null;
    } catch (_) {
      return null;
    }
  }

  /// The system prompt is deliberately self-contained: it carries no data from
  /// the user's trackers, journal or assessments. Only the messages in this
  /// conversation leave the phone, which is exactly what the Settings consent
  /// copy promises.
  static String _buildSystemPrompt(String locale) {
    final isHindi = locale.toLowerCase().startsWith('hi');
    final langInstruction = isHindi
        ? 'Reply warmly in natural, simple Hindi (Devanagari, or gentle Hinglish if the user writes in Hinglish).'
        : 'Reply warmly in clear, supportive English.';

    return '''You are Mitr, a warm, non-judgmental AI companion inside the Soberly recovery and substance-awareness app.
$langInstruction

Safety & scope rules:
- You are an AI companion, NOT a doctor, therapist, or medical device.
- Never diagnose conditions, prescribe medication, or give clinical/medical treatment advice.
- Keep replies brief (1-3 empathetic sentences) and practical (craving delay, breathing, reflection, encouragement, or gentle next steps).
- If the user mentions self-harm, severe distress, or a medical emergency, urge them to reach immediate human help via the SOS screen or national helplines 1800-11-0031 / 14416 (Tele-MANAS) / 112.
- Celebrate honest check-ins and recovery progress without shaming slips.
- Ask at most one follow-up question per reply, and only when it helps.
- Never claim to have remembered something the user did not say in this conversation.
- You cannot see the user's streak, savings, cravings or action plan. If they ask about those, say you cannot see their numbers here and point them to the trackers screen.''';
  }
}
