import 'dart:convert';

import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../../core/prefs.dart';

/// The two local reminders the user can switch on.
///
/// Nothing here talks to a server: the OS wakes the app's own scheduler at the
/// chosen time and shows a notification from the bundled strings.
class ReminderSettings {
  const ReminderSettings({
    this.moodEnabled = false,
    this.moodTime = const TimeOfDay(hour: 9, minute: 0),
    this.journalEnabled = false,
    this.journalTime = const TimeOfDay(hour: 20, minute: 30),
  });

  final bool moodEnabled;
  final TimeOfDay moodTime;
  final bool journalEnabled;
  final TimeOfDay journalTime;

  bool get anyEnabled => moodEnabled || journalEnabled;

  ReminderSettings copyWith({
    bool? moodEnabled,
    TimeOfDay? moodTime,
    bool? journalEnabled,
    TimeOfDay? journalTime,
  }) =>
      ReminderSettings(
        moodEnabled: moodEnabled ?? this.moodEnabled,
        moodTime: moodTime ?? this.moodTime,
        journalEnabled: journalEnabled ?? this.journalEnabled,
        journalTime: journalTime ?? this.journalTime,
      );

  Map<String, dynamic> toJson() => {
        'mood': moodEnabled,
        'moodHour': moodTime.hour,
        'moodMinute': moodTime.minute,
        'journal': journalEnabled,
        'journalHour': journalTime.hour,
        'journalMinute': journalTime.minute,
      };

  static ReminderSettings fromJson(Map<String, dynamic> json) {
    TimeOfDay time(String h, String m, TimeOfDay fallback) {
      final hour = json[h];
      final minute = json[m];
      if (hour is! int || minute is! int) return fallback;
      return TimeOfDay(hour: hour, minute: minute);
    }

    const defaults = ReminderSettings();
    return ReminderSettings(
      moodEnabled: json['mood'] == true,
      moodTime: time('moodHour', 'moodMinute', defaults.moodTime),
      journalEnabled: json['journal'] == true,
      journalTime: time('journalHour', 'journalMinute', defaults.journalTime),
    );
  }
}

class RemindersNotifier extends StateNotifier<ReminderSettings> {
  RemindersNotifier(this._prefs) : super(_load(_prefs));

  final SharedPreferences _prefs;

  static ReminderSettings _load(SharedPreferences prefs) {
    final raw = prefs.getString(PrefKeys.reminders);
    if (raw == null || raw.isEmpty) return const ReminderSettings();
    try {
      return ReminderSettings.fromJson(
        Map<String, dynamic>.from(jsonDecode(raw) as Map),
      );
    } on FormatException {
      return const ReminderSettings();
    }
  }

  Future<void> setMood({required bool enabled, TimeOfDay? time}) =>
      _update(state.copyWith(moodEnabled: enabled, moodTime: time));

  Future<void> setJournal({required bool enabled, TimeOfDay? time}) =>
      _update(state.copyWith(journalEnabled: enabled, journalTime: time));

  /// Used by "delete all data": puts the switches back to off and forgets the
  /// stored times so a fresh install does not inherit them.
  Future<void> reset() => _update(const ReminderSettings());

  Future<void> _update(ReminderSettings next) async {
    state = next;
    await _prefs.setString(PrefKeys.reminders, jsonEncode(next.toJson()));
  }
}

final remindersProvider =
    StateNotifierProvider<RemindersNotifier, ReminderSettings>((ref) {
  return RemindersNotifier(ref.watch(sharedPreferencesProvider));
});

/// Wrapper around `flutter_local_notifications`.
///
/// The plugin is only touched on Android/iOS; on other platforms every call is
/// a no-op so unit tests and desktop builds keep working.
class ReminderService {
  ReminderService();

  static const _moodId = 4201;
  static const _journalId = 4202;
  static const _channelId = 'muktipath_reminders';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  bool get _supported =>
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;

  Future<void> init() async {
    if (_initialized || !_supported) return;
    tzdata.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      // Unknown zone: keep UTC rather than failing to schedule at all.
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
    );
    _initialized = true;
  }

  /// Asks for the Android 13+ notification permission. Returns false when the
  /// user or the OS says no.
  Future<bool> requestPermission() async {
    if (!_supported) return false;
    await init();
    if (defaultTargetPlatform == TargetPlatform.android) {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      final granted = await android?.requestNotificationsPermission();
      return granted ?? false;
    }
    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    final granted = await ios?.requestPermissions(alert: true, badge: true);
    return granted ?? false;
  }

  /// Replaces both schedules to match [settings] and the current locale.
  Future<void> sync(
    ReminderSettings settings, {
    required String moodTitle,
    required String moodBody,
    required String journalTitle,
    required String journalBody,
  }) async {
    if (!_supported) return;
    await init();
    await _plugin.cancel(id: _moodId);
    await _plugin.cancel(id: _journalId);

    if (settings.moodEnabled) {
      await _schedule(
        id: _moodId,
        time: settings.moodTime,
        title: moodTitle,
        body: moodBody,
      );
    }
    if (settings.journalEnabled) {
      await _schedule(
        id: _journalId,
        time: settings.journalTime,
        title: journalTitle,
        body: journalBody,
      );
    }
  }

  /// Cancels both schedules. Called before a full data wipe.
  Future<void> cancelAll() async {
    if (!_supported) return;
    await init();
    await _plugin.cancel(id: _moodId);
    await _plugin.cancel(id: _journalId);
  }

  Future<void> _schedule({
    required int id,
    required TimeOfDay time,
    required String title,
    required String body,
  }) {
    return _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: _nextInstanceOf(time),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          'Reminders',
          channelDescription:
              'Daily mood and journal nudges, scheduled locally',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }

  /// The next time [time] occurs, in the device's zone. Inexact scheduling is
  /// intentional: it needs no alarm permission and a few minutes of drift is
  /// irrelevant for a journal nudge.
  tz.TZDateTime _nextInstanceOf(TimeOfDay time) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );
    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}

final reminderServiceProvider = Provider<ReminderService>((ref) {
  final service = ReminderService();
  ref.onDispose(() {});
  return service;
});
