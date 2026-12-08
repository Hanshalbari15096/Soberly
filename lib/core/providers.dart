import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'db/database.dart';

/// Singleton [AppDatabase] shared across features.
///
/// Every repository must take this instance rather than constructing its own
/// `AppDatabase()`: separate instances open separate SQLite connections and
/// drift's stream invalidation only works within one.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});
