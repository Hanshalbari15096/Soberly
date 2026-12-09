import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../action_plan/providers/action_plan_providers.dart';
import '../../craving/providers/craving_providers.dart';
import '../../trackers/providers/tracker_providers.dart';
import '../models/mitr_context.dart';

/// Builds a [MitrContextSnapshot] from local storage, on demand.
///
/// Only read when the user actually sends a message, so a chat screen that is
/// open but idle never touches the database.
class MitrContextReader {
  MitrContextReader(this._ref);

  final Ref _ref;

  Future<MitrContextSnapshot> read() async {
    try {
      final stats = await _ref.read(recoveryStatsProvider.future);
      final cravingsToday = await _ref.read(cravingsTodayProvider.future);
      final topTrigger = await _ref.read(topCravingTriggerProvider.future);

      final calendar = _ref.read(streakCalendarProvider);
      final progress = computeProgressSummary(stats: stats, calendar: calendar);

      final db = _ref.read(appDatabaseProvider);
      final items = await db.select(db.actionPlanItems).get();
      final groups = ActionPlanGroups.from(items);
      final openGoal = groups.goals.where((goal) => !goal.isDone).toList();

      return MitrContextSnapshot(
        streakDays: progress.currentStreakDays,
        bestStreakDays: progress.bestStreakDays,
        nextMilestoneDays: progress.nextMilestoneDays,
        moneySaved: progress.moneySaved,
        hoursSaved: progress.hoursSaved,
        cravingsToday: cravingsToday,
        topTrigger: topTrigger,
        goalsDone: groups.done,
        goalsTotal: groups.total,
        nextGoalTitle: openGoal.isEmpty ? null : openGoal.first.title,
        hasQuitDate: stats.quitDate != null,
      );
    } catch (_) {
      // A missing table or a not-yet-migrated DB must not break chat: the
      // snapshot is an enhancement, the reply is not.
      return MitrContextSnapshot.empty;
    }
  }
}

final mitrContextReaderProvider = Provider<MitrContextReader>((ref) {
  return MitrContextReader(ref);
});
