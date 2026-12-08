import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/risk_event.dart';
import '../services/risk_engine.dart';
import '../../../core/providers.dart';
import '../../../app/theme/theme.dart';

final riskEngineProvider = Provider<RiskEngine>((ref) {
  final database = ref.read(appDatabaseProvider);
  return RiskEngine(
    database: database,
  );
});

final riskEventProvider = FutureProvider.family<RiskEvent, String>((ref, userId) async {
  final engine = ref.read(riskEngineProvider);
  final locale = ref.watch(localeProvider).languageCode;
  return engine.computeRisk(userId: userId, locale: locale);
});

final riskHistoryProvider = FutureProvider.family<List<RiskEvent>, String>((ref, userId) async {
  // TODO: Implement from local DB
  return [];
});

final nudgeProvider = StateNotifierProvider<NudgeController, NudgeState>((ref) {
  return NudgeController();
});

class NudgeState {
  const NudgeState({
    this.pendingNudges = const [],
    this.dismissedNudges = const [],
  });

  final List<Nudge> pendingNudges;
  final List<String> dismissedNudges;

  NudgeState copyWith({
    List<Nudge>? pendingNudges,
    List<String>? dismissedNudges,
  }) => NudgeState(
    pendingNudges: pendingNudges ?? this.pendingNudges,
    dismissedNudges: dismissedNudges ?? this.dismissedNudges,
  );
}

@immutable
class Nudge {
  const Nudge({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.priority,
    this.actionLabel,
    this.actionRoute,
    this.expiresAt,
  });

  final String id;
  final NudgeType type;
  final String title;
  final String message;
  final NudgePriority priority;
  final String? actionLabel;
  final String? actionRoute;
  final DateTime? expiresAt;
}

enum NudgeType {
  checkIn,
  cravingLog,
  breathingExercise,
  milestone,
  streakReminder,
  assessmentDue,
  relapseRisk,
  motivational,
  communityStory,
}

enum NudgePriority {
  low,
  medium,
  high,
  urgent,
}

class NudgeController extends StateNotifier<NudgeState> {
  NudgeController() : super(const NudgeState());

  void dismissNudge(String nudgeId) {
    state = state.copyWith(
      dismissedNudges: [...state.dismissedNudges, nudgeId],
      pendingNudges: state.pendingNudges.where((n) => n.id != nudgeId).toList(),
    );
  }

  void addNudge(Nudge nudge) {
    if (state.dismissedNudges.contains(nudge.id)) return;
    state = state.copyWith(
      pendingNudges: [...state.pendingNudges, nudge],
    );
  }

  void clearExpired() {
    final now = DateTime.now();
    state = state.copyWith(
      pendingNudges: state.pendingNudges
          .where((n) => n.expiresAt == null || n.expiresAt!.isAfter(now))
          .toList(),
    );
  }
}