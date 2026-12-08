import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/design.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/glass.dart';
import '../providers/insights_providers.dart';

/// Five-line weekly roll-up shared by the Trackers week tab and the Journal
/// tab. Every line is derived from local data; nothing is predicted.
class InsightsCard extends ConsumerWidget {
  const InsightsCard({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final summary = ref.watch(wellnessSummaryProvider).valueOrNull;

    if (summary == null) {
      return GlassPanel(
        tier: GlassTier.regular,
        child: Row(
          children: [
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: Space.sm),
            Text(l10n.insightsTitle, style: AppType.label(b)),
          ],
        ),
      );
    }

    final tone = Tone.fromTheme(
      context,
      summary.isSteady ? AccentTone.teal : AccentTone.sand,
    );

    final lines = <String>[
      if (summary.hasMood)
        l10n.insightsMoodAvg(
          summary.averageMood.toStringAsFixed(1),
          summary.moodEntries,
        )
      else
        l10n.insightsMoodNone,
      if (summary.hasMood && summary.previousAverageMood > 0)
        _compareLine(l10n, summary),
      if (summary.cravings > 0)
        l10n.insightsCravings(summary.cravings)
      else
        l10n.insightsCravingsNone,
      if (summary.copingSessions > 0)
        l10n.insightsCoping(summary.copingSessions),
      l10n.insightsJournalDays(summary.checkInDays),
    ];

    return GlassPanel(
      tier: GlassTier.regular,
      tint: tone.fill,
      tintOpacity: 0.30,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.insights_rounded, size: 18, color: tone.ink),
              const SizedBox(width: 8),
              Text(
                l10n.insightsTitle,
                style: AppType.section(b).copyWith(fontSize: 17),
              ),
            ],
          ),
          const SizedBox(height: Space.sm),
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: tone.ink.withValues(alpha: 0.55),
                      ),
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      line,
                      style: AppType.bodyMuted(b).copyWith(height: 1.45),
                    ),
                  ),
                ],
              ),
            ),
          if (!compact) ...[
            const SizedBox(height: 2),
            Text(
              summary.isSteady ? l10n.insightsSteady : l10n.insightsRough,
              style: AppType.meta(b).copyWith(
                height: 1.45,
                color: tone.ink,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _compareLine(AppLocalizations l10n, WellnessSummary summary) {
    final previous = summary.previousAverageMood.toStringAsFixed(1);
    final delta = summary.averageMood - summary.previousAverageMood;
    if (delta > 0.2) return l10n.insightsCompareUp(previous);
    if (delta < -0.2) return l10n.insightsCompareDown(previous);
    return l10n.insightsCompareSame;
  }
}
