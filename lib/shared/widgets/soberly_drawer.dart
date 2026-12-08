import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/design.dart';
import '../../core/i18n/generated/app_localizations.dart';
import '../../core/prefs.dart';
import '../../features/trackers/providers/tracker_providers.dart';
import 'glass.dart';

/// Slide-out navigation drawer opened from the top-left 3-line menu icon.
class SoberlyDrawer extends ConsumerWidget {
  const SoberlyDrawer({super.key});

  void _navigate(BuildContext context, String route) {
    Navigator.of(context).pop();
    context.push(route);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final progress = ref.watch(recoveryProgressProvider);
    final prefs = ref.watch(sharedPreferencesProvider);
    final goal = prefs.getString(PrefKeys.personalGoal)?.trim() ?? '';

    return Drawer(
      backgroundColor: theme.brightness == Brightness.dark
          ? cs.surface
          : Color.lerp(cs.surface, cs.primaryContainer, 0.14),
      surfaceTintColor: Colors.transparent,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(Space.md, Space.sm, Space.md, Space.lg),
          children: [
            GlassPanel(
              tier: GlassTier.thick,
              padding: const EdgeInsets.all(Space.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.appTitle,
                          overflow: TextOverflow.ellipsis,
                          style: AppType.wordmark(b),
                        ),
                      ),
                      const SizedBox(width: Space.xs),
                      Flexible(
                        child: GlassChip(
                          label: l10n.streakDays(progress.currentStreakDays),
                          tone: AccentTone.teal,
                        ),
                      ),
                    ],
                  ),
                  if (goal.isNotEmpty) ...[
                    const SizedBox(height: Space.xs),
                    Text(
                      goal,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppType.meta(b).copyWith(height: 1.35),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            _DrawerSectionLabel(title: l10n.drawerSectionReflect),
            _DrawerItem(
              icon: Icons.person_rounded,
              tone: AccentTone.teal,
              title: l10n.profileTitle,
              subtitle: l10n.profileGoalTitle,
              onTap: () => _navigate(context, '/profile'),
            ),
            _DrawerItem(
              icon: Icons.book_rounded,
              tone: AccentTone.sky,
              title: l10n.journalTitle,
              subtitle: l10n.journalSubtitle,
              onTap: () => _navigate(context, '/journal'),
            ),
            _DrawerItem(
              icon: Icons.checklist_rounded,
              tone: AccentTone.sage,
              title: l10n.actionPlanTitle,
              onTap: () => _navigate(context, '/action-plan'),
            ),
            _DrawerItem(
              icon: Icons.balance_rounded,
              tone: AccentTone.sand,
              title: l10n.costBenefitTitle,
              onTap: () => _navigate(context, '/cost-benefit'),
            ),
            _DrawerItem(
              icon: Icons.air_rounded,
              tone: AccentTone.plum,
              title: l10n.copingHubTitle,
              onTap: () => _navigate(context, '/coping'),
            ),
            const SizedBox(height: Space.sm),
            _DrawerSectionLabel(title: l10n.drawerSectionSupport),
            _DrawerItem(
              icon: Icons.groups_rounded,
              tone: AccentTone.rose,
              title: l10n.communityTitle,
              onTap: () => _navigate(context, '/community'),
            ),
            _DrawerItem(
              icon: Icons.assignment_rounded,
              tone: AccentTone.plum,
              title: l10n.assessmentShort,
              onTap: () => _navigate(context, '/assessment'),
            ),
            _DrawerItem(
              icon: Icons.shield_rounded,
              tone: AccentTone.sand,
              title: l10n.riskCheck,
              onTap: () => _navigate(context, '/risk'),
            ),
            _DrawerItem(
              icon: Icons.local_hospital_rounded,
              tone: AccentTone.teal,
              title: l10n.centresTitle,
              onTap: () => _navigate(context, '/centres'),
            ),
            _DrawerItem(
              icon: Icons.settings_rounded,
              tone: AccentTone.sky,
              title: l10n.settingsTitle,
              onTap: () => _navigate(context, '/settings'),
            ),
            _DrawerItem(
              icon: Icons.emergency_rounded,
              tone: AccentTone.coral,
              title: l10n.mitrOpenSos,
              onTap: () => _navigate(context, '/sos'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerSectionLabel extends StatelessWidget {
  const _DrawerSectionLabel({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 4, 6, 6),
      child: Text(
        title.toUpperCase(),
        style: AppType.meta(b).copyWith(
          fontSize: 11,
          letterSpacing: 0.9,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.icon,
    required this.tone,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final AccentTone tone;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, tone);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: t.fill,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Icon(icon, size: 19, color: t.ink),
      ),
      title: Text(
        title,
        style: AppType.label(b).copyWith(fontSize: 14.5),
      ),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppType.meta(b).copyWith(fontSize: 11.5),
            ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        size: 18,
        color: AppType.inkMuted(b),
      ),
      onTap: onTap,
    );
  }
}
