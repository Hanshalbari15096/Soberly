import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/database.dart';
import '../../../core/providers.dart';

/// Names used in [CopingCompletions.exercise]. Stable strings on purpose: they
/// are stored in the database, so renaming one would orphan old rows.
class CopingExercise {
  const CopingExercise._();

  static const breathing = 'breathing';
  static const grounding = 'grounding';
  static const urgeSurfing = 'urgesurf';
}

/// Completions since midnight, newest first.
final copingTodayProvider = StreamProvider<List<CopingCompletion>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final now = DateTime.now();
  final startOfDay = DateTime(now.year, now.month, now.day);
  return (db.select(db.copingCompletions)
        ..where((t) => t.completedAt.isBiggerOrEqualValue(startOfDay))
        ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]))
      .watch();
});

/// How many times one exercise was finished today.
final copingCountTodayProvider = Provider.family<int, String>((ref, exercise) {
  final today = ref.watch(copingTodayProvider).valueOrNull ?? const [];
  return today.where((e) => e.exercise == exercise).length;
});

final copingTotalTodayProvider = Provider<int>((ref) {
  return (ref.watch(copingTodayProvider).valueOrNull ?? const []).length;
});

final copingControllerProvider = Provider<CopingController>(
  (ref) => CopingController(ref),
);

/// Records finished exercises.
///
/// This is the only write path for coping, so the "done today" counts on the
/// hub, the Mitr chat and the weekly insight cannot drift apart.
class CopingController {
  CopingController(this._ref);

  final Ref _ref;

  Future<int> log({
    required String exercise,
    int durationSeconds = 0,
  }) {
    final db = _ref.read(appDatabaseProvider);
    return db.into(db.copingCompletions).insert(
          CopingCompletionsCompanion.insert(
            exercise: exercise,
            durationSeconds: Value(durationSeconds),
          ),
        );
  }
}
