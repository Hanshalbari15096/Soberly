import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../craving/providers/craving_providers.dart';
import '../onboarding/screens/persona_screen.dart';
import '../risk/models/risk_event.dart';
import '../risk/providers/risk_providers.dart';
import '../trackers/providers/tracker_providers.dart';

/// What today's Home card should lead with.
enum RecommendationKind {
  /// Risk signals are high or critical: suggest a down-regulation exercise.
  riskHigh,

  /// Risk is elevated: point at the user's own plan.
  riskElevated,

  /// A recurring trigger is known: rehearse the response.
  trigger,

  /// Persona-based suggestions when nothing more urgent is known.
  awareness,
  supporter,
  recovery,
}

class Recommendation {
  const Recommendation({
    required this.kind,
    this.trigger,
    this.streakDays = 0,
  });

  final RecommendationKind kind;

  /// Stored trigger key ("Stress", "Boredom", …), localized by the widget.
  final String? trigger;

  final int streakDays;
}

/// Picks one suggestion for today.
///
/// Order of precedence: an active risk signal, then the user's most frequent
/// recent trigger, then the persona. Deliberately rule-based and local — there
/// is no model call and nothing is logged.
final dailyRecommendationProvider = Provider<Recommendation>((ref) {
  final persona = ref.watch(selectedPersonaProvider);
  final risk = ref.watch(riskEventProvider('current_user')).valueOrNull;
  final trigger = ref.watch(topCravingTriggerProvider).valueOrNull;
  final streak = ref.watch(recoveryStatsProvider).valueOrNull?.streakDays ?? 0;

  if (risk != null &&
      (risk.riskLevel == RiskLevel.high ||
          risk.riskLevel == RiskLevel.critical)) {
    return Recommendation(
        kind: RecommendationKind.riskHigh, streakDays: streak);
  }
  if (risk != null && risk.riskLevel == RiskLevel.elevated) {
    return Recommendation(
      kind: RecommendationKind.riskElevated,
      streakDays: streak,
    );
  }
  if (trigger != null && trigger.isNotEmpty) {
    return Recommendation(
      kind: RecommendationKind.trigger,
      trigger: trigger,
      streakDays: streak,
    );
  }

  return Recommendation(
    kind: switch (persona) {
      Persona.awareness => RecommendationKind.awareness,
      Persona.supporter => RecommendationKind.supporter,
      _ => RecommendationKind.recovery,
    },
    streakDays: streak,
  );
});
