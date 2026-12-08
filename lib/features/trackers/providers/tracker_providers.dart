import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/nicotine_log.dart';
import '../services/nicotine_repository.dart';
import '../../../core/prefs.dart';
import '../../../core/providers.dart';

// Repository provider
final nicotineRepositoryProvider = Provider<NicotineRepository>((ref) {
  return NicotineRepository(ref.watch(appDatabaseProvider));
});

// Settings provider
final trackerSettingsProvider =
    StateNotifierProvider<TrackerSettingsNotifier, TrackerSettings>((ref) {
  return TrackerSettingsNotifier();
});

class TrackerSettingsNotifier extends StateNotifier<TrackerSettings> {
  TrackerSettingsNotifier() : super(const TrackerSettings()) {
    _loadSettings();
  }

  static const _kPrice = 'tracker.cigarette_price_per_stick';
  static const _kProduct = 'tracker.default_product_type';
  static const _kGoal = 'tracker.daily_goal';
  static const _kReminderEnabled = 'tracker.reminder_enabled';
  static const _kReminderHour = 'tracker.reminder_hour';
  static const _kReminderMinute = 'tracker.reminder_minute';

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final price = prefs.getDouble(_kPrice);
    final product = prefs.getString(_kProduct);
    final goal = prefs.getInt(_kGoal);
    final reminderEnabled = prefs.getBool(_kReminderEnabled);
    final hour = prefs.getInt(_kReminderHour);
    final minute = prefs.getInt(_kReminderMinute);

    if (price == null &&
        product == null &&
        goal == null &&
        reminderEnabled == null) {
      return; // Nothing saved yet — keep the defaults.
    }

    state = TrackerSettings(
      cigarettePricePerStick: price ?? state.cigarettePricePerStick,
      defaultProductType: product != null
          ? NicotineProductTypeExtension.fromString(product)
          : state.defaultProductType,
      dailyGoal: goal ?? state.dailyGoal,
      reminderEnabled: reminderEnabled ?? state.reminderEnabled,
      reminderTime: (hour != null && minute != null)
          ? TimeOfDay(hour: hour, minute: minute)
          : state.reminderTime,
    );
  }

  Future<void> updatePrice(double price) async {
    state = state.copyWith(cigarettePricePerStick: price);
    await _saveSettings();
  }

  Future<void> updateProductType(NicotineProductType type) async {
    state = state.copyWith(defaultProductType: type);
    await _saveSettings();
  }

  Future<void> updateDailyGoal(int goal) async {
    state = state.copyWith(dailyGoal: goal);
    await _saveSettings();
  }

  Future<void> updateReminder(bool enabled, TimeOfDay? time) async {
    state = state.copyWith(reminderEnabled: enabled, reminderTime: time);
    await _saveSettings();
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_kPrice, state.cigarettePricePerStick);
    await prefs.setString(_kProduct, state.defaultProductType.name);
    await prefs.setInt(_kGoal, state.dailyGoal);
    await prefs.setBool(_kReminderEnabled, state.reminderEnabled);
    final reminderTime = state.reminderTime;
    if (reminderTime != null) {
      await prefs.setInt(_kReminderHour, reminderTime.hour);
      await prefs.setInt(_kReminderMinute, reminderTime.minute);
    }
  }
}

/// Stable cache keys for [nicotineStatsProvider]. Passing `DateTime.now()` as a
/// family argument created a brand-new provider (and DB query) on every rebuild.
enum StatsPeriod { today, week, month, allTime }

// Stats providers
final nicotineStatsProvider =
    FutureProvider.family<NicotineStats, StatsPeriod>((ref, period) async {
  final repo = ref.watch(nicotineRepositoryProvider);
  final now = DateTime.now();
  final startOfDay = DateTime(now.year, now.month, now.day);
  final start = switch (period) {
    StatsPeriod.today => startOfDay,
    StatsPeriod.week => startOfDay.subtract(Duration(days: now.weekday - 1)),
    StatsPeriod.month => DateTime(now.year, now.month, 1),
    StatsPeriod.allTime => null,
  };
  return repo.getStats(startDate: start, endDate: now);
});

final todayNicotineLogsProvider =
    FutureProvider<List<NicotineLog>>((ref) async {
  final repo = ref.watch(nicotineRepositoryProvider);
  return repo.getTodayLogs();
});

final weekNicotineLogsProvider = FutureProvider<List<NicotineLog>>((ref) async {
  final repo = ref.watch(nicotineRepositoryProvider);
  return repo.getWeekLogs();
});

final monthNicotineLogsProvider =
    FutureProvider<List<NicotineLog>>((ref) async {
  final repo = ref.watch(nicotineRepositoryProvider);
  return repo.getMonthLogs();
});

/// The user's quit date: the earliest pledge they took, or null if they have
/// not pledged yet.
final quitDateProvider = FutureProvider<DateTime?>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  final prefs = ref.watch(sharedPreferencesProvider);
  DateTime? earliest;

  final savedDateRaw = prefs.getString(PrefKeys.pledgeDate);
  if (savedDateRaw != null && savedDateRaw.isNotEmpty) {
    earliest = DateTime.tryParse(savedDateRaw);
  }

  final pledges = await db.select(db.pledges).get();
  for (final pledge in pledges) {
    if (earliest == null || pledge.createdAt.isBefore(earliest)) {
      earliest = pledge.createdAt;
    }
  }
  return earliest;
});

DateTime _dayOnly(DateTime d) => DateTime(d.year, d.month, d.day);
String _dayKey(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

/// Dates the user marked as a smoke/slip day (local-only, no telemetry).
class SlipDaysNotifier extends StateNotifier<Set<String>> {
  SlipDaysNotifier(this._prefs) : super(_load(_prefs));
  final SharedPreferences _prefs;

  static Set<String> _load(SharedPreferences prefs) {
    final raw = prefs.getString(PrefKeys.slipDates);
    if (raw == null || raw.isEmpty) return <String>{};
    try {
      final list = (jsonDecode(raw) as List).cast<String>();
      return list.toSet();
    } catch (_) {
      return <String>{};
    }
  }

  Future<void> toggle(DateTime day) async {
    final key = _dayKey(_dayOnly(day));
    final next = {...state};
    if (!next.remove(key)) next.add(key);
    state = next;
    await _prefs.setString(
        PrefKeys.slipDates, jsonEncode(next.toList()..sort()));
  }

  bool isSlip(DateTime day) => state.contains(_dayKey(_dayOnly(day)));
}

final slipDaysProvider =
    StateNotifierProvider<SlipDaysNotifier, Set<String>>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return SlipDaysNotifier(prefs);
});

/// 3-month day status for the home streak table.
enum DayStatus { clean, slip, none }

class StreakDay {
  const StreakDay({required this.date, required this.status});
  final DateTime date;
  final DayStatus status;
}

final streakCalendarProvider = Provider<List<StreakDay>>((ref) {
  final quitDate = ref.watch(quitDateProvider).valueOrNull;
  final slipDays = ref.watch(slipDaysProvider);
  final now = DateTime.now();
  final today = _dayOnly(now);
  final start = today.subtract(const Duration(days: 90));
  final days = <StreakDay>[];
  for (var d = start; !d.isAfter(today); d = d.add(const Duration(days: 1))) {
    final day = _dayOnly(d);
    final key = _dayKey(day);
    DayStatus status;
    if (quitDate == null) {
      status = slipDays.contains(key) ? DayStatus.slip : DayStatus.none;
    } else {
      final q = _dayOnly(quitDate);
      if (day.isBefore(q)) {
        status = DayStatus.none;
      } else if (slipDays.contains(key)) {
        status = DayStatus.slip;
      } else {
        status = DayStatus.clean;
      }
    }
    days.add(StreakDay(date: day, status: status));
  }
  return days;
});

/// Headline recovery numbers shown on the home and trackers screens.
@immutable
class RecoveryStats {
  const RecoveryStats({
    this.streakDays = 0,
    this.moneySaved = 0,
    this.cigsAvoided = 0,
    this.quitDate,
  });

  final int streakDays;
  final double moneySaved;
  final int cigsAvoided;
  final DateTime? quitDate;

  Duration get elapsed =>
      quitDate == null ? Duration.zero : DateTime.now().difference(quitDate!);
}

/// Real streak and all-time nicotine totals, read from the local DB.
final recoveryStatsProvider = FutureProvider<RecoveryStats>((ref) async {
  final stats =
      await ref.watch(nicotineStatsProvider(StatsPeriod.allTime).future);
  final quitDate = await ref.watch(quitDateProvider.future);

  var streakDays = 0;
  if (quitDate != null) {
    final today = DateTime.now();
    final startOfToday = DateTime(today.year, today.month, today.day);
    final startOfQuit = DateTime(quitDate.year, quitDate.month, quitDate.day);
    streakDays = startOfToday.difference(startOfQuit).inDays;
    if (streakDays < 0) streakDays = 0;
  }

  return RecoveryStats(
    streakDays: streakDays,
    moneySaved: stats.totalMoneySaved,
    cigsAvoided: stats.totalUnitsAvoided,
    quitDate: quitDate,
  );
});

/// Aggregated recovery progress summary for the Trackers -> Recovery Progress section.
@immutable
class ProgressSummary {
  const ProgressSummary({
    required this.currentStreakDays,
    required this.bestStreakDays,
    required this.totalCleanDays,
    required this.nextMilestoneDays,
    required this.milestoneProgress,
    required this.moneySaved,
    required this.hoursSaved,
  });

  final int currentStreakDays;
  final int bestStreakDays;
  final int totalCleanDays;
  final int nextMilestoneDays;
  final double milestoneProgress;
  final double moneySaved;
  final double hoursSaved;
}

const List<int> _milestoneTargets = [1, 3, 7, 14, 30, 60, 90, 180, 365];

/// Computes streak, milestone, and estimated time/life saved metrics purely
/// from local calendar and recovery totals.
ProgressSummary computeProgressSummary({
  required RecoveryStats stats,
  required List<StreakDay> calendar,
}) {
  var bestRun = 0;
  var activeRun = 0;
  var cleanCount = 0;

  for (final d in calendar) {
    if (d.status == DayStatus.clean) {
      cleanCount++;
      activeRun++;
      if (activeRun > bestRun) bestRun = activeRun;
    } else if (d.status == DayStatus.slip) {
      activeRun = 0;
    }
  }

  // If user has a quit date older than 90 days with no recent slips, allow
  // elapsed streak to anchor current/best.
  final current = calendar.isNotEmpty && calendar.last.status == DayStatus.slip
      ? 0
      : (activeRun > 0 ? activeRun : stats.streakDays);
  final best = bestRun > current ? bestRun : current;
  final totalClean = cleanCount > stats.streakDays ? cleanCount : stats.streakDays;

  var prevMilestone = 0;
  var nextMilestone = _milestoneTargets.last;
  for (final target in _milestoneTargets) {
    if (current < target) {
      nextMilestone = target;
      break;
    }
    prevMilestone = target;
  }

  final span = nextMilestone - prevMilestone;
  final progress = current >= _milestoneTargets.last || span <= 0
      ? 1.0
      : ((current - prevMilestone) / span).clamp(0.0, 1.0);

  // Conservative estimate: 11 minutes per avoided stick or 0.5 hrs/clean day
  // reclaimed from cravings/routines when sticks avoided is zero.
  final hoursFromUnits = (stats.cigsAvoided * 11) / 60.0;
  final hoursSaved =
      hoursFromUnits > 0 ? hoursFromUnits : totalClean * 0.5;

  return ProgressSummary(
    currentStreakDays: current,
    bestStreakDays: best,
    totalCleanDays: totalClean,
    nextMilestoneDays: nextMilestone,
    milestoneProgress: progress,
    moneySaved: stats.moneySaved,
    hoursSaved: hoursSaved,
  );
}

final recoveryProgressProvider = Provider<ProgressSummary>((ref) {
  final stats =
      ref.watch(recoveryStatsProvider).valueOrNull ?? const RecoveryStats();
  final calendar = ref.watch(streakCalendarProvider);
  return computeProgressSummary(stats: stats, calendar: calendar);
});

// Health milestones provider
final healthMilestonesProvider = Provider<List<HealthMilestone>>((ref) {
  // Compute based on quit date from settings or first log
  // For now, return default milestones
  return HealthMilestone.defaultMilestones();
});

// Tracker controller for adding logs
final trackerControllerProvider =
    StateNotifierProvider<TrackerController, TrackerState>((ref) {
  return TrackerController(ref);
});

@immutable
class TrackerState {
  const TrackerState({
    this.isLoading = false,
    this.error,
    this.lastAddedLog,
  });

  final bool isLoading;
  final String? error;
  final NicotineLog? lastAddedLog;

  static const Object _unset = Object();

  /// [error] accepts an explicit `null` to clear it.
  TrackerState copyWith({
    bool? isLoading,
    Object? error = _unset,
    NicotineLog? lastAddedLog,
  }) =>
      TrackerState(
        isLoading: isLoading ?? this.isLoading,
        error: identical(error, _unset) ? this.error : error as String?,
        lastAddedLog: lastAddedLog ?? this.lastAddedLog,
      );
}

class TrackerController extends StateNotifier<TrackerState> {
  TrackerController(this._ref) : super(const TrackerState());

  final Ref _ref;

  NicotineRepository get _repo => _ref.read(nicotineRepositoryProvider);

  Future<void> addLog({
    required NicotineProductType productType,
    required int units,
    double? customPricePerUnit,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Read settings at call time: the notifier loads saved values
      // asynchronously after construction, so caching them went stale.
      final settings = _ref.read(trackerSettingsProvider);
      final pricePerUnit =
          customPricePerUnit ?? settings.cigarettePricePerStick;

      // Check for milestones
      final todayLogs = await _repo.getTodayLogs();
      final totalToday = todayLogs.fold(0, (sum, l) => sum + l.unitsAvoided);
      final newTotal = totalToday + units;

      String? milestone;
      if (newTotal >= 10 && totalToday < 10) {
        milestone = 'First 10 today! 🎉';
      } else if (newTotal >= 20 && totalToday < 20) {
        milestone = '20 avoided today! 💪';
      }

      final logId = await _repo.addLog(
        productType: productType,
        unitsAvoided: units,
        moneySaved: units * pricePerUnit,
        milestoneReached: milestone,
      );

      final newLog = NicotineLog(
        id: logId,
        timestamp: DateTime.now(),
        productType: productType,
        unitsAvoided: units,
        moneySaved: units * pricePerUnit,
        milestoneReached: milestone,
      );

      // Nothing else invalidates these, so the dashboard used to show stale
      // totals until the app restarted.
      _ref.invalidate(todayNicotineLogsProvider);
      _ref.invalidate(weekNicotineLogsProvider);
      _ref.invalidate(monthNicotineLogsProvider);
      _ref.invalidate(nicotineStatsProvider);
      _ref.invalidate(recoveryStatsProvider);

      state = state.copyWith(
        isLoading: false,
        error: null,
        lastAddedLog: newLog,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> quickAddDefault() async {
    final settings = _ref.read(trackerSettingsProvider);
    await addLog(
      productType: settings.defaultProductType,
      units: 1,
    );
  }
}
