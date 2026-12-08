import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/intent.dart';
import '../models/crisis.dart';
import '../models/chat_message.dart';
import '../services/offline_intent_engine.dart';
import '../services/online_mitr_service.dart';
import '../services/crisis_detector.dart';
import '../services/chat_repository.dart';
import '../../../core/providers.dart';

// Engine providers
final offlineIntentEngineProvider = Provider<OfflineIntentEngine>((ref) {
  return OfflineIntentEngine.instance;
});

final onlineMitrServiceProvider = Provider<OnlineMitrService>((ref) {
  return OnlineMitrService();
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
  })  : _onlineService = onlineService,
        super(ChatState(
          isOnlineActive:
              initialOnlineActive ?? (onlineService?.isConfigured ?? false),
        ));

  final ChatRepository _repository;
  final OfflineIntentEngine _intentEngine;
  final CrisisDetectorImpl _crisisDetector;
  final OnlineMitrService? _onlineService;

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

    // 1. Check for crisis FIRST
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

    // 2. Classify intent
    final intentResult = await _intentEngine.classify(text, locale);

    // 3. Save user message
    final userMsgId = await _repository.addMessage(
      sessionId: sessionId,
      sender: ChatSender.user,
      message: text,
      detectedIntent: intentResult.isConfident ? intentResult.intent : null,
      isCrisis: false,
    );

    final userMessage = ChatMessage(
      id: userMsgId,
      sessionId: sessionId,
      sender: ChatSender.user,
      message: text,
      detectedIntent: intentResult.isConfident ? intentResult.intent : null,
      timestamp: DateTime.now(),
    );

    final priorMessages = List<ChatMessage>.from(state.messages);

    state = state.copyWith(
      activeSessionId: sessionId,
      messages: [...priorMessages, userMessage],
      isTyping: true,
    );

    // 4. Generate Mitr reply (try online LLM when key is configured, fall back offline).
    final intent =
        intentResult.isConfident ? intentResult.intent : Intent.checkIn;
    String? onlineReply;
    if (_onlineService != null && _onlineService.isConfigured) {
      onlineReply = await _onlineService.generateReply(
        userMessage: text,
        locale: locale,
        recentMessages: priorMessages,
      );
    }
    final usedOnline = onlineReply != null && onlineReply.trim().isNotEmpty;
    final reply = usedOnline
        ? onlineReply.trim()
        : _intentEngine.getReply(intent, locale);

    try {
      // Save Mitr reply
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
        isOnlineActive: usedOnline,
      );
    } catch (e) {
      // Never leave the composer stuck on its typing indicator.
      state = state.copyWith(
        isTyping: false,
        error: e.toString(),
        isOnlineActive: usedOnline,
      );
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
  return ChatController(
    repository,
    intentEngine,
    crisisDetector,
    onlineService: onlineService,
  );
});

// Initialize engines
final mitrInitializerProvider = FutureProvider<void>((ref) async {
  await OfflineIntentEngine.instance.initialize();
  await CrisisDetectorImpl.instance.initialize();
});

/// Whether an online Mitr API key is configured (via --dart-define).
/// Offline Mitr works without this; no user content is sent unless an online
/// Mitr client is explicitly used.
final mitrOnlineConfiguredProvider = Provider<bool>((ref) {
  return ref.watch(onlineMitrServiceProvider).isConfigured;
});
