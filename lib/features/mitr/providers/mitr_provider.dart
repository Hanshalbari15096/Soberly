import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/intent.dart';
import '../models/crisis.dart';
import '../models/chat_message.dart';
import '../models/mitr_context.dart';
import '../services/offline_intent_engine.dart';
import '../services/online_mitr_service.dart';
import '../services/crisis_detector.dart';
import '../services/chat_repository.dart';
import 'mitr_context_provider.dart';
import 'mitr_settings_provider.dart';
import '../../../core/providers.dart';

// Engine providers
final offlineIntentEngineProvider = Provider<OfflineIntentEngine>((ref) {
  return OfflineIntentEngine.instance;
});

/// One long-lived client. It resolves the key at call time from Settings, so
/// saving or clearing a key never rebuilds [ChatController] (which would drop
/// the open conversation).
final onlineMitrServiceProvider = Provider<OnlineMitrService>((ref) {
  return OnlineMitrService(
    keyResolver: () {
      final settings = ref.read(mitrSettingsProvider);
      return settings.isUsable ? settings.apiKey : '';
    },
  );
});

final crisisDetectorProvider = Provider<CrisisDetectorImpl>((ref) {
  return CrisisDetectorImpl.instance;
});

// Repository provider
final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepository(ref.watch(appDatabaseProvider));
});

// Chat state
class ChatState {
  const ChatState({
    this.messages = const [],
    this.isTyping = false,
    this.activeSessionId,
    this.lastCrisisEvent,
    this.error,
    this.isOnlineActive = false,
  });

  final List<ChatMessage> messages;
  final bool isTyping;
  final int? activeSessionId;
  final CrisisEvent? lastCrisisEvent;
  final String? error;
  final bool isOnlineActive;

  static const Object _unset = Object();

  /// [lastCrisisEvent] and [error] accept an explicit `null` to clear them;
  /// omitting them keeps the current value.
  ChatState copyWith({
    List<ChatMessage>? messages,
    bool? isTyping,
    int? activeSessionId,
    Object? lastCrisisEvent = _unset,
    Object? error = _unset,
    bool? isOnlineActive,
  }) =>
      ChatState(
        messages: messages ?? this.messages,
        isTyping: isTyping ?? this.isTyping,
        activeSessionId: activeSessionId ?? this.activeSessionId,
        lastCrisisEvent: identical(lastCrisisEvent, _unset)
            ? this.lastCrisisEvent
            : lastCrisisEvent as CrisisEvent?,
        error: identical(error, _unset) ? this.error : error as String?,
        isOnlineActive: isOnlineActive ?? this.isOnlineActive,
      );
}

class ChatController extends StateNotifier<ChatState> {
  ChatController(
    this._repository,
    this._intentEngine,
    this._crisisDetector, {
    OnlineMitrService? onlineService,
    bool? initialOnlineActive,
    Future<MitrContextSnapshot> Function()? contextReader,
    this.replyDelay = const Duration(milliseconds: 1500),
  })  : _onlineService = onlineService,
        _contextReader = contextReader,
        super(ChatState(
          isOnlineActive:
              initialOnlineActive ?? (onlineService?.isConfigured ?? false),
        ));

  final ChatRepository _repository;
  final OfflineIntentEngine _intentEngine;
  final CrisisDetectorImpl _crisisDetector;
  final OnlineMitrService? _onlineService;

  /// Reads the user's own numbers from local storage. Null in tests, which
  /// keeps them from touching the database.
  final Future<MitrContextSnapshot> Function()? _contextReader;

  /// Pause before an offline or local reply appears, so Mitr feels like it is
  /// taking a moment to read instead of snapping in instantaneously. Crisis
  /// detection never waits on this.
  final Duration replyDelay;

  /// Local id for the bubble that grows while a reply is streaming in. It is
  /// never persisted; the real row replaces it once the stream finishes.
  static const int _streamingMessageId = -1;

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    try {
      // Resume the latest session if one exists so chat history survives restarts.
      final recent = await _repository.getRecentSessions(limit: 1);
      if (recent.isNotEmpty) {
        final sessionId = recent.first.id;
        final messages = await _repository.getMessages(sessionId);
        state = state.copyWith(
          activeSessionId: sessionId,
          messages: messages,
          error: null,
        );
      } else {
        final sessionId = await _repository.createSession();
        state = state.copyWith(activeSessionId: sessionId, error: null);
      }
      _initialized = true;
    } catch (e) {
      // Don't leave the screen half-initialized; surface the error so the
      // chat UI can show a retry instead of silently failing to send.
      state = state.copyWith(error: e.toString());
    }
  }

  void reset() {
    _initialized = false;
    state = ChatState(
      isOnlineActive: _onlineService?.isConfigured ?? false,
    );
  }

  Future<void> loadSession(int sessionId) async {
    final messages = await _repository.getMessages(sessionId);
    state = state.copyWith(
      messages: messages,
      activeSessionId: sessionId,
    );
  }

  Future<void> sendMessage(String text, String locale) async {
    if (text.trim().isEmpty) return;

    final sessionId =
        state.activeSessionId ?? await _repository.createSession();

    // 1. Check for crisis FIRST. This ordering is structural: no reply path
    //    below can run before it, and nothing about it is model-dependent.
    final crisisEvent = await _crisisDetector.detect(text, locale);
    if (crisisEvent != null) {
      // Log user message with crisis flag
      final userMsgId = await _repository.addMessage(
        sessionId: sessionId,
        sender: ChatSender.user,
        message: text,
        isCrisis: true,
      );

      // Create crisis event with message. The user's own words stay in the
      // transcript so the thread doesn't appear to swallow them.
      state = state.copyWith(
        activeSessionId: sessionId,
        messages: [
          ...state.messages,
          ChatMessage(
            id: userMsgId,
            sessionId: sessionId,
            sender: ChatSender.user,
            message: text,
            timestamp: DateTime.now(),
            isCrisis: true,
          ),
        ],
        lastCrisisEvent: CrisisEvent(
          severity: crisisEvent.severity,
          matchedPhrases: crisisEvent.matchedPhrases,
          detectedAt: crisisEvent.detectedAt,
          userMessage: text,
          category: crisisEvent.category,
        ),
      );
      return; // Don't generate Mitr reply for crisis
    }

    // 2. A question about the user's own numbers has an exact, local answer.
    final context = await _readContext();
    final personalReply =
        _intentEngine.getPersonalAnswer(text, locale, context);

    // 3. Classify intent
    final intentResult = await _intentEngine.classify(text, locale);
    final intent = intentResult.isConfident ? intentResult.intent : Intent.unknown;

    // Turn = how many times this intent already came up in the transcript.
    // Counting user rows (not reply rows) keeps the escalation correct even
    // after the session is reloaded from the database.
    final turn = personalReply != null
        ? 0
        : state.messages
            .where((m) =>
                m.sender == ChatSender.user && m.detectedIntent == intent)
            .length;

    // 4. Save user message. A personal question carries no intent chip — it
    //    isn't a support category, it's a lookup. An unresolved message is
    //    stored as `unknown` so repeated off-script turns still rotate through
    //    the honest fallbacks instead of repeating one line.
    final storedIntent = personalReply == null ? intent : null;
    final userMsgId = await _repository.addMessage(
      sessionId: sessionId,
      sender: ChatSender.user,
      message: text,
      detectedIntent: storedIntent,
      isCrisis: false,
    );

    final userMessage = ChatMessage(
      id: userMsgId,
      sessionId: sessionId,
      sender: ChatSender.user,
      message: text,
      detectedIntent: storedIntent,
      timestamp: DateTime.now(),
    );

    final priorMessages = List<ChatMessage>.from(state.messages);

    final startedAt = DateTime.now();

    state = state.copyWith(
      activeSessionId: sessionId,
      messages: [...priorMessages, userMessage],
      isTyping: true,
    );

    if (personalReply != null) {
      await _waitRemainingDelay(startedAt);
      if (!mounted) return;
      await _saveReply(sessionId: sessionId, reply: personalReply);
      return;
    }

    // 5. Online LLM when the user opted in and a key is configured. Streaming
    //    keeps the bubble alive token by token; any failure falls through.
    //    Only this conversation is sent — no tracker, journal or assessment
    //    data is attached, and progress questions were already answered above.
    if (_onlineService != null && _onlineService.isConfigured) {
      final streamed = await _streamOnlineReply(
        sessionId: sessionId,
        text: text,
        locale: locale,
        priorMessages: priorMessages,
      );
      if (streamed) return;
    }

    // 6. Offline engine — the floor that always works, with no network.
    await _waitRemainingDelay(startedAt);
    if (!mounted) return;
    final reply = _intentEngine.getReply(intent, locale, turn: turn);
    await _saveReply(sessionId: sessionId, reply: reply, intent: intent);
  }

  Future<void> _waitRemainingDelay(DateTime startedAt) async {
    if (replyDelay <= Duration.zero) return;
    final elapsed = DateTime.now().difference(startedAt);
    final remaining = replyDelay - elapsed;
    if (remaining > Duration.zero) {
      await Future<void>.delayed(remaining);
    }
  }

  Future<MitrContextSnapshot> _readContext() async {
    final reader = _contextReader;
    if (reader == null) return MitrContextSnapshot.empty;
    try {
      return await reader();
    } catch (_) {
      return MitrContextSnapshot.empty;
    }
  }

  Future<void> _saveReply({
    required int sessionId,
    required String reply,
    Intent? intent,
    bool online = false,
  }) async {
    try {
      final mitrMsgId = await _repository.addMessage(
        sessionId: sessionId,
        sender: ChatSender.mitr,
        message: reply,
      );

      final mitrMessage = ChatMessage(
        id: mitrMsgId,
        sessionId: sessionId,
        sender: ChatSender.mitr,
        message: reply,
        detectedIntent: intent,
        timestamp: DateTime.now(),
      );

      state = state.copyWith(
        messages: [...state.messages, mitrMessage],
        isTyping: false,
        isOnlineActive: online,
      );
    } catch (e) {
      // Never leave the composer stuck on its typing indicator.
      state = state.copyWith(
        isTyping: false,
        error: e.toString(),
        isOnlineActive: online,
      );
    }
  }

  /// Streams an online reply into a single growing bubble.
  ///
  /// Returns true when text was produced (and persisted), false when the
  /// caller should fall back to the offline engine.
  Future<bool> _streamOnlineReply({
    required int sessionId,
    required String text,
    required String locale,
    required List<ChatMessage> priorMessages,
  }) async {
    final service = _onlineService!;
    final buffer = StringBuffer();
    var inserted = false;

    void upsertBubble(String value) {
      final bubble = ChatMessage(
        id: _streamingMessageId,
        sessionId: sessionId,
        sender: ChatSender.mitr,
        message: value,
        timestamp: DateTime.now(),
      );
      final messages = inserted
          ? [
              for (final message in state.messages)
                if (message.id == _streamingMessageId) bubble else message,
            ]
          : [...state.messages, bubble];
      inserted = true;
      state = state.copyWith(messages: messages, isTyping: true);
    }

    try {
      await for (final delta in service.streamReply(
        userMessage: text,
        locale: locale,
        recentMessages: priorMessages,
      )) {
        buffer.write(delta);
        upsertBubble(buffer.toString());
      }
    } catch (_) {
      // Partial text is still worth keeping; an empty one falls back below.
    }

    final reply = buffer.toString().trim();
    if (reply.isEmpty) {
      if (inserted) {
        state = state.copyWith(
          messages: [
            for (final message in state.messages)
              if (message.id != _streamingMessageId) message,
          ],
        );
      }
      return false;
    }

    // Swap the throwaway bubble for the persisted row so the transcript
    // survives a restart with the same text the user just read.
    try {
      final id = await _repository.addMessage(
        sessionId: sessionId,
        sender: ChatSender.mitr,
        message: reply,
      );
      final persisted = ChatMessage(
        id: id,
        sessionId: sessionId,
        sender: ChatSender.mitr,
        message: reply,
        timestamp: DateTime.now(),
      );
      state = state.copyWith(
        messages: [
          for (final message in state.messages)
            if (message.id != _streamingMessageId) message,
          persisted,
        ],
        isTyping: false,
        isOnlineActive: true,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isTyping: false,
        error: e.toString(),
        isOnlineActive: true,
      );
      return true;
    }
  }

  Future<void> loadHistory(int sessionId) async {
    final messages = await _repository.getMessages(sessionId);
    state = state.copyWith(
      messages: messages,
      activeSessionId: sessionId,
    );
  }

  Future<void> clearCrisis() async {
    state = state.copyWith(lastCrisisEvent: null);
  }
}

final chatControllerProvider =
    StateNotifierProvider<ChatController, ChatState>((ref) {
  final repository = ref.read(chatRepositoryProvider);
  final intentEngine = ref.read(offlineIntentEngineProvider);
  final crisisDetector = ref.read(crisisDetectorProvider);
  final onlineService = ref.read(onlineMitrServiceProvider);
  final contextReader = ref.read(mitrContextReaderProvider);
  return ChatController(
    repository,
    intentEngine,
    crisisDetector,
    onlineService: onlineService,
    contextReader: contextReader.read,
  );
});

// Initialize engines
final mitrInitializerProvider = FutureProvider<void>((ref) async {
  await OfflineIntentEngine.instance.initialize();
  await CrisisDetectorImpl.instance.initialize();
});

/// Whether online Mitr is usable right now (opted in *and* key present).
/// Offline Mitr works without this; no user content is sent unless the user
/// has explicitly enabled online mode in Settings.
final mitrOnlineConfiguredProvider = Provider<bool>((ref) {
  return ref.watch(mitrOnlineEnabledProvider);
});
