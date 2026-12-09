import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:muktipath/features/mitr/models/chat_message.dart';
import 'package:muktipath/features/mitr/models/intent.dart';
import 'package:muktipath/features/mitr/models/mitr_context.dart';
import 'package:muktipath/features/mitr/providers/mitr_provider.dart';
import 'package:muktipath/features/mitr/services/chat_repository.dart';
import 'package:muktipath/features/mitr/services/crisis_detector.dart';
import 'package:muktipath/features/mitr/services/offline_intent_engine.dart';
import 'package:muktipath/features/mitr/services/online_mitr_service.dart';

/// In-memory stand-in for the Drift-backed repository.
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

const _snapshot = MitrContextSnapshot(
  streakDays: 12,
  bestStreakDays: 20,
  nextMilestoneDays: 14,
  moneySaved: 420,
  hoursSaved: 6,
  cravingsToday: 2,
  topTrigger: 'Stress',
  goalsDone: 1,
  goalsTotal: 4,
  nextGoalTitle: 'Walk after dinner',
  hasQuitDate: true,
);

ChatController _offlineController({
  MitrContextSnapshot context = MitrContextSnapshot.empty,
}) {
  return ChatController(
    _FakeChatRepository(),
    OfflineIntentEngine.instance,
    CrisisDetectorImpl.instance,
    contextReader: () async => context,
  );
}

/// Records whether the online path was used at all. Any key makes
/// `isConfigured` true, so the controller will try the stream.
class _CountingOnlineService extends OnlineMitrService {
  _CountingOnlineService()
      : super(
          apiKeyOverride: 'gsk_unit_test_key',
          connectivityCheck: () async => true,
        );

  int calls = 0;

  @override
  Stream<String> streamReply({
    required String userMessage,
    required String locale,
    List<ChatMessage> recentMessages = const [],
  }) async* {
    calls++;
    yield 'online reply';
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

  final engine = OfflineIntentEngine.instance;

  group('personal answers', () {
    test('a streak question is answered with the local number', () {
      final reply = engine.getPersonalAnswer(
        'how many days is my streak?',
        'en',
        _snapshot,
      );
      expect(reply, isNotNull);
      expect(reply, contains('12'));
      expect(reply, contains('20'));
    });

    test('a craving statement is support, not a cravings count', () {
      // Regression guard: 'craving' is a topic keyword, but without a question
      // shape it must never be answered with statistics.
      expect(
        engine.getPersonalAnswer('I have a craving', 'en', _snapshot),
        isNull,
      );
    });

    test('Hindi streak question works in Devanagari', () {
      final reply = engine.getPersonalAnswer(
        'मेरा सिलसिला कितने दिन का है?',
        'hi',
        _snapshot,
      );
      expect(reply, isNotNull);
      expect(reply, contains('12'));
    });

    test('without a quit date the streak answer defers to the pledge', () {
      final reply = engine.getPersonalAnswer(
        'how many days is my streak?',
        'en',
        MitrContextSnapshot.empty,
      );
      expect(reply, isNotNull);
      expect(reply!.toLowerCase(), contains('pledge'));
    });

    test('an empty plan points at building one', () {
      final reply = engine.getPersonalAnswer(
        'what is my action plan?',
        'en',
        const MitrContextSnapshot(hasQuitDate: true, streakDays: 3),
      );
      expect(reply, isNotNull);
    });
  });

  group('offline conversation', () {
    test('off-script text gets the honest unknown reply, not a check-in', () {
      final unknown = engine.getReply(Intent.unknown, 'en');
      final checkIn = engine.getReply(Intent.checkIn, 'en');
      expect(unknown, isNot(checkIn));
      expect(unknown.toLowerCase(), contains('offline'));
    });

    test('the same intent escalates instead of repeating itself', () {
      final first = engine.getReply(Intent.cravingUrge, 'en', turn: 0);
      final second = engine.getReply(Intent.cravingUrge, 'en', turn: 1);
      expect(first, isNot(second));
    });

    test('every intent has at least one reply in both locales', () {
      for (final intent in Intent.values) {
        expect(engine.getReply(intent, 'en'), isNotEmpty,
            reason: '${intent.key} en');
        expect(engine.getReply(intent, 'hi'), isNotEmpty,
            reason: '${intent.key} hi');
      }
    });
  });

  group('ChatController memory', () {
    test('a personal question is answered from local data and carries no chip',
        () async {
      final controller = _offlineController(context: _snapshot);

      await controller.sendMessage('how many days is my streak?', 'en');

      expect(controller.state.messages.length, 2);
      final userMessage = controller.state.messages.first;
      expect(userMessage.detectedIntent, isNull);
      expect(controller.state.messages.last.message, contains('12'));
    });

    test('two craving messages get two different replies', () async {
      final controller = _offlineController();

      await controller.sendMessage('I have a craving', 'en');
      final first = controller.state.messages.last.message;

      await controller.sendMessage('the craving is still here', 'en');
      final second = controller.state.messages.last.message;

      expect(first, isNot(second));
    });

    test('an unrecognised message is not labelled as a check-in', () async {
      final controller = _offlineController();

      await controller.sendMessage('the bus was late and my shoes are wet', 'en');

      final userMessage = controller.state.messages.first;
      expect(userMessage.detectedIntent, Intent.unknown);
      expect(controller.state.messages.last.message.toLowerCase(),
          contains('offline'));
    });
  });

  group('online routing', () {
    test('a progress question is answered locally, never over the network',
        () async {
      final online = _CountingOnlineService();
      final controller = ChatController(
        _FakeChatRepository(),
        OfflineIntentEngine.instance,
        CrisisDetectorImpl.instance,
        onlineService: online,
        contextReader: () async => _snapshot,
      );

      await controller.sendMessage('how many days is my streak?', 'en');

      expect(online.calls, 0);
      expect(controller.state.messages.last.message, contains('12'));
    });

    test('a streamed reply becomes one persisted bubble, not the placeholder',
        () async {
      final online = _CountingOnlineService();
      final controller = ChatController(
        _FakeChatRepository(),
        OfflineIntentEngine.instance,
        CrisisDetectorImpl.instance,
        onlineService: online,
        contextReader: () async => MitrContextSnapshot.empty,
      );

      await controller.sendMessage('I have a craving', 'en');

      expect(online.calls, 1);
      final replies = controller.state.messages
          .where((m) => m.sender == ChatSender.mitr)
          .toList();
      expect(replies, hasLength(1));
      expect(replies.single.id, greaterThan(0));
      expect(replies.single.message, 'online reply');
      expect(controller.state.isOnlineActive, isTrue);
      expect(controller.state.isTyping, isFalse);
    });
  });

  group('streaming', () {
    test('parses server-sent events into deltas', () async {
      const body = 'data: {"choices":[{"delta":{"content":"Take "}}]}\n'
          'data: {"choices":[{"delta":{"content":"a breath."}}]}\n'
          'data: [DONE]\n';

      final service = OnlineMitrService(
        apiKeyOverride: 'gsk_unit_test_key',
        connectivityCheck: () async => true,
        client: MockClient((_) async => http.Response(body, 200)),
      );

      final chunks = await service
          .streamReply(userMessage: 'hello', locale: 'en')
          .toList();

      expect(chunks, ['Take ', 'a breath.']);
      expect(chunks.join(), 'Take a breath.');
    });

    test('yields nothing when offline so the caller falls back', () async {
      final service = OnlineMitrService(
        apiKeyOverride: 'gsk_unit_test_key',
        connectivityCheck: () async => false,
        client: MockClient((_) async => http.Response('', 200)),
      );

      expect(
        await service.streamReply(userMessage: 'hi', locale: 'en').toList(),
        isEmpty,
      );
    });

    test('no tracker numbers are attached to the online request', () async {
      // Privacy guard: the Settings consent copy says only chat messages are
      // sent. Streak, savings, cravings and plan progress must never appear in
      // the prompt — they are answered locally by the personal-answer engine.
      late Map<String, dynamic> body;
      final service = OnlineMitrService(
        apiKeyOverride: 'gsk_unit_test_key',
        connectivityCheck: () async => true,
        client: MockClient((request) async {
          body = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response(
            'data: {"choices":[{"delta":{"content":"ok"}}]}\n',
            200,
          );
        }),
      );

      await service
          .streamReply(userMessage: 'how am I doing', locale: 'en')
          .toList();

      final messages = body['messages'] as List;
      final serialized = jsonEncode(messages);
      // Distinctive values from the snapshot fixture: a streak of 12, ₹420
      // saved, a "Stress" trigger, and a next goal title.
      expect(serialized, isNot(contains('day 12')));
      expect(serialized, isNot(contains('420')));
      expect(serialized, isNot(contains('Stress')));
      expect(serialized, isNot(contains('Walk after dinner')));

      final system = messages.first as Map;
      expect(system['content'], contains('cannot see'));
    });
  });
}
