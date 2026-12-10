import '../../core/i18n/generated/app_localizations.dart';

/// Stable ids for the intake preset options. The UI always shows the
/// localized label for an id, while persistence keeps the canonical
/// English label (see the `*Canonical` maps) so stored data and the
/// profile screen stay valid whichever language was picked at intake.
const List<String> kIntakeAddictionIds = [
  'smoking',
  'vaping',
  'alcohol',
  'phone',
  'gambling',
  'other',
];

const List<String> kIntakeHabitIds = [
  'pushups',
  'reading',
  'music',
  'meditation',
  'sports',
];

const List<String> kIntakeDurationIds = [
  'recent',
  'underYear',
  'developing',
  'longTerm',
];

/// Canonical (English) persisted forms, exactly as stored before
/// localization existed.
const Map<String, String> kIntakeAddictionCanonical = {
  'smoking': 'Smoking / Cigarettes',
  'vaping': 'Vaping / E-Cigarettes',
  'alcohol': 'Alcohol / Drinking',
  'phone': 'Phone / Screen Addiction',
  'gambling': 'Gambling / Betting',
  'other': 'Other Substance',
};

const Map<String, String> kIntakeHabitCanonical = {
  'pushups': 'Push-ups & Fitness',
  'reading': 'Reading & Learning',
  'music': 'Music & Creative Arts',
  'meditation': 'Meditation & Breathing',
  'sports': 'Outdoor Sports',
};

const Map<String, String> kIntakeDurationCanonical = {
  'recent': 'Less than 6 months',
  'underYear': '6 - 12 months',
  'developing': '1 - 3 years',
  'longTerm': 'More than 3 years',
};

String _reverseLookup(Map<String, String> canonicalById, String value) {
  for (final entry in canonicalById.entries) {
    if (entry.value == value) return entry.key;
  }
  return value;
}

/// Display label for an intake addiction id; custom free-text entries
/// (which are stored verbatim) pass through unchanged.
String intakeAddictionLabel(AppLocalizations l10n, String idOrCustom) =>
    switch (idOrCustom) {
      'smoking' => l10n.intakeAddictionSmoking,
      'vaping' => l10n.intakeAddictionVaping,
      'alcohol' => l10n.intakeAddictionAlcohol,
      'phone' => l10n.intakeAddictionPhone,
      'gambling' => l10n.intakeAddictionGambling,
      'other' => l10n.intakeAddictionOther,
      _ => idOrCustom,
    };

/// Display label for an already-stored addiction value (canonical
/// English preset or custom text) in the current language.
String intakeAddictionDisplay(AppLocalizations l10n, String stored) =>
    intakeAddictionLabel(
      l10n,
      _reverseLookup(kIntakeAddictionCanonical, stored),
    );

/// Canonical persisted form of an intake addiction id; custom entries
/// pass through unchanged.
String intakeAddictionCanonical(String idOrCustom) =>
    kIntakeAddictionCanonical[idOrCustom] ?? idOrCustom;

String intakeHabitLabel(AppLocalizations l10n, String idOrCustom) =>
    switch (idOrCustom) {
      'pushups' => l10n.intakeHobbyPushups,
      'reading' => l10n.intakeHobbyReading,
      'music' => l10n.intakeHobbyMusic,
      'meditation' => l10n.intakeHobbyMeditation,
      'sports' => l10n.intakeHobbySports,
      _ => idOrCustom,
    };

String intakeHabitDisplay(AppLocalizations l10n, String stored) =>
    intakeHabitLabel(l10n, _reverseLookup(kIntakeHabitCanonical, stored));

String intakeHabitCanonical(String idOrCustom) =>
    kIntakeHabitCanonical[idOrCustom] ?? idOrCustom;

String intakeDurationLabel(AppLocalizations l10n, String idOrStored) {
  final id = kIntakeDurationCanonical.containsKey(idOrStored)
      ? idOrStored
      : _reverseLookup(kIntakeDurationCanonical, idOrStored);
  return switch (id) {
    'recent' => l10n.intakeDurationRecent,
    'underYear' => l10n.intakeDurationUnderYear,
    'developing' => l10n.intakeDurationDeveloping,
    'longTerm' => l10n.intakeDurationLongTerm,
    _ => idOrStored,
  };
}

String intakeDurationSubLabel(AppLocalizations l10n, String idOrStored) {
  final id = kIntakeDurationCanonical.containsKey(idOrStored)
      ? idOrStored
      : _reverseLookup(kIntakeDurationCanonical, idOrStored);
  return switch (id) {
    'recent' => l10n.intakeDurationRecentSub,
    'underYear' => l10n.intakeDurationUnderYearSub,
    'developing' => l10n.intakeDurationDevelopingSub,
    'longTerm' => l10n.intakeDurationLongTermSub,
    _ => idOrStored,
  };
}

String intakeDurationCanonical(String idOrStored) =>
    kIntakeDurationCanonical[idOrStored] ?? idOrStored;

/// Localized-label → id lookup for matching free-text custom entries
/// against presets (also accepts the canonical English label).
Map<String, String> intakePresetLookup(
  AppLocalizations l10n,
  List<String> ids,
  String Function(AppLocalizations, String) labelOf,
  Map<String, String> canonicalById,
) {
  final lookup = <String, String>{};
  for (final id in ids) {
    lookup[labelOf(l10n, id).toLowerCase()] = id;
    final canonical = canonicalById[id];
    if (canonical != null) lookup[canonical.toLowerCase()] = id;
  }
  return lookup;
}
