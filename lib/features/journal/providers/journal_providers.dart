import 'dart:convert';

import 'package:drift/drift.dart' show OrderingTerm, Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/database.dart';
import '../../../core/providers.dart';

/// All journal entries, newest first.
///
/// Backed by a drift stream: every write below lands in the local file, so the
/// list, the mood chart and the weekly insight all refresh from one source.
final journalEntriesProvider = StreamProvider<List<JournalEntry>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(db.journalEntries)
        ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
      .watch();
});

/// Mood check-ins for the last [days] days, one value per day.
///
/// Days with more than one entry collapse to the last mood of that day so the
/// chart shows a trend rather than a scribble. Days with no entry stay null.
final moodSeriesProvider = Provider.family<List<MoodPoint>, int>((ref, days) {
  final entries = ref.watch(journalEntriesProvider).valueOrNull ?? const [];
  final today = _dayOnly(DateTime.now());
  final start = today.subtract(Duration(days: days - 1));

  final byDay = <String, int>{};
  for (final entry in entries) {
    final day = _dayOnly(entry.createdAt);
    if (day.isBefore(start) || day.isAfter(today)) continue;
    // Entries arrive newest first, so the first value seen for a day wins.
    byDay.putIfAbsent(_dayKey(day), () => entry.mood);
  }

  return List.generate(days, (i) {
    final day = start.add(Duration(days: i));
    return MoodPoint(date: day, mood: byDay[_dayKey(day)]);
  });
});

/// The most recent mood logged today, or null when the user has not checked in.
final todayMoodProvider = Provider<int?>((ref) {
  final entries = ref.watch(journalEntriesProvider).valueOrNull ?? const [];
  final today = _dayOnly(DateTime.now());
  for (final entry in entries) {
    if (_dayOnly(entry.createdAt) == today) return entry.mood;
  }
  return null;
});

/// Consecutive days (ending today or yesterday) that have a mood entry.
final journalStreakProvider = Provider<int>((ref) {
  final entries = ref.watch(journalEntriesProvider).valueOrNull ?? const [];
  if (entries.isEmpty) return 0;

  final days = entries.map((e) => _dayKey(_dayOnly(e.createdAt))).toSet();
  var cursor = _dayOnly(DateTime.now());
  // Yesterday still counts: the streak is not broken until a full day passes.
  if (!days.contains(_dayKey(cursor))) {
    cursor = cursor.subtract(const Duration(days: 1));
    if (!days.contains(_dayKey(cursor))) return 0;
  }

  var streak = 0;
  while (days.contains(_dayKey(cursor))) {
    streak++;
    cursor = cursor.subtract(const Duration(days: 1));
  }
  return streak;
});

/// Writes journal entries. Mood-only check-ins pass no title or body.
class JournalController {
  JournalController(this._ref);

  final Ref _ref;

  AppDatabase get _db => _ref.read(appDatabaseProvider);

  Future<int> addEntry({
    required int mood,
    String title = '',
    String body = '',
    Iterable<String> tags = const [],
  }) {
    return _db.into(_db.journalEntries).insert(
          JournalEntriesCompanion.insert(
            mood: Value(mood.clamp(1, 5)),
            title: Value(title.trim()),
            body: Value(body.trim()),
            tagsJson: Value(jsonEncode(tags.toList())),
          ),
        );
  }

  Future<void> updateEntry(
    int id, {
    required int mood,
    required String title,
    required String body,
    required Iterable<String> tags,
  }) {
    return (_db.update(_db.journalEntries)..where((t) => t.id.equals(id)))
        .write(
      JournalEntriesCompanion(
        mood: Value(mood.clamp(1, 5)),
        title: Value(title.trim()),
        body: Value(body.trim()),
        tagsJson: Value(jsonEncode(tags.toList())),
      ),
    );
  }

  Future<void> deleteEntry(int id) {
    return (_db.delete(_db.journalEntries)..where((t) => t.id.equals(id))).go();
  }
}

final journalControllerProvider =
    Provider<JournalController>((ref) => JournalController(ref));

/// One day of the mood chart.
class MoodPoint {
  const MoodPoint({required this.date, required this.mood});

  final DateTime date;

  /// 1 (very low) to 5 (very good), or null when nothing was logged.
  final int? mood;
}

/// Tags offered on the journal composer. They describe the entry, not the
/// person: nothing here is a diagnosis or a clinical label.
const journalTagSuggestions = <String>[
  'craving',
  'stress',
  'sleep',
  'family',
  'work',
  'win',
  'slip',
  'support',
];

DateTime _dayOnly(DateTime d) => DateTime(d.year, d.month, d.day);

String _dayKey(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

/// Reads the tags out of an entry without letting a corrupt value crash the UI.
List<String> tagsOf(JournalEntry entry) {
  if (entry.tagsJson.isEmpty) return const [];
  try {
    return (jsonDecode(entry.tagsJson) as List).cast<String>();
  } on FormatException {
    return const [];
  }
}
