import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import '../models/risk_event.dart';
import '../../../core/db/database.dart' as db;

/// Heuristic risk engine — completely offline, rule-based, deterministic.
/// Computes a risk score (0.0 - 1.0) and risk level from user's tracker data.
class RiskEngine {
  RiskEngine({
    required db.AppDatabase database,
  }) : _db = database;

  final db.AppDatabase _db;

  /// Compute current risk level for a user.
  /// Returns a RiskEvent with score, level, and reasons.
  Future<RiskEvent> computeRisk({
    required String userId,
    required String locale,
  }) async {
    // Gather all signals
    final signals = <RiskSignal>[];

    // 1. Check craving patterns (last 7 days)
    final cravings = await _getRecentCravings(userId);
    signals.addAll(_analyzeCravings(cravings));

    // 2. Check streak status
    final streakSignal = await _checkStreak(userId);
    if (streakSignal != null) signals.add(streakSignal);

    // 3. Check assessment history
    final assessmentSignal = await _checkAssessment(userId);
    if (assessmentSignal != null) signals.add(assessmentSignal);

    // 4. Check nicotine/nicotine tracker
    final nicotineSignal = await _checkNicotine(userId);
    if (nicotineSignal != null) signals.add(nicotineSignal);

    // 5. Check check-in consistency (daily tasks)
    final checkinSignal = await _checkCheckins(userId);
    if (checkinSignal != null) signals.add(checkinSignal);

    // Compute weighted score
    final score = _clamp(_computeScore(signals));
    final level = _scoreToLevel(score);
    final reasons = _extractReasons(signals);

    return RiskEvent(
      id: 'risk_${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      computedAt: DateTime.now(),
      riskScore: score,
      riskLevel: level,
      reasons: reasons,
    );
  }

  Future<List<db.CravingLog>> _getRecentCravings(String userId) async {
    final query = _db.select(_db.cravingLogs)
      ..where((t) => t.timestamp.isBiggerOrEqual(Constant(DateTime.now().subtract(const Duration(days: 14)))))
      ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]);
    final rows = await query.get();
    return rows;
  }

  List<RiskSignal> _analyzeCravings(List<db.CravingLog> cravings) {
    final signals = <RiskSignal>[];
    final now = DateTime.now();
    final last7Days = cravings.where((c) {
      final diff = now.difference(c.timestamp);
      return diff.inDays <= 7;
    }).toList();

    if (last7Days.isEmpty) return [];

    // 1. Craving frequency
    final freq = last7Days.length;
    if (freq >= 5) {
      signals.add(RiskSignal(
        reason: RiskReason.cravingFrequencyIncrease,
        weight: 0.25,
        isRisk: true,
        detail: '$freq cravings in last 7 days',
      ));
    } else if (freq >= 3) {
      signals.add(RiskSignal(
        reason: RiskReason.cravingFrequencyIncrease,
        weight: 0.15,
        isRisk: true,
        detail: '$freq cravings in last 7 days',
      ));
    }

    // 2. Intensity spike
    final maxIntensity = last7Days.map((c) => c.intensity).reduce((a, b) => a > b ? a : b);
    if (maxIntensity >= 9) {
      signals.add(RiskSignal(
        reason: RiskReason.intensitySpike,
        weight: 0.2,
        isRisk: true,
        detail: 'Max intensity: $maxIntensity/10',
      ));
    } else if (maxIntensity >= 7) {
      signals.add(RiskSignal(
        reason: RiskReason.highIntensityCravings,
        weight: 0.15,
        isRisk: true,
        detail: 'Max intensity: $maxIntensity/10',
      ));
    }

    // 3. Recent spike (last 24h)
    final last24h = cravings.where((c) {
      return now.difference(c.timestamp).inHours <= 24;
    }).toList();
    if (last24h.length >= 3) {
      signals.add(RiskSignal(
        reason: RiskReason.cravingSpike,
        weight: 0.25,
        isRisk: true,
        detail: '${last24h.length} cravings in last 24h',
      ));
    }

    // 4. Craving frequency increase (trend)
    if (cravings.length >= 14) {
      final firstWeek = cravings.where((c) {
        final diff = now.difference(c.timestamp);
        return diff.inDays > 7 && diff.inDays <= 14;
      }).length;
      final secondWeek = cravings.where((c) => now.difference(c.timestamp).inDays <= 7).length;
      if (firstWeek > 0 && secondWeek > firstWeek * 1.5) {
        signals.add(RiskSignal(
          reason: RiskReason.cravingFrequencyIncrease,
          weight: 0.15,
          isRisk: true,
          detail: 'Cravings increased ${((secondWeek / firstWeek * 100).round() - 100)}% vs last week',
        ));
      }
    }

    return signals;
  }

  Future<RiskSignal?> _checkStreak(String userId) async {
    final query = _db.select(_db.streaks)..orderBy([(t) => OrderingTerm.desc(t.startDate)]);
    final rows = await query.get();
    if (rows.isEmpty) return null;

    final streak = rows.first.currentStreakDays;
    final relapseCount = rows.first.relapseCount;

    if (relapseCount > 0) {
      return RiskSignal(
        reason: RiskReason.relapseEvent,
        weight: 0.3,
        isRisk: true,
        detail: 'Relapse count: $relapseCount',
      );
    }

    if (streak <= 0) {
      return RiskSignal(
        reason: RiskReason.streakBroken,
        weight: 0.25,
        isRisk: true,
        detail: 'Streak broken - no active streak',
      );
    }

    if (streak <= 3) {
      return RiskSignal(
        reason: RiskReason.streakLost,
        weight: 0.2,
        isRisk: true,
        detail: 'Very short streak: $streak day(s)',
      );
    }

    // No immediate risk from streak alone
    return null;
  }

  Future<RiskSignal?> _checkAssessment(String userId) async {
    // Check last assessment from chat history crisis/assessment markers
    final query = _db.select(_db.chatHistory)
      ..where((t) => t.isCrisis.equals(true))
      ..orderBy([(t) => OrderingTerm.desc(t.timestamp)])
      ..limit(1);
    final rows = await query.get();

    if (rows.isEmpty) return null;

    // If there was a recent crisis, elevate risk
    return RiskSignal(
      reason: RiskReason.assessmentHigh,
      weight: 0.15,
      isRisk: true,
      detail: 'Recent crisis detected in chat history',
    );
  }

  Future<RiskSignal?> _checkNicotine(String userId) async {
    final query = _db.select(_db.nicotineLogs)
      ..where((t) => t.timestamp.isBiggerOrEqual(Constant(DateTime.now().subtract(const Duration(days: 7)))))
      ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]);
    final rows = await query.get();

    if (rows.isEmpty) return null;

    final totalAvoided = rows.fold(0, (sum, l) => sum + l.unitsAvoided);

    if (totalAvoided >= 30) {
      // Good - protective
      return null;
    }

    if (totalAvoided >= 7 && totalAvoided < 30) {
      return RiskSignal(
        reason: RiskReason.cravingFrequencyIncrease,
        weight: 0.1,
        isRisk: true,
        detail: '$totalAvoided units avoided in last 7 days',
      );
    }

    if (totalAvoided > 0 && totalAvoided < 7) {
      return RiskSignal(
        reason: RiskReason.cravingFrequencyIncrease,
        weight: 0.15,
        isRisk: true,
        detail: 'Low nicotine avoidance: $totalAvoided units in last 7 days',
      );
    }

    return null;
  }

  Future<RiskSignal?> _checkCheckins(String userId) async {
    final now = DateTime.now();

    // Check last check-in from chat history
    final lastCheckinQuery = _db.select(_db.chatHistory)
      ..where((t) => t.sender.equals('user'))
      ..orderBy([(t) => OrderingTerm.desc(t.timestamp)])
      ..limit(1);
    final lastCheckinRows = await lastCheckinQuery.get();

    if (lastCheckinRows.isEmpty) {
      // No check-ins at all - high risk
      return RiskSignal(
        reason: RiskReason.noCheckin7Days,
        weight: 0.25,
        isRisk: true,
        detail: 'No check-ins recorded',
      );
    }

    final lastCheckin = lastCheckinRows.first.timestamp;
    final daysSinceLastCheckin = now.difference(lastCheckin).inDays;

    if (daysSinceLastCheckin >= 7) {
      return RiskSignal(
        reason: RiskReason.noCheckin7Days,
        weight: 0.3,
        isRisk: true,
        detail: 'No check-in for $daysSinceLastCheckin days',
      );
    }

    if (daysSinceLastCheckin >= 3) {
      return RiskSignal(
        reason: RiskReason.noCheckin3Days,
        weight: 0.2,
        isRisk: true,
        detail: 'No check-in for $daysSinceLastCheckin days',
      );
    }

    // Recent check-in - protective
    return null;
  }

  double _computeScore(List<RiskSignal> signals) {
    if (signals.isEmpty) return 0.0;

    // Accumulate risk signal weights directly (clamped to 0..1) so a single
    // minor signal does not normalize to 100% critical risk.
    double score = 0.0;
    for (final signal in signals) {
      if (signal.isRisk) {
        score += signal.weight;
      } else {
        score -= signal.weight * 0.5;
      }
    }

    return score.clamp(0.0, 1.0);
  }

  RiskLevel _scoreToLevel(double score) {
    if (score >= 0.75) return RiskLevel.critical;
    if (score >= 0.5) return RiskLevel.high;
    if (score >= 0.25) return RiskLevel.elevated;
    return RiskLevel.low;
  }

  List<RiskReason> _extractReasons(List<RiskSignal> signals) {
    return signals.where((s) => s.isRisk).map((s) => s.reason).toList();
  }

  double _clamp(double value) => value.clamp(0.0, 1.0);
}

/// Internal signal for risk computation
@immutable
class RiskSignal {
  const RiskSignal({
    required this.reason,
    required this.weight,
    required this.isRisk,
    this.detail = '',
  });

  final RiskReason reason;
  final double weight;
  final bool isRisk;
  final String detail;
}