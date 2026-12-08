import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../app/theme/design.dart';
import '../../core/i18n/generated/app_localizations.dart';
import '../../features/trackers/providers/tracker_providers.dart';
import 'glass.dart';

/// 90-day interactive recovery calendar grid.
///
/// Green marks clean days, coral marks recorded slip days; tapping a recent day
/// (within 7 days) toggles its status in [slipDaysProvider].
class StreakCalendarCard extends ConsumerWidget {
  const StreakCalendarCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final days = ref.watch(streakCalendarProvider);
    final today = DateTime.now();
    final todayKey = DateTime(today.year, today.month, today.day);
    final first = days.isEmpty ? todayKey : days.first.date;
    final pad = (first.weekday - DateTime.monday) % 7;
    final cells = <StreakDay?>[for (var i = 0; i < pad; i++) null, ...days];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }
    final weekCount = cells.length ~/ 7;
    final weeks =
        List.generate(weekCount, (w) => cells.sublist(w * 7, w * 7 + 7));
    final monday = todayKey.subtract(Duration(days: todayKey.weekday - 1));
    final weekdayLabels = [
      for (var i = 0; i < 7; i++)
        DateFormat.E(locale)
            .format(monday.add(Duration(days: i)))
            .characters
            .first,
    ];

    final clean = Tone.fromTheme(context, AccentTone.teal).deep;
    const slip = BrandCoral.deep;

    Color colorFor(DayStatus status) => switch (status) {
          DayStatus.clean => clean,
          DayStatus.slip => slip,
          DayStatus.none => AppType.ink(b).withValues(alpha: 0.10),
        };

    String statusLabelFor(DayStatus status) => switch (status) {
          DayStatus.clean => l10n.streakLegendClean,
          DayStatus.slip => l10n.streakLegendSmoke,
          DayStatus.none => l10n.lockedLabel,
        };

    return GlassPanel(
      padding: const EdgeInsets.all(Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: Space.sm,
            runSpacing: Space.xxs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                l10n.streakTableTitle,
                style: AppType.section(b).copyWith(fontSize: 17),
              ),
              _LegendDot(
                color: clean,
                icon: Icons.check_rounded,
                label: l10n.streakLegendClean,
              ),
              _LegendDot(
                color: slip,
                icon: Icons.close_rounded,
                label: l10n.streakLegendSmoke,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(l10n.streakTableHint,
              style: AppType.meta(b).copyWith(height: 1.35)),
          const SizedBox(height: Space.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final label in weekdayLabels)
                    SizedBox(
                      width: 22,
                      height: 28,
                      child: Center(
                        child: Text(
                          label,
                          style: AppType.meta(b).copyWith(fontSize: 12),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 4),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final week in weeks)
                        Column(
                          children: [
                            for (final day in week)
                              _DayDot(
                                color: day == null
                                    ? Colors.transparent
                                    : colorFor(day.status),
                                status: day?.status,
                                semanticLabel: day == null
                                    ? null
                                    : '${DateFormat.MMMd(locale).format(day.date)}, ${statusLabelFor(day.status)}',
                                isToday: day != null &&
                                    DateTime(day.date.year, day.date.month,
                                            day.date.day) ==
                                        todayKey,
                                borderColor:
                                    AppType.ink(b).withValues(alpha: 0.14),
                                onTap: day == null
                                    ? null
                                    : () =>
                                        _onDayTap(context, ref, day, todayKey),
                              ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _onDayTap(
    BuildContext context,
    WidgetRef ref,
    StreakDay day,
    DateTime todayKey,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final diff = todayKey
        .difference(DateTime(day.date.year, day.date.month, day.date.day))
        .inDays;
    if (diff < 0 || diff > 7) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.streakMarkWindow)),
      );
      return;
    }
    ref.read(slipDaysProvider.notifier).toggle(day.date);
    final nowSlip = ref.read(slipDaysProvider.notifier).isSlip(day.date);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text(nowSlip ? l10n.streakMarkedSmoke : l10n.streakMarkedClean),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(icon, size: 10, color: Colors.white),
        ),
        const SizedBox(width: 5),
        Text(label, style: AppType.meta(b).copyWith(fontSize: 12)),
      ],
    );
  }
}

class _DayDot extends StatelessWidget {
  const _DayDot({
    required this.color,
    required this.isToday,
    required this.borderColor,
    this.status,
    this.semanticLabel,
    this.onTap,
  });

  final Color color;
  final bool isToday;
  final Color borderColor;
  final DayStatus? status;
  final String? semanticLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final IconData? statusIcon = switch (status) {
      DayStatus.clean => Icons.check_rounded,
      DayStatus.slip => Icons.close_rounded,
      _ => null,
    };

    final box = Container(
      width: 24,
      height: 24,
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
        border: isToday
            ? Border.all(
                color: AppType.ink(b).withValues(alpha: 0.75),
                width: 1.6,
              )
            : Border.all(color: borderColor, width: 0.8),
      ),
      child: statusIcon == null
          ? null
          : Icon(statusIcon, size: 13, color: Colors.white),
    );
    if (onTap == null) return box;
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: onTap,
          child: box,
        ),
      ),
    );
  }
}
