import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;

import '../models/chat_message.dart';
import 'mitr_config.dart';

/// Optional online LLM service for Mitr (Groq / xAI Grok OpenAI-compatible API).
///
/// Designed with strict offline-first fallback: returns `null` on missing key,
/// offline connectivity, timeout, or any HTTP/parse failure so [ChatController]
/// immediately falls back to [OfflineIntentEngine].
class OnlineMitrService {
  OnlineMitrService({
    http.Client? client,
    String? apiKeyOverride,
    Duration timeout = const Duration(seconds: 6),
    Future<bool> Function()? connectivityCheck,
  })  : _client = client ?? http.Client(),
        _apiKeyOverride = apiKeyOverride,
        _timeout = timeout,
        _connectivityCheck = connectivityCheck ?? _defaultConnectivityCheck;

  final http.Client _client;
  final String? _apiKeyOverride;
  final Duration _timeout;
  final Future<bool> Function() _connectivityCheck;

  static Future<bool> _defaultConnectivityCheck() async {
    try {
      final results = await Connectivity().checkConnectivity();
      return results.any((r) => r != ConnectivityResult.none);
    } catch (_) {
      // Tests and desktop runners without connectivity plugin fall through to HTTP.
      return true;
    }
  }

  /// Whether a key is available — from the override or `--dart-define`.
  ///
  /// When false the controller skips this service entirely and Mitr stays
  /// offline, so a checkout with no key never attempts an outbound call.
  bool get isConfigured =>
      (_apiKeyOverride ?? MitrConfig.groqApiKey).trim().isNotEmpty;

  /// Generates a brief empathetic response, or `null` to trigger offline fallback.
  Future<String?> generateReply({
    required String userMessage,
    required String locale,
    List<ChatMessage> recentMessages = const [],
  }) async {
    final apiKey = (_apiKeyOverride ?? MitrConfig.groqApiKey).trim();
    if (apiKey.isEmpty) return null;

    if (!await _connectivityCheck()) {
      return null;
    }

    final baseUrl =
        MitrConfig.resolveBaseUrl(apiKey).replaceAll(RegExp(r'/+$'), '');
    final model = MitrConfig.resolveModel(apiKey);
    final uri = Uri.parse('$baseUrl/chat/completions');

    final historyTurns = recentMessages
        .where((m) => !m.isCrisis && m.message.trim().isNotEmpty)
        .toList();
    final startIndex = historyTurns.length > 6 ? historyTurns.length - 6 : 0;

    final messages = <Map<String, String>>[
      {'role': 'system', 'content': _buildSystemPrompt(locale)},
      for (final msg in historyTurns.sublist(startIndex))
        {
          'role': msg.sender == ChatSender.user ? 'user' : 'assistant',
          'content': msg.message.trim(),
        },
      {'role': 'user', 'content': userMessage.trim()},
    ];

    try {
      final response = await _client
          .post(
            uri,
            headers: {
              'Authorization': 'Bearer $apiKey',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'model': model,
              'messages': messages,
              'temperature': 0.65,
              'max_tokens': 220,
            }),
          )
          .timeout(_timeout);

      if (response.statusCode < 200 || response.statusCode >= 300) {
        return null;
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
- Celebrate honest check-ins and recovery progress without shaming slips.''';
  }
}
