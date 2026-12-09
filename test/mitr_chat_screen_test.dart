import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart' hide Intent;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/features/mitr/models/chat_message.dart';
import 'package:muktipath/features/mitr/models/intent.dart';
import 'package:muktipath/features/mitr/models/mitr_context.dart';
import 'package:muktipath/features/mitr/providers/mitr_provider.dart';
import 'package:muktipath/features/mitr/screens/chat_screen.dart';
import 'package:muktipath/features/mitr/services/chat_repository.dart';
import 'package:muktipath/features/mitr/services/crisis_detector.dart';
import 'package:muktipath/features/mitr/services/offline_intent_engine.dart';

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

/// The breathing orb repeats forever, so `pumpAndSettle` would never settle.
/// Pump a fixed number of frames instead.
Future<void> _pumpFrames(WidgetTester tester, {int frames = 14}) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 60));
  }
}

/// The chat screen reads `GoRouter.of(context).canPop()` for its back button,
/// so the harness has to be a real router rather than a plain `MaterialApp`.
Widget _app(ChatController controller) {
  final router = GoRouter(
    initialLocation: '/mitr',
    routes: [
      GoRoute(path: '/mitr', builder: (_, __) => const ChatScreen()),
    ],
  );

  return ProviderScope(
    overrides: [
      chatControllerProvider.overrideWith((ref) => controller),
    ],
    child: MaterialApp.router(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      routerConfig: router,
    ),
  );
}

ChatController _controller({MitrContextSnapshot context = MitrContextSnapshot.empty}) {
  return ChatController(
    _FakeChatRepository(),
    OfflineIntentEngine.instance,
    CrisisDetectorImpl.instance,
    contextReader: () async => context,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final raw = File('assets/data/crisis_phrases.json').readAsStringSync();
    CrisisDetectorImpl.instance
        .loadDataForTest(jsonDecode(raw) as Map<String, dynamic>);
    await OfflineIntentEngine.instance.initialize();
  });

  testWidgets('empty state offers the new sleep and loneliness openings',
      (tester) async {
    await tester.pumpWidget(_app(_controller()));
    await _pumpFrames(tester);

    expect(find.text('Talk to Mitr'), findsOneWidget);

    // The suggestion list is lazily built, so the later rows only exist once
    // scrolled into view.
    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(find.text("I can't sleep"), 200,
        scrollable: scrollable);
    expect(find.text("I can't sleep"), findsOneWidget);

    await tester.scrollUntilVisible(find.text('I feel alone'), 200,
        scrollable: scrollable);
    expect(find.text('I feel alone'), findsOneWidget);
  });

  testWidgets('a personal question pauses 1.5s before showing the streak answer',
      (tester) async {
    const snapshot = MitrContextSnapshot(
      streakDays: 12,
      bestStreakDays: 20,
      nextMilestoneDays: 14,
      hasQuitDate: true,
    );

    await tester.pumpWidget(_app(_controller(context: snapshot)));
    await _pumpFrames(tester);

    await tester.enterText(find.byType(TextField), 'how many days is my streak?');
    await tester.tap(find.byTooltip('Send'));
    await tester.pump(const Duration(milliseconds: 500));

    // Still thinking before the 1.5s delay elapses.
    expect(find.text('Mitr is thinking...'), findsOneWidget);
    expect(find.textContaining('day 12 of your streak'), findsNothing);

    await tester.pump(const Duration(milliseconds: 1200));
    await _pumpFrames(tester, frames: 4);

    expect(find.text('Mitr is thinking...'), findsNothing);
    expect(
      find.textContaining('day 12 of your streak'),
      findsOneWidget,
    );
  });
}
