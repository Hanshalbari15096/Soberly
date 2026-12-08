import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import '../models/nicotine_log.dart';
import '../../../core/db/database.dart' as db;

class NicotineRepository {
  NicotineRepository(this._db);

  final db.AppDatabase _db;

  Future<int> addLog({
    required NicotineProductType productType,
    required int unitsAvoided,
    required double moneySaved,
    String? milestoneReached,
  }) async {
    return await _db.into(_db.nicotineLogs).insert(
          db.NicotineLogsCompanion(
            timestamp: Value(DateTime.now()),
            productType: Value(productType.name),
            unitsAvoided: Value(unitsAvoided),
            moneySaved: Value(moneySaved),
            milestoneReached: milestoneReached != null
                ? Value(milestoneReached)
                : const Value.absent(),
          ),
        );
  }

  Future<List<NicotineLog>> getLogs({
    DateTime? startDate,
    DateTime? endDate,
    NicotineProductType? productType,
    int limit = 100,
  }) async {
    var query = _db.select(_db.nicotineLogs);

    if (startDate != null) {
      query = query..where((t) => t.timestamp.isBiggerOrEqualValue(startDate));
    }
    if (endDate != null) {
      query = query..where((t) => t.timestamp.isSmallerOrEqualValue(endDate));
    }
    if (productType != null) {
      query = query..where((t) => t.productType.equals(productType.name));
    }

    query = query
      ..orderBy([(t) => OrderingTerm.desc(t.timestamp)])
      ..limit(limit);

    final rows = await query.get();
    return rows.map(_mapRowToLog).toList();
  }

  Future<NicotineStats> getStats(
      {DateTime? startDate, DateTime? endDate}) async {
    var query = _db.select(_db.nicotineLogs);

    if (startDate != null) {
      query = query..where((t) => t.timestamp.isBiggerOrEqualValue(startDate));
    }
    if (endDate != null) {
      query = query..where((t) => t.timestamp.isSmallerOrEqualValue(endDate));
    }

    final rows = await query.get();
    final logs = rows.map(_mapRowToLog).toList();

    int totalUnits = logs.fold(0, (sum, l) => sum + l.unitsAvoided);
    double totalMoney = logs.fold(0.0, (sum, l) => sum + l.moneySaved);

    final byType = <NicotineProductType, int>{};
    for (final log in logs) {
      byType[log.productType] =
          (byType[log.productType] ?? 0) + log.unitsAvoided;
    }

    return NicotineStats(
      totalUnitsAvoided: totalUnits,
      totalMoneySaved: totalMoney,
      totalLogs: logs.length,
      byType: byType,
    );
  }

  Future<List<NicotineLog>> getTodayLogs() async {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    return getLogs(startDate: startOfDay, endDate: endOfDay);
  }

  Future<List<NicotineLog>> getWeekLogs() async {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final startOfDay =
        DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
    return getLogs(startDate: startOfDay);
  }

  Future<List<NicotineLog>> getMonthLogs() async {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    return getLogs(startDate: startOfMonth);
  }

  NicotineLog _mapRowToLog(db.NicotineLog row) => NicotineLog(
        id: row.id,
        timestamp: row.timestamp,
        productType: NicotineProductTypeExtension.fromString(
            row.productType ?? 'cigarette'),
        unitsAvoided: row.unitsAvoided,
        moneySaved: row.moneySaved,
        milestoneReached: row.milestoneReached,
      );
}

@immutable
class NicotineStats {
  const NicotineStats({
    required this.totalUnitsAvoided,
    required this.totalMoneySaved,
    required this.totalLogs,
    required this.byType,
  });

  final int totalUnitsAvoided;
  final double totalMoneySaved;
  final int totalLogs;
  final Map<NicotineProductType, int> byType;
}
