import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/i18n/generated/app_localizations.dart';

/// Growth stage of the bear companion driven by the user's clean streak.
enum BearGrowthStage {
  cub(
    bodyAsset: 'assets/images/mascot/bear_cub_body.png',
    armAsset: 'assets/images/mascot/bear_cub_arm.png',
    aspectRatio: 374 / 512,
    pivotX: 0.7351,
    pivotY: 0.4977,
  ),
  young(
    bodyAsset: 'assets/images/mascot/bear_young_body.png',
    armAsset: 'assets/images/mascot/bear_young_arm.png',
    aspectRatio: 385 / 512,
    pivotX: 0.7318,
    pivotY: 0.4585,
  ),
  grown(
    bodyAsset: 'assets/images/mascot/bear_grown_body.png',
    armAsset: 'assets/images/mascot/bear_grown_arm.png',
    aspectRatio: 340 / 512,
    pivotX: 0.691,
    pivotY: 0.4198,
  );

  const BearGrowthStage({
    required this.bodyAsset,
    required this.armAsset,
    required this.aspectRatio,
    required this.pivotX,
    required this.pivotY,
  });

  final String bodyAsset;
  final String armAsset;
  final double aspectRatio;
  final double pivotX;
  final double pivotY;

  /// Resolves the growth stage for [streakDays].
  static BearGrowthStage forStreak(int streakDays) {
    if (streakDays >= 30) return BearGrowthStage.grown;
    if (streakDays >= 7) return BearGrowthStage.young;
    return BearGrowthStage.cub;
  }

  /// Target mascot height in logical pixels so the bear noticeably grows both
  /// within each stage and as it evolves across milestones (scaled 1.5x).
  static double heightForStreak(int streakDays) {
    final days = streakDays < 0 ? 0 : streakDays;
    if (days < 7) {
      return 90.0 + (days / 6.0) * 12.0; // 90 -> 102
    }
    if (days < 30) {
      return 105.0 + ((days - 7) / 22.0) * 15.0; // 105 -> 120
    }
    final bonus = ((days - 30).clamp(0, 60)) / 60.0 * 18.0;
    return 123.0 + bonus; // 123 -> 141
  }
}

/// Companion bear shown beside the Home greeting.
///
/// Evolves from a cub (0-6 days) to a young bear (7-29 days) to a strong grown
/// grizzly (30+ days) while scaling smoothly with streak length, and gently
/// waves its left hand every 4 seconds (or when tapped).
class StreakBearMascot extends StatefulWidget {
  const StreakBearMascot({
    super.key,
    required this.streakDays,
    this.waveInterval = const Duration(seconds: 4),
  });

  final int streakDays;
  final Duration waveInterval;

  @override
  State<StreakBearMascot> createState() => _StreakBearMascotState();
}

class _StreakBearMascotState extends State<StreakBearMascot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _waveController;
  Timer? _initialWaveTimer;
  Timer? _periodicWaveTimer;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1350),
    );
    _initialWaveTimer = Timer(const Duration(milliseconds: 350), _triggerWave);
    _periodicWaveTimer = Timer.periodic(
      widget.waveInterval,
      (_) => _triggerWave(),
    );
  }

  @override
  void dispose() {
    _initialWaveTimer?.cancel();
    _periodicWaveTimer?.cancel();
    _waveController.dispose();
    super.dispose();
  }

  void _triggerWave() {
    if (!mounted) return;
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return;
    _waveController.forward(from: 0);
  }

  /// Damped two-beat left-hand wave envelope centered smoothly at 0 radians.
  double _waveAngle(double t) {
    if (t <= 0 || t >= 1) return 0;
    final envelope = math.sin(math.pi * t);
    return envelope * math.sin(t * math.pi * 4.0) * 0.19;
  }

  String _stageName(AppLocalizations l10n, BearGrowthStage stage) =>
      switch (stage) {
        BearGrowthStage.cub => l10n.mascotStageCub,
        BearGrowthStage.young => l10n.mascotStageYoung,
        BearGrowthStage.grown => l10n.mascotStageStrong,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final stage = BearGrowthStage.forStreak(widget.streakDays);
    final height = BearGrowthStage.heightForStreak(widget.streakDays);
    final width = height * stage.aspectRatio;
    final alignment = Alignment(
      stage.pivotX * 2 - 1,
      stage.pivotY * 2 - 1,
    );

    return Semantics(
      image: true,
      button: true,
      label: l10n.mascotSemanticLabel(
        _stageName(l10n, stage),
        widget.streakDays,
      ),
      child: Tooltip(
        message: _stageName(l10n, stage),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _triggerWave,
          child: AnimatedContainer(
            key: const ValueKey('streak_bear_mascot'),
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            width: width,
            height: height,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: cs.primary.withValues(alpha: 0.16),
                  blurRadius: 22,
                  spreadRadius: -4,
                ),
              ],
            ),
            child: AnimatedSwitcher(
              duration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 300),
              child: Stack(
                key: ValueKey(stage),
                fit: StackFit.expand,
                children: [
                  RepaintBoundary(
                    child: Image.asset(
                      stage.bodyAsset,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.medium,
                    ),
                  ),
                  RepaintBoundary(
                    child: AnimatedBuilder(
                      animation: _waveController,
                      builder: (context, child) {
                        final angle = reduceMotion
                            ? 0.0
                            : _waveAngle(_waveController.value);
                        return Transform.rotate(
                          key: const ValueKey('streak_bear_arm'),
                          alignment: alignment,
                          angle: angle,
                          child: child,
                        );
                      },
                      child: Image.asset(
                        stage.armAsset,
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.medium,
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
