import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

part 'database.g.dart';

/// User profile table
class UserProfile extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get age => integer().nullable()();
  RealColumn get weight => real().nullable()();
  RealColumn get height => real().nullable()();
  TextColumn get sex => text().nullable()();
  TextColumn get addictionType => text().nullable()();
  TextColumn get rootCause => text().nullable()();
  IntColumn get durationMonths => integer().nullable()();
  TextColumn get goal => text().nullable()();
  IntColumn get assistAuditScore => integer().nullable()();
  TextColumn get preferredLanguage =>
      text().withDefault(const Constant('hi'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().nullable()();
}

/// Streaks table
class Streaks extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get lastCheckinDate => dateTime().nullable()();
  IntColumn get currentStreakDays => integer().withDefault(const Constant(0))();
  IntColumn get longestStreakDays => integer().withDefault(const Constant(0))();
  IntColumn get relapseCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Craving logs table
class CravingLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();
  IntColumn get intensity => integer()(); // 1-10
  TextColumn get trigger => text().nullable()();
  TextColumn get copingUsed => text().nullable()();
  TextColumn get outcome => text().nullable()(); // resisted, gave_in, partial
  IntColumn get mood => integer().nullable()(); // 1-5
}

/// Nicotine logs table
class NicotineLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();
  TextColumn get productType =>
      text().nullable()(); // cigarette, vape, pouch, other
  IntColumn get unitsAvoided => integer().withDefault(const Constant(0))();
  RealColumn get moneySaved => real().withDefault(const Constant(0.0))();
  TextColumn get milestoneReached => text().nullable()();
}

/// Daily tasks table
class DailyTasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  IntColumn get xpReward => integer().withDefault(const Constant(10))();
  DateTimeColumn get scheduledDate => dateTime()();
}

/// Avatar state table
class AvatarState extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get level => integer().withDefault(const Constant(1))();
  IntColumn get xp => integer().withDefault(const Constant(0))();
  TextColumn get currentStage => text().withDefault(const Constant('egg'))();
  TextColumn get unlockedCosmeticsJson =>
      text().withDefault(const Constant('[]'))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// Chat sessions table
class ChatSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get startedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get endedAt => dateTime().nullable()();
  TextColumn get summary => text().nullable()();
}

/// Chat history table
class ChatHistory extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sessionId =>
      integer().references(ChatSessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get sender => text()(); // 'user' | 'mitr'
  TextColumn get message => text()();
  TextColumn get detectedIntent => text().nullable()();
  BoolColumn get isCrisis => boolean().withDefault(const Constant(false))();
  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();
}

/// Pledges table
class Pledges extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get userAlias => text().nullable()();
  TextColumn get pledgeText => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  /// Optional link to an action-plan milestone. Deliberately not a foreign key:
  /// deleting a plan item must never delete the user's pledge.
  IntColumn get milestoneId => integer().nullable()();
}

/// Recovery journal + mood check-ins.
///
/// Mood lives on the entry (1–5) so a check-in with no text still counts as
/// data. Tags are a JSON array of short strings.
class JournalEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get mood => integer().withDefault(const Constant(3))();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get body => text().withDefault(const Constant(''))();
  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();
}

/// Action-plan items: daily goals, if–then trigger rules, and the structured
/// items of an optional clinician-supported plan.
enum ActionItemKind { goal, rule, milestone, medication, session, followUp }

class ActionPlanItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get detail => text().nullable()();
  TextColumn get kind => text().withDefault(const Constant('goal'))();
  TextColumn get triggerText => text().nullable()();
  TextColumn get responseText => text().nullable()();
  DateTimeColumn get dueDate => dateTime().nullable()();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
  BoolColumn get fromClinician =>
      boolean().withDefault(const Constant(false))();
  TextColumn get clinicianName => text().nullable()();
}

/// Completed guided coping exercises, used for streaks and "done today" counts.
class CopingCompletions extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get completedAt =>
      dateTime().withDefault(currentDateAndTime)();
  TextColumn get exercise => text()(); // breathing | grounding | urgesurf
  IntColumn get durationSeconds => integer().withDefault(const Constant(0))();
}

/// Content items table (library)
class ContentItems extends Table {
  TextColumn get id => text()();
  TextColumn get slug => text()();
  TextColumn get titleHi => text()();
  TextColumn get titleEn => text()();
  TextColumn get type => text()(); // 'article' | 'audio' | 'video'
  TextColumn get lang => text()(); // 'hi' | 'en'
  IntColumn get sizeBytes => integer()();
  TextColumn get localPath => text().nullable()();
  BoolColumn get downloaded => boolean().withDefault(const Constant(false))();
  TextColumn get descriptionHi => text().nullable()();
  TextColumn get descriptionEn => text().nullable()();
  IntColumn get durationSeconds => integer().nullable()();
  TextColumn get thumbnailAsset => text().nullable()();
  TextColumn get tagsJson => text().nullable()(); // JSON array of tags
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().nullable()();
}

@DriftDatabase(tables: [
  UserProfile,
  Streaks,
  CravingLogs,
  NicotineLogs,
  DailyTasks,
  AvatarState,
  ChatSessions,
  ChatHistory,
  Pledges,
  ContentItems,
  JournalEntries,
  ActionPlanItems,
  CopingCompletions,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.addColumn(cravingLogs, cravingLogs.mood);
          }
          if (from < 3) {
            await m.createTable(journalEntries);
            await m.createTable(actionPlanItems);
            await m.createTable(copingCompletions);
            await m.addColumn(pledges, pledges.milestoneId);
          }
        },
      );

  /// Deletes every row from every table.
  ///
  /// Backs Settings → "Delete all data". Deleting rows (rather than the
  /// database file) keeps the open connection valid, so drift streams refresh
  /// in place instead of pointing at a deleted file.
  Future<void> wipeAllData() async {
    await transaction(() async {
      for (final table in allTables) {
        await delete(table).go();
      }
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'soberly.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
