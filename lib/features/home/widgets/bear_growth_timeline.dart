import 'package:flutter/material.dart';

import '../../../app/theme/design.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/clay_widgets.dart';
import 'streak_bear_mascot.dart';

/// The five headline growth milestones shown on the Home timeline,
/// following the reference chart:
///
/// Day 1 Baby Bear → Day 15 Teen Bear → Day 30 Young Bear →
/// Day 45 Grown Bear → Day 60 Fighting Bear.
///
/// Each milestone uses the gradual 10-stage bear artwork at the stage the
/// user's streak has reached on that day ([BearGrowthStage.forStreak]), so
/// the timeline and the buddies beside the greeting always agree.
enum BearGrowthMilestone {
  baby(day: 1),
  teen(day: 15),
  young(day: 30),
  grown(day: 45),
  fighting(day: 60);

  const BearGrowthMilestone({required this.day});

  /// Streak day at which this milestone unlocks.
  final int day;

  /// The gradual bear stage reached on [day].
  BearGrowthStage get stage => BearGrowthStage.forStreak(day);

  bool isUnlockedAt(int streakDays) => streakDays >= day;

  /// Highest milestone unlocked at [streakDays]; falls back to [baby] on
  /// Day 0 so the starting point is always highlighted.
  static BearGrowthMilestone currentFor(int streakDays) {
    var current = BearGrowthMilestone.baby;
    for (final milestone in BearGrowthMilestone.values) {
      if (milestone.isUnlockedAt(streakDays)) current = milestone;
    }
    return current;
  }

  String name(AppLocalizations l10n) => switch (this) {
        BearGrowthMilestone.baby => l10n.mascotMilestoneBaby,
        BearGrowthMilestone.teen => l10n.mascotMilestoneTeen,
        BearGrowthMilestone.young => l10n.mascotMilestoneYoung,
        BearGrowthMilestone.grown => l10n.mascotMilestoneGrown,
        BearGrowthMilestone.fighting => l10n.mascotMilestoneFighting,
      };
}

/// Horizontal "Bear Growth Stages (Day 1 → Day 60)" timeline shown on Home:
/// mini bears grow along a dashed baseline, reached milestones are full
/// colour with a check, upcoming ones are dimmed, and the current stage is
/// ringed in the primary colour.
class BearGrowthTimeline extends StatelessWidget {
  const BearGrowthTimeline({super.key, required this.streakDays});

  final int streakDays;

  static const double _bearAreaHeight = 64;

  double _bearHeightFor(BearGrowthMilestone milestone) {
    // Bears visibly grow along the timeline, mirroring the reference chart.
    final index = BearGrowthMilestone.values.indexOf(milestone);
    return 34.0 + index * 6.0; // 34 → 58
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final current = BearGrowthMilestone.currentFor(streakDays);
    final progress = (streakDays.clamp(0, 60)) / 60.0;

    return GlassPanel(
      key: const ValueKey('bear_growth_timeline'),
      padding: const EdgeInsets.all(Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.mascotGrowthTitle,
            style: AppType.label(b).copyWith(fontSize: 14.5),
          ),
          const SizedBox(height: 2),
          Text(
            l10n.mascotGrowthSubtitle,
            style: AppType.meta(b).copyWith(height: 1.35),
          ),
          const SizedBox(height: Space.sm),
          // Overall progress towards the Day 60 Fighting Bear.
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: SizedBox(
              height: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ColoredBox(
                    color: AppType.ink(b).withValues(alpha: 0.12),
                  ),
                  FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: progress,
                    child: ColoredBox(color: cs.primary),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Space.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final milestone in BearGrowthMilestone.values)
                Expanded(
                  child: _MilestoneBear(
                    milestone: milestone,
                    unlocked: milestone.isUnlockedAt(streakDays),
                    isCurrent: milestone == current,
                    bearHeight: _bearHeightFor(milestone),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 2),
          const _DashedBaseline(),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final milestone in BearGrowthMilestone.values)
                Expanded(
                  child: _MilestoneLabel(
                    milestone: milestone,
                    unlocked: milestone.isUnlockedAt(streakDays),
                    isCurrent: milestone == current,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MilestoneBear extends StatelessWidget {
  const _MilestoneBear({
    required this.milestone,
    required this.unlocked,
    required this.isCurrent,
    required this.bearHeight,
  });

  final BearGrowthMilestone milestone;
  final bool unlocked;
  final bool isCurrent;
  final double bearHeight;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    final bear = Image.asset(
      milestone.stage.bodyAsset,
      height: bearHeight,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
    );

    return Semantics(
      label: '${l10n.mascotDayLabel(milestone.day)} · ${milestone.name(l10n)}',
      child: SizedBox(
        key: ValueKey('bear_milestone_day${milestone.day}'),
        height: BearGrowthTimeline._bearAreaHeight,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            padding: isCurrent ? const EdgeInsets.all(3) : EdgeInsets.zero,
            decoration: isCurrent
                ? BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: cs.primary, width: 1.6),
                  )
                : null,
            child: unlocked
                ? bear
                : Opacity(
                    opacity: 0.35,
                    child: ColorFiltered(
                      colorFilter: const ColorFilter.matrix(<double>[
                        0.2126, 0.7152, 0.0722, 0, 0,
                        0.2126, 0.7152, 0.0722, 0, 0,
                        0.2126, 0.7152, 0.0722, 0, 0,
                        0, 0, 0, 1, 0,
                      ]),
                      child: bear,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _DashedBaseline extends StatelessWidget {
  const _DashedBaseline();

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    return CustomPaint(
      size: const Size(double.infinity, 1),
      painter: _DashedLinePainter(AppType.ink(b).withValues(alpha: 0.25)),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const dash = 5.0;
    const gap = 4.0;
    double x = 0;
    while (x < size.width) {
      canvas.drawLine(Offset(x, 0.5), Offset(x + dash, 0.5), paint);
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(_DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}

class _MilestoneLabel extends StatelessWidget {
  const _MilestoneLabel({
    required this.milestone,
    required this.unlocked,
    required this.isCurrent,
  });

  final BearGrowthMilestone milestone;
  final bool unlocked;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final ink = AppType.ink(b);

    return Column(
      children: [
        Text(
          l10n.mascotDayLabel(milestone.day),
          maxLines: 1,
          style: AppType.label(b).copyWith(
            fontSize: 12.5,
            color: isCurrent
                ? cs.primary
                : unlocked
                    ? ink
                    : ink.withValues(alpha: 0.45),
          ),
        ),
        const SizedBox(height: 1),
        Text(
          milestone.name(l10n),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: AppType.meta(b).copyWith(
            fontSize: 11,
            color: isCurrent
                ? cs.primary
                : unlocked
                    ? ink.withValues(alpha: 0.75)
                    : ink.withValues(alpha: 0.4),
          ),
        ),
        const SizedBox(height: 3),
        Icon(
          unlocked ? Icons.check_circle_rounded : Icons.lock_rounded,
          size: 13,
          color: unlocked
              ? cs.primary
              : ink.withValues(alpha: 0.3),
        ),
      ],
    );
  }
}
