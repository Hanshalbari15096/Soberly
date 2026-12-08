import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/database.dart';
import '../../../core/providers.dart';

/// Every action-plan item, newest last.
final actionPlanItemsProvider = StreamProvider<List<ActionPlanItem>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(db.actionPlanItems)
        ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
      .watch();
});

/// Grouped view used by the screen: goals, if–then rules, clinician items and
/// milestones, each in creation order.
class ActionPlanGroups {
  const ActionPlanGroups({
    this.goals = const [],
    this.rules = const [],
    this.clinician = const [],
    this.milestones = const [],
  });

  final List<ActionPlanItem> goals;
  final List<ActionPlanItem> rules;
  final List<ActionPlanItem> clinician;
  final List<ActionPlanItem> milestones;

  int get done => goals.where((g) => g.isDone).length;
  int get total => goals.length;

  static ActionPlanGroups from(List<ActionPlanItem> items) {
    final goals = <ActionPlanItem>[];
    final rules = <ActionPlanItem>[];
    final clinician = <ActionPlanItem>[];
    final milestones = <ActionPlanItem>[];
    for (final item in items) {
      if (item.kind == ActionItemKind.rule.name) {
        rules.add(item);
      } else if (item.kind == ActionItemKind.milestone.name) {
        milestones.add(item);
      } else if (item.fromClinician) {
        clinician.add(item);
      } else {
        goals.add(item);
      }
    }
    return ActionPlanGroups(
      goals: goals,
      rules: rules,
      clinician: clinician,
      milestones: milestones,
    );
  }
}

final actionPlanGroupsProvider = Provider<ActionPlanGroups>((ref) {
  final items = ref.watch(actionPlanItemsProvider).valueOrNull ?? const [];
  return ActionPlanGroups.from(items);
});

/// The user's most recent pledge, used to link the pledge wall to the plan.
final latestPledgeProvider = FutureProvider<Pledge?>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(db.pledges)
        ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
        ..limit(1))
      .getSingleOrNull();
});

class ActionPlanController {
  ActionPlanController(this._ref);

  final Ref _ref;

  AppDatabase get _db => _ref.read(appDatabaseProvider);

  Future<int> addGoal(String title) {
    return _db.into(_db.actionPlanItems).insert(
          ActionPlanItemsCompanion.insert(
            title: Value(title.trim()),
            kind: const Value('goal'),
          ),
        );
  }

  Future<int> addRule({
    required String trigger,
    required String response,
  }) {
    return _db.into(_db.actionPlanItems).insert(
          ActionPlanItemsCompanion.insert(
            title: Value(trigger.trim()),
            kind: const Value('rule'),
            triggerText: Value(trigger.trim()),
            responseText: Value(response.trim()),
          ),
        );
  }

  Future<int> addClinicianItem({
    required ActionItemKind kind,
    required String title,
    String? detail,
    String? clinicianName,
  }) {
    return _db.into(_db.actionPlanItems).insert(
          ActionPlanItemsCompanion.insert(
            title: Value(title.trim()),
            kind: Value(kind.name),
            detail: Value(detail?.trim()),
            clinicianName: Value(clinicianName?.trim()),
            fromClinician: const Value(true),
          ),
        );
  }

  /// Adds the user's pledge as a milestone and returns the new item id so the
  /// pledge row can point at it. Not a foreign key, so deleting one never
  /// deletes the other.
  Future<int> addPledgeMilestone(String pledgeText) {
    return _db.into(_db.actionPlanItems).insert(
          ActionPlanItemsCompanion.insert(
            title: Value(pledgeText.trim()),
            kind: const Value('milestone'),
            isDone: const Value(true),
          ),
        );
  }

  /// Goals are daily: checking one off stores today's date in `dueDate`, and
  /// [resetStaleGoals] puts it back to open once the day has passed.
  Future<void> setDone(ActionPlanItem item, bool done) async {
    final today = DateTime.now();
    await (_db.update(_db.actionPlanItems)..where((t) => t.id.equals(item.id)))
        .write(
      ActionPlanItemsCompanion(
        isDone: Value(done),
        dueDate:
            Value(done ? DateTime(today.year, today.month, today.day) : null),
      ),
    );
  }

  Future<void> deleteItem(int id) {
    return (_db.delete(_db.actionPlanItems)..where((t) => t.id.equals(id)))
        .go();
  }

  /// Saves a pledge and mirrors it as a completed milestone, then points the
  /// pledge row at that milestone. See [savePledgeWithMilestone].
  Future<int> addPledgeWithMilestone(String text) =>
      savePledgeWithMilestone(_db, text);

  /// Clears the "done" tick from goals completed on an earlier day so the list
  /// starts open every morning without losing history.
  Future<void> resetStaleGoals() async {
    final today = DateTime.now();
    final startOfToday = DateTime(today.year, today.month, today.day);
    final goals = await (_db.select(_db.actionPlanItems)
          ..where((t) =>
              t.kind.equals(ActionItemKind.goal.name) & t.isDone.equals(true)))
        .get();

    for (final goal in goals) {
      final done = goal.dueDate;
      if (done == null || done.isBefore(startOfToday)) {
        await (_db.update(_db.actionPlanItems)
              ..where((t) => t.id.equals(goal.id)))
            .write(const ActionPlanItemsCompanion(isDone: Value(false)));
      }
    }
  }
}

final actionPlanControllerProvider =
    Provider<ActionPlanController>((ref) => ActionPlanController(ref));

/// Provider-free pledge save used by the community repository, which holds its
/// own [AppDatabase] handle rather than a provider container.
///
/// The pledge is mirrored as a completed milestone in the action plan and the
/// link is stored as a plain id (not a foreign key), so deleting either side
/// never deletes the other.
Future<int> savePledgeWithMilestone(AppDatabase db, String text) async {
  final trimmed = text.trim();
  final pledgeId = await db
      .into(db.pledges)
      .insert(PledgesCompanion.insert(pledgeText: trimmed));
  final milestoneId = await db.into(db.actionPlanItems).insert(
        ActionPlanItemsCompanion.insert(
          title: Value(trimmed),
          kind: const Value('milestone'),
          isDone: const Value(true),
        ),
      );
  await (db.update(db.pledges)..where((t) => t.id.equals(pledgeId)))
      .write(PledgesCompanion(milestoneId: Value(milestoneId)));
  return pledgeId;
}
