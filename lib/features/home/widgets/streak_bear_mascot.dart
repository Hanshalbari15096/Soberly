import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/i18n/generated/app_localizations.dart';

/// Ten gradual growth stages of the bear companion driven by the user's streak.
enum BearGrowthStage {
  stage01(
    bodyAsset: 'assets/images/mascot/bear_stage_01_body.png',
    armAsset: 'assets/images/mascot/bear_stage_01_arm.png',
    aspectRatio: 294 / 384,
    pivotX: 0.7395,
    pivotY: 0.4856,
    tier: BearTier.cub,
  ),
  stage02(
    bodyAsset: 'assets/images/mascot/bear_stage_02_body.png',
    armAsset: 'assets/images/mascot/bear_stage_02_arm.png',
    aspectRatio: 283 / 384,
    pivotX: 0.715,
    pivotY: 0.4828,
    tier: BearTier.cub,
  ),
  stage03(
    bodyAsset: 'assets/images/mascot/bear_stage_03_body.png',
    armAsset: 'assets/images/mascot/bear_stage_03_arm.png',
    aspectRatio: 274 / 384,
    pivotX: 0.7027,
    pivotY: 0.4805,
    tier: BearTier.cub,
  ),
  stage04(
    bodyAsset: 'assets/images/mascot/bear_stage_04_body.png',
    armAsset: 'assets/images/mascot/bear_stage_04_arm.png',
    aspectRatio: 265 / 384,
    pivotX: 0.695,
    pivotY: 0.4674,
    tier: BearTier.young,
  ),
  stage05(
    bodyAsset: 'assets/images/mascot/bear_stage_05_body.png',
    armAsset: 'assets/images/mascot/bear_stage_05_arm.png',
    aspectRatio: 258 / 384,
    pivotX: 0.6984,
    pivotY: 0.454,
    tier: BearTier.young,
  ),
  stage06(
    bodyAsset: 'assets/images/mascot/bear_stage_06_body.png',
    armAsset: 'assets/images/mascot/bear_stage_06_arm.png',
    aspectRatio: 260 / 384,
    pivotX: 0.7,
    pivotY: 0.4516,
    tier: BearTier.young,
  ),
  stage07(
    bodyAsset: 'assets/images/mascot/bear_stage_07_body.png',
    armAsset: 'assets/images/mascot/bear_stage_07_arm.png',
    aspectRatio: 254 / 384,
    pivotX: 0.728,
    pivotY: 0.4757,
    tier: BearTier.young,
  ),
  stage08(
    bodyAsset: 'assets/images/mascot/bear_stage_08_body.png',
    armAsset: 'assets/images/mascot/bear_stage_08_arm.png',
    aspectRatio: 249 / 384,
    pivotX: 0.7924,
    pivotY: 0.4749,
    tier: BearTier.grown,
  ),
  stage09(
    bodyAsset: 'assets/images/mascot/bear_stage_09_body.png',
    armAsset: 'assets/images/mascot/bear_stage_09_arm.png',
    aspectRatio: 253 / 384,
    pivotX: 0.692,
    pivotY: 0.4269,
    tier: BearTier.grown,
  ),
  stage10(
    bodyAsset: 'assets/images/mascot/bear_stage_10_body.png',
    armAsset: 'assets/images/mascot/bear_stage_10_arm.png',
    aspectRatio: 248 / 384,
    pivotX: 0.7008,
    pivotY: 0.4196,
    tier: BearTier.grown,
  );

  const BearGrowthStage({
    required this.bodyAsset,
    required this.armAsset,
    required this.aspectRatio,
    required this.pivotX,
    required this.pivotY,
    required this.tier,
  });

  final String bodyAsset;
  final String armAsset;
  final double aspectRatio;
  final double pivotX;
  final double pivotY;
  final BearTier tier;

  /// Resolves the 1-of-10 gradual stage for [streakDays].
  static BearGrowthStage forStreak(int streakDays) {
    if (streakDays >= 80) return BearGrowthStage.stage10;
    if (streakDays >= 60) return BearGrowthStage.stage09;
    if (streakDays >= 50) return BearGrowthStage.stage08;
    if (streakDays >= 40) return BearGrowthStage.stage07;
    if (streakDays >= 30) return BearGrowthStage.stage06;
    if (streakDays >= 21) return BearGrowthStage.stage05;
    if (streakDays >= 14) return BearGrowthStage.stage04;
    if (streakDays >= 7) return BearGrowthStage.stage03;
    if (streakDays >= 3) return BearGrowthStage.stage02;
    return BearGrowthStage.stage01;
  }

  /// Target mascot height in logical pixels scaling continuously from 90 dp
  /// (Day 0) to 141 dp (Day 90+).
  static double heightForStreak(int streakDays) {
    final days = streakDays < 0 ? 0 : streakDays;
    final progress = (days.clamp(0, 90)) / 90.0;
    // Slight ease-out curve gives noticeable early-week encouragement too.
    final curved = 1.0 - math.pow(1.0 - progress, 1.25);
    return 90.0 + curved * 51.0; // 90.0 -> 141.0
  }
}

/// Broad life-phase grouping used for localized accessibility/tooltip copy.
enum BearTier { cub, young, grown }

/// Companion bear shown beside the Home greeting.
///
/// Transforms smoothly across 10 illustrated stages from tiny cub to strong
/// adult bear while growing steadily with streak length, and gently waves its
/// left hand every 4 seconds (or when tapped).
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
      switch (stage.tier) {
        BearTier.cub => l10n.mascotStageCub,
        BearTier.young => l10n.mascotStageYoung,
        BearTier.grown => l10n.mascotStageStrong,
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
