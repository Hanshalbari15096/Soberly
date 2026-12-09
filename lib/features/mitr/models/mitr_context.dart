import 'package:flutter/foundation.dart';

/// A read-only snapshot of the user's own numbers, used by Mitr to answer
/// factual questions ("how many days?", "how much have I saved?") without
/// leaving the device.
///
/// This is the only Mitr input that comes from the local Drift database. It is
/// built on demand at send time, never cached across sessions, and never
/// written to a log.
@immutable
class MitrContextSnapshot {
  const MitrContextSnapshot({
    this.streakDays = 0,
    this.bestStreakDays = 0,
    this.nextMilestoneDays = 0,
    this.moneySaved = 0,
    this.hoursSaved = 0,
    this.cravingsToday = 0,
    this.topTrigger,
    this.goalsDone = 0,
    this.goalsTotal = 0,
    this.nextGoalTitle,
    this.hasQuitDate = false,
  });

  static const empty = MitrContextSnapshot();

  final int streakDays;
  final int bestStreakDays;
  final int nextMilestoneDays;
  final double moneySaved;
  final double hoursSaved;
  final int cravingsToday;

  /// Most frequently logged craving trigger over the last two weeks, as the
  /// stored English key ("Stress"). The UI localises it; here it is only ever
  /// read back to the user inside their own reply.
  final String? topTrigger;

  final int goalsDone;
  final int goalsTotal;
  final String? nextGoalTitle;

  /// False until the user takes a pledge / sets a quit date.
  final bool hasQuitDate;

  int get daysRemaining =>
      nextMilestoneDays <= streakDays ? 0 : nextMilestoneDays - streakDays;

  String get moneyLabel => '₹${moneySaved.round()}';

  String get hoursLabel => '${hoursSaved.round()}';
}
