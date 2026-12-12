import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:muktipath/core/app_config.dart';
import 'package:muktipath/features/mitr/models/chat_message.dart';
import 'package:muktipath/features/mitr/models/intent.dart';
import 'package:muktipath/features/mitr/providers/mitr_provider.dart';
import 'package:muktipath/features/mitr/services/chat_repository.dart';
import 'package:muktipath/features/mitr/services/crisis_detector.dart';
import 'package:muktipath/features/mitr/services/mitr_config.dart';
import 'package:muktipath/features/mitr/services/offline_intent_engine.dart';
import 'package:muktipath/features/mitr/services/online_mitr_service.dart';

class _FakeChatRepository implements ChatRepository {
  int _nextSessionId = 1;
  int _nextMsgId = 1;
  final List<ChatMessage> storedMessages = [];

  @override
  Future<int> createSession() async => _nextSessionId++;

  @override
  Future<int> addMessage({
    required int sessionId,
    required ChatSender sender,
    required String message,
    Intent? detectedIntent,
    bool isCrisis = false,
  }) async {
    final id = _nextMsgId++;
    storedMessages.add(ChatMessage(
      id: id,
      sessionId: sessionId,
      sender: sender,
      message: message,
      detectedIntent: detectedIntent,
      isCrisis: isCrisis,
      timestamp: DateTime.now(),
    ));
    return id;
  }

  @override
  Future<List<ChatMessage>> getMessages(int sessionId) async =>
      storedMessages.where((m) => m.sessionId == sessionId).toList();

  @override
  Future<List<ChatSession>> getRecentSessions({int limit = 10}) async => [];

  @override
  Future<ChatSession?> getSession(int id) async => null;

  @override
  Future<void> endSession(int id, {String? summary}) async {}

  @override
  Future<int> getMessageCount(int sessionId) async => storedMessages.length;

  @override
  Future<List<ChatMessage>> getCrisisMessages({int limit = 50}) async =>
      storedMessages.where((m) => m.isCrisis).toList();
}

class _CountingOnlineService extends OnlineMitrService {
  _CountingOnlineService({this.reply})
      : super(
          client: MockClient((_) async => http.Response('{}', 500)),
          connectivityCheck: () async => true,
          // Explicit key: there is no built-in fallback credential any more,
          // so online mode must be opted into.
          apiKeyOverride: 'gsk_unit_test_key',
        );

  final String? reply;
  int callCount = 0;

  @override
  Future<String?> generateReply({
    required String userMessage,
    required String locale,
    List<ChatMessage> recentMessages = const [],
  }) async {
    callCount++;
    return reply;
  }

  @override
  Stream<String> streamReply({
    required String userMessage,
    required String locale,
    List<ChatMessage> recentMessages = const [],
  }) async* {
    callCount++;
    final text = reply;
    if (text == null || text.isEmpty) return;
    // Two chunks so the growing-bubble path is exercised, not just the final
    // persisted message.
    final split = text.length ~/ 2;
    yield text.substring(0, split);
    yield text.substring(split);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final raw = File('assets/data/crisis_phrases.json').readAsStringSync();
    CrisisDetectorImpl.instance
        .loadDataForTest(jsonDecode(raw) as Map<String, dynamic>);
    await OfflineIntentEngine.instance.initialize();
  });

  group('AppConfig & MitrConfig', () {
    test('ships no built-in key and resolves endpoints by prefix', () {
      // No hardcoded fallback: a checkout without --dart-define stays offline,
      // and no credential can leak through the repository or the APK.
      expect(AppConfig.hasGrokApiKey, isFalse);
      expect(MitrConfig.hasOnlineKey, isFalse);

      expect(
        MitrConfig.resolveBaseUrl('gsk_test123'),
        'https://api.groq.com/openai/v1',
      );
      // Groq retired llama-3.3-70b-versatile (404 model_not_found broke
      // every online reply); the chain tries live models in order.
      expect(MitrConfig.resolveModel('gsk_test123'), 'openai/gpt-oss-20b');
      expect(
        MitrConfig.resolveModels('gsk_test123'),
        [
          'openai/gpt-oss-20b',
          'openai/gpt-oss-120b',
          'qwen/qwen3.8-27b',
        ],
      );

      expect(MitrConfig.resolveBaseUrl('xai-test123'), 'https://api.x.ai/v1');
      expect(MitrConfig.resolveModel('xai-test123'), 'grok-3-mini');
    });
  });

  group('OnlineMitrService', () {
    test('posts chat completion and extracts trimmed reply', () async {
      late Uri requestedUri;
      late Map<String, String> requestedHeaders;
      late Map<String, dynamic> requestedBody;

      final service = OnlineMitrService(
        apiKeyOverride: 'gsk_unit_test_key',
        connectivityCheck: () async => true,
        client: MockClient((request) async {
          requestedUri = request.url;
          requestedHeaders = request.headers;
          requestedBody = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response(
            jsonEncode({
              'choices': [
                {
                  'message': {'content': '  Take one calm breath right now.  '},
                }
              ],
            }),
            200,
          );
        }),
      );

      final reply = await service.generateReply(
        userMessage: 'I am having cravings',
        locale: 'en',
        recentMessages: [
          ChatMessage(
            id: 1,
            sessionId: 1,
            sender: ChatSender.user,
            message: 'crisis ignored',
            isCrisis: true,
            timestamp: DateTime.now(),
          ),
          ChatMessage(
            id: 2,
            sessionId: 1,
            sender: ChatSender.user,
            message: 'Hey Mitr',
            timestamp: DateTime.now(),
          ),
        ],
      );

      expect(reply, 'Take one calm breath right now.');
      expect(
        requestedUri.toString(),
        'https://api.groq.com/openai/v1/chat/completions',
      );
      expect(requestedHeaders['Authorization'], 'Bearer gsk_unit_test_key');
      final msgs = requestedBody['messages'] as List;
      // System + 1 non-crisis history + 1 current user turn = 3 messages
      expect(msgs.length, 3);
      expect(
          msgs.any((m) => (m as Map)['content'] == 'crisis ignored'), isFalse);
    });

    test('returns null cleanly when offline or HTTP fails', () async {
      var networkCalled = false;
      final offlineService = OnlineMitrService(
        apiKeyOverride: 'gsk_unit_test_key',
        connectivityCheck: () async => false,
        client: MockClient((_) async {
          networkCalled = true;
          return http.Response('{}', 200);
        }),
      );
      expect(
        await offlineService.generateReply(userMessage: 'hi', locale: 'en'),
        isNull,
      );
      expect(networkCalled, isFalse);

      final errorService = OnlineMitrService(
        apiKeyOverride: 'gsk_unit_test_key',
        connectivityCheck: () async => true,
        client: MockClient((_) async => http.Response('server error', 500)),
      );
      expect(
        await errorService.generateReply(userMessage: 'hi', locale: 'en'),
        isNull,
      );
    });

    test('retries next model when the primary model is retired (404)',
        () async {
      final seenModels = <String>[];
      final service = OnlineMitrService(
        apiKeyOverride: 'gsk_unit_test_key',
        connectivityCheck: () async => true,
        client: MockClient((request) async {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          seenModels.add(body['model'] as String);
          if (seenModels.length == 1) {
            return http.Response(
              jsonEncode({
                'error': {'code': 'model_not_found'},
              }),
              404,
            );
          }
          return http.Response(
            jsonEncode({
              'choices': [
                {
                  'message': {'content': 'Recovered on the second model.'},
                }
              ],
            }),
            200,
          );
        }),
      );

      final reply = await service.generateReply(
        userMessage: 'whats 2+2',
        locale: 'en',
      );
      expect(reply, 'Recovered on the second model.');
      expect(
        seenModels,
        ['openai/gpt-oss-20b', 'openai/gpt-oss-120b'],
      );
    });

    test('streamReply retries next model when the primary model 404s',
        () async {
      var calls = 0;
      final service = OnlineMitrService(
        apiKeyOverride: 'gsk_unit_test_key',
        connectivityCheck: () async => true,
        client: MockClient.streaming((request, byteStream) async {
          calls++;
          if (calls == 1) {
            return http.StreamedResponse(
              Stream.value(utf8.encode('{"error":{"code":"model_not_found"}}')),
              404,
            );
          }
          const sse =
              'data: {"choices":[{"delta":{"content":"Hello "}}]}\n'
              'data: {"choices":[{"delta":{"content":"there"}}]}\n'
              'data: [DONE]\n';
          return http.StreamedResponse(
            Stream.value(utf8.encode(sse)),
            200,
          );
        }),
      );

      final text = await service
          .streamReply(userMessage: 'whats 2+2', locale: 'en')
          .join();
      expect(text, 'Hello there');
      expect(calls, 2);
    });
  });

  group('ChatController online + safety integration', () {
    test('crisis message halts immediately and never calls online API',
        () async {
      final repo = _FakeChatRepository();
      final online = _CountingOnlineService(reply: 'Should never be sent');
      final controller = ChatController(
        repo,
        OfflineIntentEngine.instance,
        CrisisDetectorImpl.instance,
        onlineService: online,
      );

      await controller.sendMessage('I want to kill myself', 'en');

      expect(online.callCount, 0);
      expect(controller.state.lastCrisisEvent, isNotNull);
      expect(controller.state.messages.length, 1);
      expect(controller.state.messages.single.isCrisis, isTrue);
    });

    test('uses online reply when available and falls back offline on null',
        () async {
      final repo = _FakeChatRepository();
      final onlineOk = _CountingOnlineService(reply: 'Online empathetic reply');
      final controller = ChatController(
        repo,
        OfflineIntentEngine.instance,
        CrisisDetectorImpl.instance,
        onlineService: onlineOk,
      );

      await controller.sendMessage('I feel stressed today', 'en');
      expect(onlineOk.callCount, 1);
      expect(controller.state.isOnlineActive, isTrue);
      expect(controller.state.messages.last.message, 'Online empathetic reply');

      final onlineFail = _CountingOnlineService(reply: null);
      final fallbackController = ChatController(
        _FakeChatRepository(),
        OfflineIntentEngine.instance,
        CrisisDetectorImpl.instance,
        onlineService: onlineFail,
      );

      await fallbackController.sendMessage('I have a craving', 'en');
      expect(onlineFail.callCount, 1);
      expect(fallbackController.state.isOnlineActive, isFalse);
      expect(fallbackController.state.messages.length, 2);
      expect(fallbackController.state.messages.last.message, isNotEmpty);
    });
  });
}
