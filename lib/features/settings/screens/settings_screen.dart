import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/theme/theme.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../core/prefs.dart';
import '../../../core/providers.dart';
import '../../../shared/emergency_contacts.dart';
import '../../../shared/widgets/clay_widgets.dart';
import '../../community/providers/community_providers.dart';
import '../../craving/providers/coping_providers.dart';
import '../../craving/providers/craving_providers.dart';
import '../../action_plan/providers/action_plan_providers.dart';
import '../../journal/providers/insights_providers.dart';
import '../../journal/providers/journal_providers.dart';
import '../../mitr/providers/mitr_provider.dart';
import '../../mitr/providers/mitr_settings_provider.dart';
import '../../onboarding/screens/persona_screen.dart';
import '../../onboarding/screens/privacy_screen.dart';
import '../../pledge/screens/pledge_screen.dart';
import '../../security/lock_providers.dart';
import '../../security/widgets/lock_screen.dart';
import '../../trackers/providers/tracker_providers.dart';
import '../providers/reminder_providers.dart';

/// Settings: language, appearance, trusted contacts and the data wipe that
/// the onboarding privacy screen promises.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  static const _appVersion = '1.0.0';

  Future<void> _deleteAllData(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.settingsDeleteAll),
        content: Text(l10n.settingsDeleteAllBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: ClayTokens.sos),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await ref.read(appDatabaseProvider).wipeAllData();
    await ref.read(sharedPreferencesProvider).clear();
    await ref.read(mitrSettingsProvider.notifier).clear();
    await ref.read(reminderServiceProvider).cancelAll();
    await ref.read(remindersProvider.notifier).reset();

    // Clear all in-memory state so nothing stale survives the wipe.
    ref.read(emergencyContactsProvider.notifier).state = const [];
    // The lock keys lived in prefs; leaving the gate armed without a stored PIN
    // would lock the user out of their own app.
    ref.read(lockEnabledProvider.notifier).state = false;
    ref.read(unlockedProvider.notifier).state = true;
    ref.read(chatControllerProvider.notifier).reset();
    ref.read(selectedPersonaProvider.notifier).state = null;
    ref.read(privacyAcceptedProvider.notifier).state = false;
    ref.read(pledgeTextProvider.notifier).state = '';
    ref.read(appPaletteProvider.notifier).state = AppThemePalette.teal;
    ref.read(themeModeProvider.notifier).state = ThemeMode.light;
    ref.read(localeProvider.notifier).state = const Locale('hi', 'IN');
    ref.invalidate(todayNicotineLogsProvider);
    ref.invalidate(weekNicotineLogsProvider);
    ref.invalidate(monthNicotineLogsProvider);
    ref.invalidate(nicotineStatsProvider);
    ref.invalidate(quitDateProvider);
    ref.invalidate(recoveryStatsProvider);
    ref.invalidate(cravingsTodayProvider);
    ref.invalidate(weeklyCravingTrendProvider);
    ref.invalidate(recentTriggersProvider);
    ref.invalidate(pledgesProvider);
    ref.invalidate(journalEntriesProvider);
    ref.invalidate(actionPlanItemsProvider);
    ref.invalidate(copingTodayProvider);
    ref.invalidate(wellnessSummaryProvider);
    ref.invalidate(latestPledgeProvider);

    if (!context.mounted) return;
    // Prefs are gone, so the router redirect lands on language selection.
    context.go('/language');
  }

  Future<void> _call(BuildContext context, String phone) async {
    final l10n = AppLocalizations.of(context)!;
    final uri = Uri.parse('tel:$phone');
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.dialFallback(phone))),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final locale = ref.watch(localeProvider);
    final contacts = ref.watch(emergencyContactsProvider);

    return Scaffold(
      appBar: AppBar(
        leading: ClayButton(
          icon: const Icon(Icons.arrow_back_rounded, size: 20),
          semanticLabel: l10n.backLabel,
          onPressed: () => context.pop(),
          variant: ClayButtonVariant.ghost,
          size: ClayButtonSize.small,
          padding: const EdgeInsets.all(8),
          child: const SizedBox.shrink(),
        ),
        title: Text(l10n.settingsTitle),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          _SectionLabel(text: l10n.settingsLanguage),
          ClaySegmentedControl<String>(
            segments: {
              'hi': l10n.langHindi,
              'en': l10n.langEnglish,
              'gu': l10n.langGujarati,
            },
            selectedValue: locale.languageCode,
            onChanged: (code) {
              ref.read(localeProvider.notifier).state = switch (code) {
                'en' => const Locale('en', 'US'),
                'gu' => const Locale('gu', 'IN'),
                _ => const Locale('hi', 'IN'),
              };
              unawaited(
                ref.read(sharedPreferencesProvider).setString(
                      PrefKeys.localeCode,
                      code,
                    ),
              );
            },
          ),
          const SizedBox(height: 24),
          _SectionLabel(text: l10n.settingsAppearance),
          const _ThemePaletteSelector(),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                  child: _SectionLabel(text: l10n.settingsEmergencyContacts)),
              IconButton(
                icon: const Icon(Icons.add_rounded, size: 20),
                color: theme.colorScheme.primary,
                tooltip: l10n.settingsAddContact,
                onPressed: () => showAddEmergencyContactDialog(context, ref),
              ),
            ],
          ),
          if (contacts.isEmpty)
            Text(
              l10n.settingsEmergencyEmpty,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            )
          else
            ...contacts.map(
              (contact) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ClayCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.person_rounded,
                        size: 22,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              contact.name,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              contact.phone,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.call_rounded, size: 20),
                        color: ClayTokens.success,
                        tooltip: l10n.sosCallNow,
                        onPressed: () => _call(context, contact.phone),
                      ),
                      IconButton(
                        icon:
                            const Icon(Icons.delete_outline_rounded, size: 20),
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.5),
                        tooltip: l10n.settingsContactRemove,
                        onPressed: () => unawaited(
                          setEmergencyContacts(
                            ref,
                            contacts
                                .where((c) => c.phone != contact.phone)
                                .toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          const SizedBox(height: 24),
          _SectionLabel(text: l10n.settingsPrivacy),
          Text(
            l10n.settingsPrivacyBody,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          const _LockSettingsCard(),
          const SizedBox(height: 24),
          _SectionLabel(text: l10n.settingsMitr),
          Text(
            l10n.settingsMitrBody,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          const _MitrSettingsCard(),
          const SizedBox(height: 24),
          _SectionLabel(text: l10n.settingsReminders),
          Text(
            l10n.settingsRemindersBody,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          const _ReminderSettingsCard(),
          const SizedBox(height: 24),
          _SectionLabel(text: l10n.settingsData),
          Text(
            '${l10n.settingsDataBody}\n\n${l10n.settingsWipeIncludes}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          ClayButton(
            icon: const Icon(Icons.delete_forever_rounded, size: 20),
            onPressed: () => _deleteAllData(context, ref),
            variant: ClayButtonVariant.sos,
            size: ClayButtonSize.medium,
            isFullWidth: true,
            child: Text(l10n.settingsDeleteAll),
          ),
          const SizedBox(height: 32),
          _SectionLabel(text: l10n.settingsAbout),
          Text(
            l10n.settingsVersion(_appVersion),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}

/// App-lock controls: the switch, and a way to set or change the PIN.
/// A switch row that is not a [ListTile]: these rows sit inside a decorated
/// [ClayCard], where ListTile's ink would be invisible and Flutter asserts.
class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  final IconData icon;
  final Widget title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                title,
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _LockSettingsCard extends ConsumerWidget {
  const _LockSettingsCard();

  Future<void> _setPin(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final pin = await showPinSetupDialog(context);
    if (pin == null) return;
    await ref.read(lockControllerProvider).setPin(pin);
    messenger.showSnackBar(SnackBar(content: Text(l10n.settingsLockPinSaved)));
  }

  Future<void> _turnOff(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    await ref.read(lockControllerProvider).disable();
    messenger.showSnackBar(SnackBar(content: Text(l10n.settingsLockOff)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final enabled = ref.watch(lockEnabledProvider);
    final hasPin = ref.read(lockControllerProvider).hasPin;

    return ClayCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        children: [
          _SwitchRow(
            icon: enabled ? Icons.lock_rounded : Icons.lock_open_rounded,
            title: Text(
              l10n.settingsLockEnable,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            value: enabled,
            onChanged: (value) {
              if (value) {
                unawaited(_setPin(context, ref));
              } else {
                unawaited(_turnOff(context, ref));
              }
            },
          ),
          if (hasPin)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                icon: const Icon(Icons.pin_rounded, size: 18),
                label: Text(l10n.settingsLockChangePin),
                onPressed: () => _setPin(context, ref),
              ),
            ),
        ],
      ),
    );
  }
}

/// Online Mitr is opt-in and off by default. With no key there is no outbound
/// call at all, which is what keeps the "stays on this phone" promise honest.
class _MitrSettingsCard extends ConsumerWidget {
  const _MitrSettingsCard();

  Future<void> _promptKey(
    BuildContext context,
    WidgetRef ref, {
    bool enableAfterSave = false,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final key = await showDialog<String>(
      context: context,
      builder: (_) => const _MitrKeyDialog(),
    );
    if (key == null || key.isEmpty) return;

    await ref.read(mitrSettingsProvider.notifier).saveKey(key);
    if (enableAfterSave) {
      await ref.read(mitrSettingsProvider.notifier).setEnabled(true);
    }
    messenger.showSnackBar(SnackBar(content: Text(l10n.settingsMitrSaved)));
  }

  Future<void> _removeKey(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    await ref.read(mitrSettingsProvider.notifier).clear();
    messenger.showSnackBar(SnackBar(content: Text(l10n.settingsMitrRemoved)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(mitrSettingsProvider);
    final enabled = settings.isUsable;

    return ClayCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        children: [
          _SwitchRow(
            icon: enabled ? Icons.cloud_done_rounded : Icons.cloud_off_rounded,
            title: Text(
              l10n.settingsMitrEnable,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: settings.hasKey
                ? l10n.settingsMitrKeyPresent
                : l10n.settingsMitrKeyMissing,
            value: enabled,
            onChanged: (value) async {
              if (value && !settings.hasKey) {
                // Ask for the key first rather than switching on an empty
                // credential — "enabled" should always mean "will work".
                await _promptKey(context, ref, enableAfterSave: true);
                return;
              }
              await ref.read(mitrSettingsProvider.notifier).setEnabled(value);
            },
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Wrap(
              spacing: 4,
              children: [
                TextButton.icon(
                  icon: const Icon(Icons.key_rounded, size: 18),
                  label: Text(
                    settings.hasKey
                        ? l10n.settingsMitrChangeKey
                        : l10n.settingsMitrAddKey,
                  ),
                  onPressed: () => _promptKey(context, ref),
                ),
                if (settings.hasKey)
                  TextButton.icon(
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    label: Text(l10n.settingsMitrRemoveKey),
                    onPressed: () => _removeKey(context, ref),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The key never appears in the settings list itself — it is entered once, in a
/// dialog, and stored in the platform keystore.
class _MitrKeyDialog extends StatefulWidget {
  const _MitrKeyDialog();

  @override
  State<_MitrKeyDialog> createState() => _MitrKeyDialogState();
}

class _MitrKeyDialogState extends State<_MitrKeyDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.settingsMitrKeyTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            obscureText: true,
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(
              labelText: l10n.settingsMitrKeyLabel,
              hintText: l10n.settingsMitrKeyHint,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.settingsMitrKeyHelp,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            final value = _controller.text.trim();
            Navigator.of(context).pop(value.isEmpty ? null : value);
          },
          child: Text(l10n.settingsMitrSave),
        ),
      ],
    );
  }
}

/// Two daily local notifications. Nothing is uploaded; the OS schedules them.
class _ReminderSettingsCard extends ConsumerWidget {
  const _ReminderSettingsCard();

  Future<void> _apply(
    BuildContext context,
    WidgetRef ref,
    ReminderSettings settings,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final service = ref.read(reminderServiceProvider);
    if (settings.anyEnabled) {
      final granted = await service.requestPermission();
      if (!granted) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.settingsReminderDenied)),
        );
        return;
      }
    }
    await service.sync(
      settings,
      moodTitle: l10n.appTitle,
      moodBody: l10n.journalMoodToday,
      journalTitle: l10n.appTitle,
      journalBody: l10n.journalCheckInCta,
    );
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.settingsReminderSaved)),
    );
  }

  Future<void> _pickTime(
    BuildContext context,
    WidgetRef ref, {
    required bool journal,
  }) async {
    final settings = ref.read(remindersProvider);
    final picked = await showTimePicker(
      context: context,
      initialTime: journal ? settings.journalTime : settings.moodTime,
    );
    if (picked == null) return;
    final notifier = ref.read(remindersProvider.notifier);
    if (journal) {
      await notifier.setJournal(enabled: settings.journalEnabled, time: picked);
    } else {
      await notifier.setMood(enabled: settings.moodEnabled, time: picked);
    }
    if (!context.mounted) return;
    await _apply(context, ref, ref.read(remindersProvider));
  }

  String _format(BuildContext context, TimeOfDay time) => time.format(context);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(remindersProvider);

    return ClayCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        children: [
          _SwitchRow(
            icon: Icons.sentiment_satisfied_alt_rounded,
            title: Text(
              l10n.settingsReminderMood,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: settings.moodEnabled
                ? '${l10n.settingsReminderTime}: ${_format(context, settings.moodTime)}'
                : null,
            value: settings.moodEnabled,
            onChanged: (value) async {
              await ref
                  .read(remindersProvider.notifier)
                  .setMood(enabled: value);
              if (!context.mounted) return;
              await _apply(context, ref, ref.read(remindersProvider));
            },
          ),
          if (settings.moodEnabled)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => _pickTime(context, ref, journal: false),
                child: Text(l10n.settingsReminderTime),
              ),
            ),
          const Divider(height: 1),
          _SwitchRow(
            icon: Icons.edit_note_rounded,
            title: Text(
              l10n.settingsReminderJournal,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: settings.journalEnabled
                ? '${l10n.settingsReminderTime}: ${_format(context, settings.journalTime)}'
                : null,
            value: settings.journalEnabled,
            onChanged: (value) async {
              await ref
                  .read(remindersProvider.notifier)
                  .setJournal(enabled: value);
              if (!context.mounted) return;
              await _apply(context, ref, ref.read(remindersProvider));
            },
          ),
          if (settings.journalEnabled)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => _pickTime(context, ref, journal: true),
                child: Text(l10n.settingsReminderTime),
              ),
            ),
        ],
      ),
    );
  }
}

class _ThemePaletteSelector extends ConsumerWidget {
  const _ThemePaletteSelector();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPalette = ref.watch(appPaletteProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _ThemeModeSegmentedControl(),
        const SizedBox(height: 18),
        SizedBox(
          height: 195,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            itemCount: AppThemePalette.values.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final palette = AppThemePalette.values[index];
              final isSelected = palette == currentPalette;
              return _PhoneMockupCard(
                palette: palette,
                isSelected: isSelected,
                onTap: () {
                  ref.read(appPaletteProvider.notifier).state = palette;
                  unawaited(
                    ref.read(sharedPreferencesProvider).setString(
                          PrefKeys.themePalette,
                          palette.name,
                        ),
                  );
                  final mode =
                      palette.isDark ? ThemeMode.dark : ThemeMode.light;
                  ref.read(themeModeProvider.notifier).state = mode;
                  unawaited(
                    ref.read(sharedPreferencesProvider).setString(
                          PrefKeys.themeMode,
                          mode == ThemeMode.dark ? 'dark' : 'light',
                        ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ThemeModeSegmentedControl extends ConsumerWidget {
  const _ThemeModeSegmentedControl();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isDark = theme.brightness == Brightness.dark;
    final currentPalette = ref.watch(appPaletteProvider);
    final themeMode = ref.watch(themeModeProvider);

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF1E2426)
              : theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(ClayTokens.radiusFull),
          border: Border.all(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSegment(
                context,
                ref,
                label: l10n.themeSystem,
                isSelected: themeMode == ThemeMode.system,
                onTap: () {
                  ref.read(themeModeProvider.notifier).state = ThemeMode.system;
                  unawaited(
                    ref.read(sharedPreferencesProvider).setString(
                          PrefKeys.themeMode,
                          'system',
                        ),
                  );
                },
              ),
              _buildSegment(
                context,
                ref,
                label: l10n.themeLight,
                isSelected:
                    themeMode == ThemeMode.light && !currentPalette.isDark,
                onTap: () {
                  ref.read(themeModeProvider.notifier).state = ThemeMode.light;
                  if (currentPalette.isDark) {
                    ref.read(appPaletteProvider.notifier).state =
                        AppThemePalette.teal;
                    unawaited(
                      ref.read(sharedPreferencesProvider).setString(
                            PrefKeys.themePalette,
                            'teal',
                          ),
                    );
                  }
                  unawaited(
                    ref.read(sharedPreferencesProvider).setString(
                          PrefKeys.themeMode,
                          'light',
                        ),
                  );
                },
              ),
              _buildSegment(
                context,
                ref,
                label: l10n.themeDark,
                isSelected:
                    currentPalette.isDark || themeMode == ThemeMode.dark,
                onTap: () {
                  if (!currentPalette.isDark) {
                    ref.read(appPaletteProvider.notifier).state =
                        AppThemePalette.dark;
                    unawaited(
                      ref.read(sharedPreferencesProvider).setString(
                            PrefKeys.themePalette,
                            'dark',
                          ),
                    );
                  }
                  ref.read(themeModeProvider.notifier).state = ThemeMode.dark;
                  unawaited(
                    ref.read(sharedPreferencesProvider).setString(
                          PrefKeys.themeMode,
                          'dark',
                        ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSegment(
    BuildContext context,
    WidgetRef ref, {
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    return Expanded(
      child: Semantics(
        button: true,
        selected: isSelected,
        label: label,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(ClayTokens.radiusFull),
            onTap: onTap,
            child: AnimatedContainer(
              duration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color:
                    isSelected ? theme.colorScheme.surface : Colors.transparent,
                borderRadius: BorderRadius.circular(ClayTokens.radiusFull),
                border: isSelected
                    ? Border.all(
                        color: theme.colorScheme.primary.withValues(alpha: 0.5),
                        width: 1.5,
                      )
                    : null,
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color:
                              theme.colorScheme.shadow.withValues(alpha: 0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isSelected) ...[
                    Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 4),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PhoneMockupCard extends StatelessWidget {
  const _PhoneMockupCard({
    required this.palette,
    required this.isSelected,
    required this.onTap,
  });

  final AppThemePalette palette;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeColor = theme.colorScheme.primary;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 110,
            height: 156,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: palette.backgroundColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected
                    ? activeColor
                    : theme.colorScheme.outline.withValues(alpha: 0.3),
                width: isSelected ? 3 : 1.5,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: activeColor.withValues(alpha: 0.25),
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ]
                  : null,
            ),
            child: Stack(
              children: [
                Column(
                  children: [
                    // Mock App Bar
                    Container(
                      height: 16,
                      width: 54,
                      decoration: BoxDecoration(
                        color: palette.primaryContainer,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Mock Card Body
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: palette.surfaceColor,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(
                                  alpha: palette.isDark ? 0.3 : 0.08),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Row(
                            children: [
                              Container(
                                width: 14,
                                height: 14,
                                decoration: BoxDecoration(
                                  color: palette.primaryColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Container(
                                width: 14,
                                height: 14,
                                decoration: BoxDecoration(
                                  color: palette.accentColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Container(
                                width: 14,
                                height: 14,
                                decoration: BoxDecoration(
                                  color: palette.accentContainer,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Mock Bottom Nav Bar
                    Container(
                      height: 22,
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        color: palette.isDark
                            ? const Color(0xFF263033)
                            : const Color(0xFFEAE5E0),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: palette.primaryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Container(
                              height: 8,
                              decoration: BoxDecoration(
                                color: palette.isDark
                                    ? Colors.white.withValues(alpha: 0.2)
                                    : Colors.black.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // Selected checkmark badge at top right
                if (isSelected)
                  Positioned(
                    top: 2,
                    right: 2,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: activeColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check_rounded,
                        size: 12,
                        color: theme.colorScheme.onPrimary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            palette.displayName,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
      ),
    );
  }
}
