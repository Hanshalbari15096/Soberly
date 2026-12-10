import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/design.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../core/prefs.dart';
import '../../../shared/widgets/clay_widgets.dart';
import '../../onboarding/intake_labels.dart';
import '../../onboarding/screens/persona_screen.dart';
import '../../pledge/screens/pledge_screen.dart';
import '../../security/lock_providers.dart';
import '../../settings/providers/reminder_providers.dart';
import '../../trackers/providers/tracker_providers.dart';

/// User Profile: personal recovery goal, target days, selected focus habits &
/// hobbies, reminder preferences, PIN lock security status, and local data tools.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  late final TextEditingController _goalController;
  int _targetDays = 30;

  @override
  void initState() {
    super.initState();
    final prefs = ref.read(sharedPreferencesProvider);
    _goalController = TextEditingController(
      text: prefs.getString(PrefKeys.personalGoal) ?? '',
    );
    _targetDays = prefs.getInt(PrefKeys.goalTargetDays) ?? 30;
  }

  @override
  void dispose() {
    _goalController.dispose();
    super.dispose();
  }

  Future<void> _saveGoal() async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(PrefKeys.personalGoal, _goalController.text.trim());
    await prefs.setInt(PrefKeys.goalTargetDays, _targetDays);
    if (!mounted) return;
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.profileGoalSaved)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final prefs = ref.watch(sharedPreferencesProvider);
    final persona = ref.watch(selectedPersonaProvider);
    final progress = ref.watch(recoveryProgressProvider);
    final reminders = ref.watch(remindersProvider);
    final lockEnabled = ref.watch(lockEnabledProvider);
    final pledgeText = ref.watch(pledgeTextProvider);

    final addictions = prefs.getStringList(PrefKeys.addictionTypesList) ??
        (prefs.getString(PrefKeys.addictionType)?.isNotEmpty == true
            ? prefs
                .getString(PrefKeys.addictionType)!
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList()
            : const <String>[]);
    final hobbies = prefs.getStringList(PrefKeys.preferredHabitsList) ??
        (prefs.getString(PrefKeys.preferredHabit)?.isNotEmpty == true
            ? prefs
                .getString(PrefKeys.preferredHabit)!
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList()
            : const <String>[]);

    final personaLabel = switch (persona) {
      Persona.awareness => l10n.personaAwareness,
      Persona.supporter => l10n.personaSupporter,
      _ => l10n.personaRecovery,
    };

    final goalRatio = _targetDays <= 0
        ? 0.0
        : (progress.currentStreakDays / _targetDays).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            Space.gutter,
            Space.xs,
            Space.gutter,
            Space.xxl,
          ),
          children: [
            Row(
              children: [
                GlassIconButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  iconSize: 16,
                  tooltip: l10n.backLabel,
                  onTap: () =>
                      context.canPop() ? context.pop() : context.go('/home'),
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.profileTitle, style: AppType.screenTitle(b)),
                      Text(
                        l10n.profileSubtitle,
                        style: AppType.meta(b).copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.lg),
            GlassPanel(
              tier: GlassTier.thick,
              padding: const EdgeInsets.all(Space.lg),
              child: Row(
                children: [
                  ClayAvatar(
                    radius: 28,
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Icon(
                      Icons.person_rounded,
                      size: 28,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GlassChip(
                          label: personaLabel,
                          tone: AccentTone.teal,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l10n.streakDays(progress.currentStreakDays),
                          style: AppType.section(b).copyWith(fontSize: 18),
                        ),
                        if (pledgeText.trim().isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            '"${pledgeText.trim()}"',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppType.meta(b).copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Space.lg),
            GlassPanel(
              tier: GlassTier.regular,
              padding: const EdgeInsets.all(Space.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.profileGoalTitle,
                    style: AppType.section(b).copyWith(fontSize: 17),
                  ),
                  const SizedBox(height: Space.sm),
                  ClayTextField(
                    controller: _goalController,
                    hint: l10n.profileGoalHint,
                    maxLines: 2,
                    minLines: 1,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _saveGoal(),
                  ),
                  const SizedBox(height: Space.sm),
                  Text(
                    '${l10n.profileTargetDays}: $_targetDays',
                    style: AppType.label(b).copyWith(fontSize: 13),
                  ),
                  const SizedBox(height: Space.xs),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final days in const [7, 14, 30, 60, 90])
                        ClayChip(
                          label: '$days',
                          selected: _targetDays == days,
                          onSelected: (_) => setState(() => _targetDays = days),
                        ),
                    ],
                  ),
                  const SizedBox(height: Space.sm),
                  ClipRRect(
                    borderRadius: Radii.chipR,
                    child: LinearProgressIndicator(
                      value: goalRatio,
                      minHeight: 7,
                      backgroundColor: AppType.ink(b).withValues(alpha: 0.08),
                      valueColor: AlwaysStoppedAnimation(theme.colorScheme.primary),
                    ),
                  ),
                  const SizedBox(height: Space.sm),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ClayButton(
                      icon: const Icon(Icons.check_rounded, size: 17),
                      size: ClayButtonSize.small,
                      onPressed: _saveGoal,
                      child: Text(l10n.actionPlanSave),
                    ),
                  ),
                ],
              ),
            ),
            if (addictions.isNotEmpty || hobbies.isNotEmpty) ...[
              const SizedBox(height: Space.md),
              GlassPanel(
                tier: GlassTier.regular,
                padding: const EdgeInsets.all(Space.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (addictions.isNotEmpty) ...[
                      Text(
                        l10n.profileFocusHabits,
                        style: AppType.label(b).copyWith(fontSize: 14),
                      ),
                      const SizedBox(height: Space.xs),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final item in addictions)
                            GlassChip(
                              label: intakeAddictionDisplay(l10n, item),
                              tone: AccentTone.sand,
                            ),
                        ],
                      ),
                    ],
                    if (addictions.isNotEmpty && hobbies.isNotEmpty)
                      const SizedBox(height: Space.md),
                    if (hobbies.isNotEmpty) ...[
                      Text(
                        l10n.profileHealthyHobbies,
                        style: AppType.label(b).copyWith(fontSize: 14),
                      ),
                      const SizedBox(height: Space.xs),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final item in hobbies)
                            GlassChip(
                              label: intakeHabitDisplay(l10n, item),
                              tone: AccentTone.teal,
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
            const SizedBox(height: Space.md),
            _ProfileActionCard(
              icon: Icons.notifications_active_rounded,
              tone: AccentTone.sky,
              title: l10n.profileNotifications,
              subtitle: reminders.anyEnabled
                  ? '${reminders.moodEnabled ? l10n.settingsReminderMood : ''}'
                      '${reminders.moodEnabled && reminders.journalEnabled ? ' · ' : ''}'
                      '${reminders.journalEnabled ? l10n.settingsReminderJournal : ''}'
                  : l10n.settingsRemindersBody,
              trailingLabel: l10n.profileManageInSettings,
              onTap: () => context.push('/settings'),
            ),
            const SizedBox(height: Space.sm),
            _ProfileActionCard(
              icon: lockEnabled ? Icons.lock_rounded : Icons.verified_user_rounded,
              tone: AccentTone.sage,
              title: l10n.profilePrivacySecurity,
              subtitle:
                  '${lockEnabled ? l10n.profilePinActive : l10n.profilePinOff} · ${l10n.profileOfflineOnly}',
              trailingLabel: l10n.profileManageInSettings,
              onTap: () => context.push('/settings'),
            ),
            const SizedBox(height: Space.sm),
            _ProfileActionCard(
              icon: Icons.manage_accounts_rounded,
              tone: AccentTone.plum,
              title: l10n.profileDataManagement,
              subtitle: l10n.settingsDataBody,
              trailingLabel: l10n.settingsTitle,
              onTap: () => context.push('/settings'),
            ),
            const SizedBox(height: Space.md),
            Row(
              children: [
                Expanded(
                  child: ClayButton(
                    icon: const Icon(Icons.balance_rounded, size: 18),
                    variant: ClayButtonVariant.secondary,
                    onPressed: () => context.push('/cost-benefit'),
                    child: Text(l10n.costBenefitTitle),
                  ),
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: ClayButton(
                    icon: const Icon(Icons.workspace_premium_rounded, size: 18),
                    variant: ClayButtonVariant.secondary,
                    onPressed: () => context.push('/certificate', extra: pledgeText),
                    child: Text(l10n.shareCertificate),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileActionCard extends StatelessWidget {
  const _ProfileActionCard({
    required this.icon,
    required this.tone,
    required this.title,
    required this.subtitle,
    required this.trailingLabel,
    required this.onTap,
  });

  final IconData icon;
  final AccentTone tone;
  final String title;
  final String subtitle;
  final String trailingLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, tone);

    return GlassPanel(
      tier: GlassTier.regular,
      onTap: onTap,
      padding: const EdgeInsets.all(Space.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: t.fill,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: t.ink),
          ),
          const SizedBox(width: Space.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppType.label(b).copyWith(fontSize: 15)),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppType.meta(b).copyWith(height: 1.35),
                ),
                const SizedBox(height: 6),
                Text(
                  trailingLabel,
                  style: AppType.label(b).copyWith(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            size: 20,
            color: AppType.inkMuted(b),
          ),
        ],
      ),
    );
  }
}
