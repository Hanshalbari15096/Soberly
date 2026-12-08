import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';

import '../../../core/providers.dart';
import '../../../core/db/database.dart';

/// Persists a craving the user just logged.
///
/// Writes go straight to the local drift DB so the risk engine and the
/// "cravings today" counter survive an app restart.
class CravingController {
  CravingController(this._ref);

  final Ref _ref;

  Future<int> addCraving({
    required int intensity,
    required Iterable<String> triggers,
    int? mood,
  }) async {
    final db = _ref.read(appDatabaseProvider);
    final id = await db.into(db.cravingLogs).insert(
      CravingLogsCompanion.insert(
        intensity: intensity,
        trigger: Value(triggers.isEmpty ? null : triggers.join(', ')),
        mood: Value(mood),
      ),
    );
    _ref.invalidate(cravingsTodayProvider);
    _ref.invalidate(weeklyCravingTrendProvider);
    _ref.invalidate(topCravingTriggerProvider);
    _ref.invalidate(recentTriggersProvider);
    return id;
  }
}

final cravingControllerProvider = Provider<CravingController>((ref) {
  return CravingController(ref);
});

/// Most frequently logged trigger over the last two weeks, or null.
///
/// Triggers are stored as comma-separated English keys ("Stress, Boredom"), so
/// the count is per key and the UI localises whichever key comes back.
final topCravingTriggerProvider = FutureProvider<String?>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  final since = DateTime.now().subtract(const Duration(days: 14));
  final rows = await (db.select(db.cravingLogs)
        ..where((t) => t.timestamp.isBiggerOrEqualValue(since)))
      .get();

  final counts = <String, int>{};
  for (final row in rows) {
    for (final part in (row.trigger ?? '').split(',')) {
      final key = part.trim();
      if (key.isEmpty) continue;
      counts[key] = (counts[key] ?? 0) + 1;
    }
  }
  if (counts.isEmpty) return null;
  return counts.entries
      .reduce((a, b) => a.value >= b.value ? a : b)
      .key;
});

/// Number of cravings logged since midnight, read from the local DB.
final cravingsTodayProvider = FutureProvider<int>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  final now = DateTime.now();
  final startOfDay = DateTime(now.year, now.month, now.day);
  final count = db.cravingLogs.id.count();
  final query = db.selectOnly(db.cravingLogs)
    ..addColumns([count])
    ..where(db.cravingLogs.timestamp.isBiggerOrEqualValue(startOfDay));
  final row = await query.getSingle();
  return row.read(count) ?? 0;
});

/// Aggregated craving intensity & log count for a single calendar day.
class DailyCravingPoint {
  const DailyCravingPoint({
    required this.day,
    required this.count,
    required this.avgIntensity,
    this.avgMood,
  });

  final DateTime day;
  final int count;
  final double avgIntensity;
  final double? avgMood;
}

/// Aggregates [logs] into 7 consecutive calendar days ending at [now].
List<DailyCravingPoint> buildWeeklyCravingTrend(
  List<CravingLog> logs,
  DateTime now,
) {
  final today = DateTime(now.year, now.month, now.day);
  final firstDay = today.subtract(const Duration(days: 6));
  final buckets = List.generate(7, (_) => <CravingLog>[]);

  for (final log in logs) {
    final logDay = DateTime(
      log.timestamp.year,
      log.timestamp.month,
      log.timestamp.day,
    );
    final offset = logDay.difference(firstDay).inDays;
    if (offset >= 0 && offset < 7) {
      buckets[offset].add(log);
    }
  }

  return List.generate(7, (i) {
    final day = firstDay.add(Duration(days: i));
    final items = buckets[i];
    if (items.isEmpty) {
      return DailyCravingPoint(day: day, count: 0, avgIntensity: 0);
    }
    final totalIntensity = items.fold<int>(0, (sum, e) => sum + e.intensity);
    final moods = items.where((e) => e.mood != null).map((e) => e.mood!).toList();
    final avgMood = moods.isEmpty
        ? null
        : moods.reduce((a, b) => a + b) / moods.length;
    return DailyCravingPoint(
      day: day,
      count: items.length,
      avgIntensity: totalIntensity / items.length,
      avgMood: avgMood,
    );
  });
}

/// 7-day rolling craving intensity trend read from local Drift DB.
final weeklyCravingTrendProvider =
    FutureProvider<List<DailyCravingPoint>>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  final now = DateTime.now();
  final start = DateTime(now.year, now.month, now.day)
      .subtract(const Duration(days: 6));
  final query = db.select(db.cravingLogs)
    ..where((t) => t.timestamp.isBiggerOrEqualValue(start));
  final logs = await query.get();
  return buildWeeklyCravingTrend(logs, now);
});

/// Counts occurrences of each trigger tag across craving logs in the last 7 days.
List<MapEntry<String, int>> summarizeTriggers(List<CravingLog> logs) {
  final counts = <String, int>{};
  for (final log in logs) {
    final raw = log.trigger;
    if (raw == null || raw.trim().isEmpty) continue;
    for (final part in raw.split(',')) {
      final tag = part.trim();
      if (tag.isEmpty) continue;
      counts[tag] = (counts[tag] ?? 0) + 1;
    }
  }
  final sorted = counts.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  return sorted;
}

/// Top craving triggers over the last 7 days, sorted descending by count.
final recentTriggersProvider =
    FutureProvider<List<MapEntry<String, int>>>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  final now = DateTime.now();
  final start = DateTime(now.year, now.month, now.day)
      .subtract(const Duration(days: 6));
  final query = db.select(db.cravingLogs)
    ..where((t) => t.timestamp.isBiggerOrEqualValue(start));
  final logs = await query.get();
  return summarizeTriggers(logs);
});
