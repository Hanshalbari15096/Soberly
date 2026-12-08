import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import 'journal_providers.dart';

/// Numbers behind the "weekly insight" card.
///
/// Everything here is derived from tables on the device — there is no model and
/// no upload. The strings live in the widget so this stays a pure data object
/// and the numbers can be unit-tested without localizations.
class WellnessSummary {
  const WellnessSummary({
    this.moodEntries = 0,
    this.averageMood = 0,
    this.previousAverageMood = 0,
    this.cravings = 0,
    this.copingSessions = 0,
    this.checkInDays = 0,
    this.unitsAvoided = 0,
  });

  /// Mood entries inside the window.
  final int moodEntries;

  /// Mean mood (1–5) over the window, 0 when nothing was logged.
  final double averageMood;

  /// Mean mood over the preceding window of equal length.
  final double previousAverageMood;

  final int cravings;
  final int copingSessions;

  /// Distinct days with a check-in, out of the 7-day window.
  final int checkInDays;

  /// Units of nicotine avoided inside the window.
  final int unitsAvoided;

  bool get hasMood => moodEntries > 0;

  /// True when this week is at least as steady as last week, which the copy
  /// phrases as an encouraging result rather than a score.
  bool get isSteady =>
      !hasMood ||
      previousAverageMood == 0 ||
      averageMood >= previousAverageMood;
}

/// Seven-day wellness roll-up for the Trackers insight card and the Home
/// recommendation. Refreshes whenever a journal entry is written, because the
/// journal stream is watched inside.
final wellnessSummaryProvider = FutureProvider<WellnessSummary>((ref) async {
  // Watching the stream means a new entry invalidates this provider for free.
  ref.watch(journalEntriesProvider);

  final db = ref.read(appDatabaseProvider);
  final today = DateTime.now();
  final startOfToday = DateTime(today.year, today.month, today.day);
  final windowStart = startOfToday.subtract(const Duration(days: 6));
  final previousStart = windowStart.subtract(const Duration(days: 7));

  final moods = await db.select(db.journalEntries).get();
  // Filtered in Dart like the moods below: same result, one less drift API
  // surface to depend on, and these tables are small and on-device.
  final cravings = (await db.select(db.cravingLogs).get())
      .where((e) => !e.timestamp.isBefore(windowStart))
      .length;
  final coping = (await db.select(db.copingCompletions).get())
      .where((e) => !e.completedAt.isBefore(windowStart))
      .length;
  final logs = (await db.select(db.nicotineLogs).get())
      .where((e) => !e.timestamp.isBefore(windowStart))
      .toList();

  final windowMoods = moods
      .where((e) => !e.createdAt.isBefore(windowStart))
      .map((e) => e.mood)
      .toList();
  final previousMoods = moods
      .where((e) =>
          !e.createdAt.isBefore(previousStart) &&
          e.createdAt.isBefore(windowStart))
      .map((e) => e.mood)
      .toList();

  final checkInDays = moods
      .where((e) => !e.createdAt.isBefore(windowStart))
      .map((e) => '${e.createdAt.year}-${e.createdAt.month}-${e.createdAt.day}')
      .toSet()
      .length;

  return WellnessSummary(
    moodEntries: windowMoods.length,
    averageMood: _mean(windowMoods),
    previousAverageMood: _mean(previousMoods),
    cravings: cravings,
    copingSessions: coping,
    checkInDays: checkInDays,
    unitsAvoided: logs.fold(0, (sum, l) => sum + l.unitsAvoided),
  );
});

double _mean(List<int> values) {
  if (values.isEmpty) return 0;
  final total = values.fold(0, (sum, v) => sum + v);
  return total / values.length;
}
