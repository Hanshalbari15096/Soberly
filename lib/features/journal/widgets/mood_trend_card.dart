import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../app/theme/design.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/glass.dart';
import '../providers/journal_providers.dart';
import 'journal_tab.dart';

/// Mood over the last 7 or 30 days, drawn as one column per day.
///
/// A line chart would imply a continuous value; mood is a 1–5 check-in, and a
/// gap on a day with no entry is information too. Missing days stay as a faint
/// baseline tick instead of breaking a line.
class MoodTrendCard extends ConsumerStatefulWidget {
  const MoodTrendCard({super.key});

  @override
  ConsumerState<MoodTrendCard> createState() => _MoodTrendCardState();
}

class _MoodTrendCardState extends ConsumerState<MoodTrendCard> {
  int _days = 7;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final series = ref.watch(moodSeriesProvider(_days));
    final locale = Localizations.localeOf(context).toString();
    final filled = series.where((p) => p.mood != null).toList();
    final average = filled.isEmpty
        ? null
        : filled.fold<double>(0, (sum, p) => sum + p.mood!) / filled.length;

    return GlassPanel(
      tier: GlassTier.regular,
      padding:
          const EdgeInsets.fromLTRB(Space.md, Space.md, Space.md, Space.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.moodTrendTitle,
                      style: AppType.section(b).copyWith(fontSize: 17),
                    ),
                    Text(
                      average == null
                          ? l10n.moodTrendSubtitle
                          : '${l10n.moodTrendSubtitle} · ${average.toStringAsFixed(1)}/5',
                      style: AppType.meta(b).copyWith(fontSize: 11.5),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 148,
                child: GlassSegmented<int>(
                  segments: {7: l10n.chartDays7, 30: l10n.chartDays30},
                  selected: _days,
                  onChanged: (value) => setState(() => _days = value),
                  height: 38,
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.md),
          SizedBox(
            height: 96,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final point in series)
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: _days > 7 ? 0.8 : 3,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Flexible(
                            child: FractionallySizedBox(
                              heightFactor:
                                  point.mood == null ? 0.12 : point.mood! / 5,
                              widthFactor: 1,
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: point.mood == null
                                      ? AppType.ink(b).withValues(alpha: 0.10)
                                      : Tone.fromTheme(
                                          context,
                                          moodTone(point.mood!),
                                        ).deep.withValues(alpha: 0.9),
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(_days > 7 ? 3 : 5),
                                    bottom: const Radius.circular(2),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (_days == 7)
                            Text(
                              DateFormat.E(locale).format(point.date),
                              style: AppType.meta(b).copyWith(fontSize: 9.5),
                            )
                          else if (point.date.day % 10 == 1 ||
                              point == series.first)
                            Text(
                              '${point.date.day}',
                              style: AppType.meta(b).copyWith(fontSize: 8.5),
                            )
                          else
                            const SizedBox(height: 11),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
