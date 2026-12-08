import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/design.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/glass.dart';
import '../recommendation.dart';

/// One personalised suggestion for today, chosen by
/// [dailyRecommendationProvider] from the local risk signal, the most frequent
/// recent trigger and the persona.
///
/// It is a nudge, not a diagnosis: the copy names one small action and the
/// button goes straight to it.
class RecommendationCard extends ConsumerWidget {
  const RecommendationCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final rec = ref.watch(dailyRecommendationProvider);

    final (
      String title,
      String body,
      String action,
      String route,
      IconData icon,
      AccentTone tone
    ) = switch (rec.kind) {
      RecommendationKind.riskHigh => (
          l10n.recRiskHighTitle,
          l10n.recRiskHighBody,
          l10n.recBreathe,
          '/coping/breathing',
          Icons.air_rounded,
          AccentTone.coral,
        ),
      RecommendationKind.riskElevated => (
          l10n.recRiskElevatedTitle,
          l10n.recRiskElevatedBody,
          l10n.recOpenPlan,
          '/action-plan',
          Icons.checklist_rounded,
          AccentTone.sand,
        ),
      RecommendationKind.trigger => (
          l10n.recTriggerTitle(triggerLabel(l10n, rec.trigger)),
          l10n.recTriggerBody,
          l10n.recOpenPlan,
          '/action-plan',
          Icons.alt_route_rounded,
          AccentTone.sky,
        ),
      RecommendationKind.awareness => (
          l10n.recAwarenessTitle,
          l10n.recAwarenessBody,
          l10n.recRead,
          '/library',
          Icons.menu_book_rounded,
          AccentTone.plum,
        ),
      RecommendationKind.supporter => (
          l10n.recSupporterTitle,
          l10n.recSupporterBody,
          l10n.recRead,
          '/library',
          Icons.volunteer_activism_rounded,
          AccentTone.rose,
        ),
      RecommendationKind.recovery => (
          l10n.recRecoveryTitle,
          l10n.recRecoveryBody(rec.streakDays),
          l10n.recJournal,
          '/journal',
          Icons.edit_note_rounded,
          AccentTone.teal,
        ),
    };

    final t = Tone.fromTheme(context, tone);

    return GlassPanel(
      radius: Radii.panel,
      tier: GlassTier.regular,
      tint: t.fill,
      tintOpacity: 0.42,
      padding:
          const EdgeInsets.fromLTRB(Space.md, Space.md, Space.md, Space.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 20, color: t.ink),
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Text(
                  l10n.homeForYou.toUpperCase(),
                  style: AppType.meta(b).copyWith(
                    fontSize: 10.5,
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w700,
                    color: t.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.sm),
          Text(
            title,
            style: AppType.cardTitle(b).copyWith(fontSize: 19, height: 1.25),
          ),
          const SizedBox(height: 4),
          Text(body, style: AppType.bodyMuted(b).copyWith(height: 1.5)),
          const SizedBox(height: Space.xs),
          Align(
            alignment: Alignment.centerRight,
            child: GlassPillButton(
              label: action,
              icon: Icons.arrow_forward_rounded,
              onTap: () => context.push(route),
            ),
          ),
        ],
      ),
    );
  }
}

/// Maps a stored trigger key to its localized label, falling back to the key
/// itself for triggers typed by hand in an older build.
String triggerLabel(AppLocalizations l10n, String? key) => switch (key) {
      'Stress' => l10n.triggerStress,
      'Boredom' => l10n.triggerBoredom,
      'Sadness' => l10n.triggerSadness,
      'Anger' => l10n.triggerAnger,
      'Social' => l10n.triggerSocial,
      'Alcohol' => l10n.triggerAlcohol,
      'Smoke' => l10n.triggerSmoke,
      'Habit' => l10n.triggerHabit,
      _ => key ?? '',
    };
