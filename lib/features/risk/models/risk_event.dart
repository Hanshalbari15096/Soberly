import 'dart:ui' show Color;

import 'package:flutter/foundation.dart';

enum RiskLevel {
  low,
  elevated,
  high,
  critical,
}

@immutable
class RiskEvent {
  const RiskEvent({
    required this.id,
    required this.userId,
    required this.computedAt,
    required this.riskScore,
    required this.riskLevel,
    required this.reasons,
    this.nudgeShown = false,
  });

  final String id;
  final String userId;
  final DateTime computedAt;
  final double riskScore; // 0.0 - 1.0
  final RiskLevel riskLevel;
  final List<RiskReason> reasons;
  final bool nudgeShown;

  factory RiskEvent.fromMap(Map<String, dynamic> map) => RiskEvent(
    id: map['id'] as String,
    userId: map['user_id'] as String,
    computedAt: DateTime.fromMillisecondsSinceEpoch(map['computed_at'] as int),
    riskScore: (map['risk_score'] as num).toDouble(),
    riskLevel: RiskLevel.values.byName(map['risk_level'] as String),
    reasons: (map['reasons_json'] as String?) != null
        ? (map['reasons_json'] as String).split('|')
            .where((r) => r.isNotEmpty)
            .map((r) => riskReasonFromString(r))
            .toList()
        : [],
    nudgeShown: (map['nudge_shown'] as int?) == 1,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'user_id': userId,
    'computed_at': computedAt.millisecondsSinceEpoch,
    'risk_score': riskScore,
    'risk_level': riskLevel.name,
    'reasons_json': reasons.map((r) => r.toString()).join('|'),
    'nudge_shown': nudgeShown ? 1 : 0,
  };

  RiskEvent copyWith({
    String? id,
    String? userId,
    DateTime? computedAt,
    double? riskScore,
    RiskLevel? riskLevel,
    List<RiskReason>? reasons,
    bool? nudgeShown,
  }) => RiskEvent(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    computedAt: computedAt ?? this.computedAt,
    riskScore: riskScore ?? this.riskScore,
    riskLevel: riskLevel ?? this.riskLevel,
    reasons: reasons ?? this.reasons,
    nudgeShown: nudgeShown ?? this.nudgeShown,
  );

  String get riskLevelLabel {
    switch (riskLevel) {
      case RiskLevel.low:
        return 'Low';
      case RiskLevel.elevated:
        return 'Elevated';
      case RiskLevel.high:
        return 'High';
      case RiskLevel.critical:
        return 'Critical';
    }
  }

  String get riskLevelLabelHi {
    switch (riskLevel) {
      case RiskLevel.low:
        return 'कम';
      case RiskLevel.elevated:
        return 'बढ़ा हुआ';
      case RiskLevel.high:
        return 'उच्च';
      case RiskLevel.critical:
        return 'गंभीर';
    }
  }

  Color get riskColor {
    switch (riskLevel) {
      case RiskLevel.low:
        return const Color(0xFF2E7D32); // Green
      case RiskLevel.elevated:
        return const Color(0xFFF57C00); // Amber
      case RiskLevel.high:
        return const Color(0xFFE65100); // Deep Orange
      case RiskLevel.critical:
        return const Color(0xFFC62828); // Red
    }
  }
}

enum RiskReason {
  streakBroken,
  cravingSpike,
  missedCheckins,
  highIntensityCravings,
  assessmentHighRisk,
  relapseEvent,
  missedCheckinsPattern,
  cravingFrequencyIncrease,
  intensitySpike,
  streakLost,
  noCheckin3Days,
  noCheckin7Days,
  assessmentHigh,
  assessmentCritical,
}

RiskReason riskReasonFromString(String name) {
  return RiskReason.values.firstWhere(
    (r) => r.name == name,
    orElse: () => RiskReason.missedCheckins,
  );
}

extension RiskReasonExtension on RiskReason {
  String get label {
    switch (this) {
      case RiskReason.streakBroken:
        return 'Streak broken';
      case RiskReason.cravingSpike:
        return 'Craving spike detected';
      case RiskReason.missedCheckins:
        return 'Missed check-ins';
      case RiskReason.highIntensityCravings:
        return 'High intensity cravings';
      case RiskReason.assessmentHighRisk:
        return 'High risk assessment score';
      case RiskReason.relapseEvent:
        return 'Relapse event logged';
      case RiskReason.missedCheckinsPattern:
        return 'Pattern of missed check-ins';
      case RiskReason.cravingFrequencyIncrease:
        return 'Increased craving frequency';
      case RiskReason.intensitySpike:
        return 'Sudden intensity spike';
      case RiskReason.streakLost:
        return 'Streak lost';
      case RiskReason.noCheckin3Days:
        return 'No check-in for 3 days';
      case RiskReason.noCheckin7Days:
        return 'No check-in for 7 days';
      case RiskReason.assessmentHigh:
        return 'High risk assessment';
      case RiskReason.assessmentCritical:
        return 'Critical risk assessment';
    }
  }

  String getLabel(String locale) {
    if (this == RiskReason.streakBroken) return 'Streak lost';
    if (this == RiskReason.cravingSpike) return 'Craving spike';
    if (this == RiskReason.missedCheckins) return 'Missed check-ins';
    if (this == RiskReason.highIntensityCravings) return 'High intensity cravings';
    if (this == RiskReason.assessmentHighRisk) return 'High risk assessment';
    if (this == RiskReason.relapseEvent) return 'Relapse event';
    if (this == RiskReason.missedCheckinsPattern) return 'Missed check-in pattern';
    if (this == RiskReason.cravingFrequencyIncrease) return 'Craving frequency increased';
    if (this == RiskReason.intensitySpike) return 'Intensity spike';
    if (this == RiskReason.streakLost) return 'Streak lost';
    if (this == RiskReason.noCheckin3Days) return 'No check-in for 3 days';
    if (this == RiskReason.noCheckin7Days) return 'No check-in for 7 days';
    if (this == RiskReason.assessmentHigh) return 'High assessment score';
    if (this == RiskReason.assessmentCritical) return 'Critical assessment';
    return 'Risk factor';
  }

  String getLabelHi() {
    if (this == RiskReason.streakBroken) return 'सिलसिला टूटा';
    if (this == RiskReason.cravingSpike) return 'लालसा में वृद्धि';
    if (this == RiskReason.missedCheckins) return 'चेक-इन छूटे';
    if (this == RiskReason.highIntensityCravings) return 'उच्च तीव्रता लालसा';
    if (this == RiskReason.assessmentHighRisk) return 'उच्च जोखिम मूल्यांकन';
    if (this == RiskReason.relapseEvent) return 'रिलैप्स घटना';
    if (this == RiskReason.missedCheckinsPattern) return 'चेक-इन पैटर्न छूटा';
    if (this == RiskReason.cravingFrequencyIncrease) return 'लालसा की आवृत्ति बढ़ी';
    if (this == RiskReason.intensitySpike) return 'तीव्रता में उछाल';
    if (this == RiskReason.streakLost) return 'सिलसिला टूटा';
    if (this == RiskReason.noCheckin3Days) return '3 दिन से चेक-इन नहीं';
    if (this == RiskReason.noCheckin7Days) return '7 दिन से चेक-इन नहीं';
    if (this == RiskReason.assessmentHigh) return 'उच्च मूल्यांकन स्कोर';
    if (this == RiskReason.assessmentCritical) return 'गंभीर मूल्यांकन';
    return 'जोखिम कारक';
  }
}