import 'package:flutter/material.dart';

enum NicotineProductType {
  cigarette,
  vape,
  pouch,
}

extension NicotineProductTypeExtension on NicotineProductType {
  String get label => switch (this) {
        NicotineProductType.cigarette => 'Cigarettes',
        NicotineProductType.vape => 'Vape (puffs)',
        NicotineProductType.pouch => 'Pouches / Gutka',
      };

  String get unitLabel => switch (this) {
        NicotineProductType.cigarette => 'sticks',
        NicotineProductType.vape => 'puffs',
        NicotineProductType.pouch => 'pouches',
      };

  static NicotineProductType fromString(String value) => switch (value) {
        'cigarette' => NicotineProductType.cigarette,
        'vape' => NicotineProductType.vape,
        'pouch' => NicotineProductType.pouch,
        _ => NicotineProductType.cigarette,
      };
}

@immutable
class NicotineLog {
  const NicotineLog({
    required this.id,
    required this.timestamp,
    required this.productType,
    required this.unitsAvoided,
    required this.moneySaved,
    this.milestoneReached,
  });

  final int id;
  final DateTime timestamp;
  final NicotineProductType productType;
  final int unitsAvoided;
  final double moneySaved;
  final String? milestoneReached;

  factory NicotineLog.fromMap(Map<String, dynamic> map) => NicotineLog(
        id: map['id'] as int,
        timestamp: DateTime.parse(map['timestamp'] as String),
        productType: NicotineProductTypeExtension.fromString(
            map['product_type'] as String),
        unitsAvoided: map['units_avoided'] as int,
        moneySaved: (map['money_saved'] as num).toDouble(),
        milestoneReached: map['milestone_reached'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'timestamp': timestamp.toIso8601String(),
        'product_type': productType.name,
        'units_avoided': unitsAvoided,
        'money_saved': moneySaved,
        'milestone_reached': milestoneReached,
      };

  NicotineLog copyWith({
    int? id,
    DateTime? timestamp,
    NicotineProductType? productType,
    int? unitsAvoided,
    double? moneySaved,
    String? milestoneReached,
  }) =>
      NicotineLog(
        id: id ?? this.id,
        timestamp: timestamp ?? this.timestamp,
        productType: productType ?? this.productType,
        unitsAvoided: unitsAvoided ?? this.unitsAvoided,
        moneySaved: moneySaved ?? this.moneySaved,
        milestoneReached: milestoneReached ?? this.milestoneReached,
      );
}

@immutable
class HealthMilestone {
  const HealthMilestone({
    required this.title,
    required this.description,
    required this.timeElapsed,
    required this.icon,
    required this.color,
    this.isReached = false,
    this.reachedAt,
  });

  final String title;
  final String description;
  final Duration timeElapsed;
  final IconData icon;
  final Color color;
  final bool isReached;
  final DateTime? reachedAt;

  factory HealthMilestone.fromDuration(Duration elapsed) {
    final milestones = defaultMilestones();
    for (final m in milestones) {
      if (elapsed >= m.timeElapsed) {
        return m.copyWith(isReached: true, reachedAt: DateTime.now());
      }
    }
    return milestones.firstWhere((m) => elapsed < m.timeElapsed);
  }

  static List<HealthMilestone> defaultMilestones() => [
        HealthMilestone(
          title: '20 minutes',
          description: 'Heart rate and blood pressure drop to normal',
          timeElapsed: const Duration(minutes: 20),
          icon: Icons.favorite_rounded,
          color: Colors.red,
        ),
        HealthMilestone(
          title: '8 hours',
          description: 'Carbon monoxide level in blood drops to normal',
          timeElapsed: const Duration(hours: 8),
          icon: Icons.air_rounded,
          color: Colors.blue,
        ),
        HealthMilestone(
          title: '24 hours',
          description: 'Risk of heart attack begins to drop',
          timeElapsed: const Duration(hours: 24),
          icon: Icons.local_fire_department_rounded,
          color: Colors.orange,
        ),
        HealthMilestone(
          title: '48 hours',
          description: 'Nerve endings start regrowing; smell and taste improve',
          timeElapsed: const Duration(hours: 48),
          icon: Icons.sentiment_satisfied_rounded,
          color: Colors.green,
        ),
        HealthMilestone(
          title: '72 hours',
          description: 'Bronchial tubes relax; breathing becomes easier',
          timeElapsed: const Duration(hours: 72),
          icon: Icons.air_rounded,
          color: Colors.teal,
        ),
        HealthMilestone(
          title: '2 weeks',
          description: 'Circulation improves; walking becomes easier',
          timeElapsed: const Duration(days: 14),
          icon: Icons.directions_walk_rounded,
          color: Colors.indigo,
        ),
        HealthMilestone(
          title: '1 month',
          description:
              'Lung function improves; coughing and shortness of breath decrease',
          timeElapsed: const Duration(days: 30),
          icon: Icons.healing_rounded,
          color: Colors.purple,
        ),
        HealthMilestone(
          title: '1 year',
          description:
              'Risk of coronary heart disease is half that of a smoker',
          timeElapsed: const Duration(days: 365),
          icon: Icons.shield_rounded,
          color: Colors.amber,
        ),
      ];

  HealthMilestone copyWith({
    String? title,
    String? description,
    Duration? timeElapsed,
    IconData? icon,
    Color? color,
    bool? isReached,
    DateTime? reachedAt,
  }) =>
      HealthMilestone(
        title: title ?? this.title,
        description: description ?? this.description,
        timeElapsed: timeElapsed ?? this.timeElapsed,
        icon: icon ?? this.icon,
        color: color ?? this.color,
        isReached: isReached ?? this.isReached,
        reachedAt: reachedAt ?? this.reachedAt,
      );
}

@immutable
class TrackerSettings {
  const TrackerSettings({
    this.cigarettePricePerStick = 18.0,
    this.defaultProductType = NicotineProductType.cigarette,
    this.dailyGoal = 0,
    this.reminderEnabled = false,
    this.reminderTime,
  });

  final double cigarettePricePerStick;
  final NicotineProductType defaultProductType;
  final int dailyGoal;
  final bool reminderEnabled;
  final TimeOfDay? reminderTime;

  TrackerSettings copyWith({
    double? cigarettePricePerStick,
    NicotineProductType? defaultProductType,
    int? dailyGoal,
    bool? reminderEnabled,
    TimeOfDay? reminderTime,
  }) =>
      TrackerSettings(
        cigarettePricePerStick:
            cigarettePricePerStick ?? this.cigarettePricePerStick,
        defaultProductType: defaultProductType ?? this.defaultProductType,
        dailyGoal: dailyGoal ?? this.dailyGoal,
        reminderEnabled: reminderEnabled ?? this.reminderEnabled,
        reminderTime: reminderTime ?? this.reminderTime,
      );
}
