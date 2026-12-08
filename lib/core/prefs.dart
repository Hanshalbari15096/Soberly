import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// SharedPreferences instance loaded once in `main()` and injected here.
///
/// Overriding a provider keeps [SharedPreferences.getInstance] out of the
/// widget tree, which makes the startup redirect synchronous and testable.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main()',
  ),
);

/// Keys that survive across launches.
class PrefKeys {
  const PrefKeys._();

  static const onboardingCompleted = 'onboarding_completed';
  static const pledgeTaken = 'pledge_taken';
  static const pledgeText = 'pledge_text';
  static const pledgeDate = 'pledge_date';
  static const localeCode = 'locale_code';
  static const themeMode = 'theme_mode';
  static const themePalette = 'theme_palette';
  static const emergencyContacts = 'emergency_contacts';
  static const persona = 'selected_persona';
  static const addictionType = 'addiction_type';
  static const addictionTypesList = 'addiction_types_list';
  static const startedDuration = 'started_duration';
  static const preferredHabit = 'preferred_habit';
  static const preferredHabitsList = 'preferred_habits_list';
  static const pushupCount = 'pushup_count';
  /// JSON list of ISO-8601 yyyy-mm-dd dates the user marked as a smoke/slip day.
  static const slipDates = 'slip_dates';

  // ---- Optional app lock ------------------------------------------------
  // A local PIN that keeps the app closed when someone else picks up the
  // phone. Only a salted SHA-256 hash is stored, never the PIN itself.
  static const lockEnabled = 'lock_enabled';
  static const lockPinHash = 'lock_pin_hash';
  static const lockPinSalt = 'lock_pin_salt';
  static const lockBiometric = 'lock_biometric';

  /// Daily reminders as a JSON map of `{mood: {enabled, hour, minute}, ...}`.
  static const reminders = 'reminders_json';

  static const personalGoal = 'personal_goal';
  static const goalTargetDays = 'goal_target_days';
  static const costBenefitJson = 'cost_benefit_json';
}
