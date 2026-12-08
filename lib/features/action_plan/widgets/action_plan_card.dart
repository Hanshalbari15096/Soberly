import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/design.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/glass.dart';
import '../providers/action_plan_providers.dart';

/// Compact Action Plan summary for Home: today's open goals and the way in.
///
/// Always shown: with an empty plan it becomes the invitation to add the
/// first step, so the feature is discoverable from day one.
class ActionPlanCard extends ConsumerWidget {
  const ActionPlanCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final groups = ref.watch(actionPlanGroupsProvider);

    final tone = Tone.fromTheme(context, AccentTone.teal);
    final open = groups.total - groups.done;
    final next = groups.goals.where((g) => !g.isDone).take(3).toList();

    return Padding(
      padding: const EdgeInsets.only(top: Space.lg, bottom: Space.lg),
      child: GlassPanel(
        radius: Radii.panel,
        tier: GlassTier.regular,
        padding:
            const EdgeInsets.fromLTRB(Space.md, Space.md, Space.md, Space.sm),
        onTap: () => context.push('/action-plan'),
        semanticLabel: l10n.actionPlanTitle,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: tone.fill,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child:
                      Icon(Icons.checklist_rounded, size: 19, color: tone.ink),
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.actionPlanTitle,
                        style: AppType.cardTitle(b).copyWith(fontSize: 17),
                      ),
                      Text(
                        groups.total == 0
                            ? l10n.actionPlanEmptyGoals
                            : open > 0
                                ? l10n.actionPlanTodayCount(open)
                                : l10n.actionPlanProgress(
                                    groups.done, groups.total),
                        style: AppType.meta(b).copyWith(fontSize: 11.5),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: AppType.inkMuted(b)),
              ],
            ),
            if (next.isNotEmpty) ...[
              const SizedBox(height: Space.sm),
              for (final goal in next)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: tone.ink.withValues(alpha: 0.55),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          goal.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppType.bodyMuted(b).copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
