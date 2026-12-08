import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/design.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/clay_widgets.dart';
import '../providers/coping_providers.dart';

/// Hub for the guided exercises.
///
/// Three one-minute tools that need no network and no audio download: slow
/// breathing, 5-4-3-2-1 grounding and urge surfing. Each session records its
/// completion in the local database so the hub, Mitr and the weekly insight
/// agree on what was done today.
class CopingScreen extends ConsumerWidget {
  const CopingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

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
                  icon: Icons.close_rounded,
                  iconSize: 18,
                  tooltip: l10n.closeLabel,
                  onTap: () =>
                      context.canPop() ? context.pop() : context.go('/home'),
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Text(
                    l10n.copingHubTitle,
                    style: AppType.screenTitle(b),
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.sm),
            Text(
              l10n.copingHubSubtitle,
              style: AppType.bodyMuted(b).copyWith(height: 1.5),
            ),
            const SizedBox(height: Space.lg),
            _ExerciseCard(
              title: l10n.copingBreathingTitle,
              description: l10n.copingBreathingDesc,
              icon: Icons.air_rounded,
              tone: AccentTone.sky,
              count:
                  ref.watch(copingCountTodayProvider(CopingExercise.breathing)),
              onStart: () => context.push('/coping/breathing'),
            ),
            const SizedBox(height: Space.sm),
            _ExerciseCard(
              title: l10n.copingGroundingTitle,
              description: l10n.copingGroundingDesc,
              icon: Icons.pin_drop_rounded,
              tone: AccentTone.sage,
              count:
                  ref.watch(copingCountTodayProvider(CopingExercise.grounding)),
              onStart: () => context.push('/coping/grounding'),
            ),
            const SizedBox(height: Space.sm),
            _ExerciseCard(
              title: l10n.urgeSurfingTitle,
              description: l10n.urgeSurfingIntro,
              icon: Icons.waves_rounded,
              tone: AccentTone.teal,
              count: ref
                  .watch(copingCountTodayProvider(CopingExercise.urgeSurfing)),
              onStart: () => context.push('/coping/urge-surfing'),
            ),
            const SizedBox(height: Space.lg),
            Center(
              child: TextButton(
                onPressed: () => context.push('/mitr'),
                child: Text(
                  l10n.stillStrugglingMitr,
                  style: AppType.label(b).copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  const _ExerciseCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.tone,
    required this.count,
    required this.onStart,
  });

  final String title;
  final String description;
  final IconData icon;
  final AccentTone tone;
  final int count;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final t = Tone.fromTheme(context, tone);

    return GlassPanel(
      radius: Radii.panel,
      tier: GlassTier.regular,
      onTap: onStart,
      semanticLabel: title,
      padding:
          const EdgeInsets.fromLTRB(Space.md, Space.md, Space.md, Space.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: t.fill,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, size: 23, color: t.ink),
          ),
          const SizedBox(width: Space.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppType.cardTitle(b).copyWith(fontSize: 17),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: AppType.meta(b).copyWith(height: 1.45),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      l10n.copingTimesToday(count),
                      style: AppType.meta(b).copyWith(
                        fontSize: 11,
                        color: count > 0 ? t.ink : AppType.inkMuted(b),
                        fontWeight: count > 0 ? FontWeight.w600 : null,
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.play_circle_fill_rounded,
                        size: 26, color: t.deep),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Shared frame for a running session: close button, title, body, footer.
class _SessionScaffold extends StatelessWidget {
  const _SessionScaffold({
    required this.title,
    required this.child,
    required this.footer,
  });

  final String title;
  final Widget child;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.gutter,
            Space.xs,
            Space.gutter,
            Space.lg,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  GlassIconButton(
                    icon: Icons.close_rounded,
                    iconSize: 18,
                    tooltip: l10n.closeLabel,
                    onTap: () => context.canPop()
                        ? context.pop()
                        : context.go('/coping'),
                  ),
                  const SizedBox(width: Space.sm),
                  Expanded(
                    child: Text(
                      title,
                      style: AppType.screenTitle(b).copyWith(fontSize: 22),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              child,
              const Spacer(),
              footer,
            ],
          ),
        ),
      ),
    );
  }
}

// ---- Breathing ----------------------------------------------------------

class BreathingSessionScreen extends ConsumerStatefulWidget {
  const BreathingSessionScreen({super.key});

  @override
  ConsumerState<BreathingSessionScreen> createState() =>
      _BreathingSessionScreenState();
}

class _BreathingSessionScreenState extends ConsumerState<BreathingSessionScreen>
    with SingleTickerProviderStateMixin {
  static const _duration = 60;
  int _secondsLeft = _duration;
  bool _completed = false;
  bool _reduceMotion = false;
  Timer? _timer;

  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  );
  late final Animation<double> _scale =
      Tween<double>(begin: 0.45, end: 1.0).animate(
    CurvedAnimation(parent: _breath, curve: Curves.easeIn),
  );

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce != _reduceMotion) {
      _reduceMotion = reduce;
      if (_reduceMotion) {
        _breath.stop();
        _breath.value = 1.0;
      } else if (!_completed && !_breath.isAnimating) {
        _breath.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _breath.dispose();
    super.dispose();
  }

  void _start() {
    _timer?.cancel();
    setState(() {
      _secondsLeft = _duration;
      _completed = false;
    });
    if (!_reduceMotion) _breath.repeat(reverse: true);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        _secondsLeft--;
        if (_secondsLeft <= 0) {
          _secondsLeft = 0;
          _completed = true;
          _breath.stop();
          t.cancel();
        }
      });
      if (_completed) {
        ref.read(copingControllerProvider).log(
              exercise: CopingExercise.breathing,
              durationSeconds: _duration,
            );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final progress = 1 - _secondsLeft / _duration;

    return _SessionScaffold(
      title: l10n.copingBreathingTitle,
      footer: ClayButton(
        icon: Icon(
          _completed ? Icons.replay_rounded : Icons.check_rounded,
          size: 20,
        ),
        onPressed: _completed
            ? _start
            : () => context.canPop() ? context.pop() : context.go('/coping'),
        variant: ClayButtonVariant.primary,
        size: ClayButtonSize.large,
        isFullWidth: true,
        child: Text(_completed ? l10n.breatheAgain : l10n.doneLabel),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _scale,
            builder: (context, _) {
              final elapsed = _duration - _secondsLeft;
              final inhale = (elapsed % 8) < 4;
              final phase = _completed
                  ? l10n.wellDone
                  : (_reduceMotion
                      ? (inhale ? l10n.breatheIn : l10n.breatheOut)
                      : (_breath.status == AnimationStatus.reverse
                          ? l10n.breatheOut
                          : l10n.breatheIn));
              final diameter = _reduceMotion ? 190.0 : 220 * _scale.value;
              return AnimatedOpacity(
                duration: _reduceMotion
                    ? const Duration(milliseconds: 600)
                    : Duration.zero,
                opacity: _reduceMotion && !_completed && !inhale ? 0.78 : 1.0,
                child: Container(
                  width: diameter,
                  height: diameter,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        theme.colorScheme.primaryContainer,
                        theme.colorScheme.primary,
                      ],
                      radius: 1.0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.primary.withValues(alpha: 0.3),
                        blurRadius: 40,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$_secondsLeft',
                        style: theme.textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.onPrimary,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      Text(
                        phase,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onPrimary
                              .withValues(alpha: 0.92),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: Space.lg),
          GlassPanel(
            tier: GlassTier.thin,
            padding: const EdgeInsets.symmetric(
              horizontal: Space.md,
              vertical: Space.sm,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l10n.urgeSurfing,
                        style: AppType.label(AppType.brightnessOf(context))),
                    Text(
                      '${(progress * 100).round()}%',
                      style: AppType.label(AppType.brightnessOf(context)),
                    ),
                  ],
                ),
                const SizedBox(height: Space.xs),
                ClipRRect(
                  borderRadius: Radii.chipR,
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: theme.colorScheme.primaryContainer,
                    valueColor: AlwaysStoppedAnimation(
                      theme.colorScheme.primary,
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

// ---- Grounding ----------------------------------------------------------

class GroundingSessionScreen extends ConsumerStatefulWidget {
  const GroundingSessionScreen({super.key});

  @override
  ConsumerState<GroundingSessionScreen> createState() =>
      _GroundingSessionScreenState();
}

class _GroundingSessionScreenState
    extends ConsumerState<GroundingSessionScreen> {
  int _step = 0;

  List<String> _steps(AppLocalizations l10n) => [
        l10n.groundingStep1,
        l10n.groundingStep2,
        l10n.groundingStep3,
        l10n.groundingStep4,
        l10n.groundingStep5,
      ];

  void _next() {
    final steps = _steps(AppLocalizations.of(context)!);
    if (_step < steps.length - 1) {
      setState(() => _step++);
      return;
    }
    // Reaching the last step is the completion: log it once, then swap the
    // button for the closing message.
    ref.read(copingControllerProvider).log(
          exercise: CopingExercise.grounding,
          durationSeconds: 60,
        );
    setState(() => _step = steps.length);
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final steps = _steps(l10n);
    final done = _step >= steps.length;
    final tone = Tone.fromTheme(context, AccentTone.sage);

    return _SessionScaffold(
      title: l10n.copingGroundingTitle,
      footer: done
          ? ClayButton(
              icon: const Icon(Icons.check_rounded, size: 20),
              onPressed: () =>
                  context.canPop() ? context.pop() : context.go('/coping'),
              variant: ClayButtonVariant.primary,
              size: ClayButtonSize.large,
              isFullWidth: true,
              child: Text(l10n.doneLabel),
            )
          : ClayButton(
              icon: const Icon(Icons.arrow_forward_rounded, size: 20),
              onPressed: _next,
              variant: ClayButtonVariant.primary,
              size: ClayButtonSize.large,
              isFullWidth: true,
              child: Text(l10n.groundingNext),
            ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: tone.fill.withValues(alpha: 0.85),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  done ? '✓' : '${5 - _step}',
                  style: AppType.stat(b).copyWith(
                    fontSize: 54,
                    color: tone.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (!done)
                  Text(
                    l10n.copingGroundingTitle,
                    style: AppType.meta(b).copyWith(
                      color: tone.ink,
                      fontSize: 11,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          Text(
            done ? l10n.groundingDone : steps[_step],
            textAlign: TextAlign.center,
            style: AppType.section(b).copyWith(fontSize: 22, height: 1.3),
          ),
          if (done) ...[
            const SizedBox(height: Space.sm),
            Text(
              l10n.groundingDoneBody,
              textAlign: TextAlign.center,
              style: AppType.bodyMuted(b).copyWith(height: 1.5),
            ),
          ],
          const SizedBox(height: Space.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < steps.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _step ? 18 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: i <= _step && !done
                        ? tone.deep
                        : done
                            ? tone.deep.withValues(alpha: 0.5)
                            : AppType.ink(b).withValues(alpha: 0.15),
                    borderRadius: Radii.chipR,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---- Urge surfing -------------------------------------------------------

class UrgeSurfingSessionScreen extends ConsumerStatefulWidget {
  const UrgeSurfingSessionScreen({super.key});

  @override
  ConsumerState<UrgeSurfingSessionScreen> createState() =>
      _UrgeSurfingSessionScreenState();
}

class _UrgeSurfingSessionScreenState
    extends ConsumerState<UrgeSurfingSessionScreen>
    with SingleTickerProviderStateMixin {
  static const _duration = 90;
  int _secondsLeft = _duration;
  bool _completed = false;
  late final AnimationController _wave;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _wave = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        _secondsLeft--;
        if (_secondsLeft <= 0) {
          _secondsLeft = 0;
          _completed = true;
          t.cancel();
          ref.read(copingControllerProvider).log(
                exercise: CopingExercise.urgeSurfing,
                durationSeconds: _duration,
              );
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _wave.dispose();
    super.dispose();
  }

  /// Resets the timer in place. Pushing the same route again would not restart
  /// the session, so the button calls this instead.
  void _restart() {
    setState(() {
      _secondsLeft = _duration;
      _completed = false;
    });
    if (!_wave.isAnimating) _wave.repeat();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        _secondsLeft--;
        if (_secondsLeft <= 0) {
          _secondsLeft = 0;
          _completed = true;
          t.cancel();
          ref.read(copingControllerProvider).log(
                exercise: CopingExercise.urgeSurfing,
                durationSeconds: _duration,
              );
        }
      });
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Honour "remove animations": no wave motion, the countdown still runs.
    if (MediaQuery.disableAnimationsOf(context)) {
      _wave.stop();
    } else if (!_wave.isAnimating) {
      _wave.repeat();
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final progress = 1 - _secondsLeft / _duration;
    final phase = _completed
        ? l10n.wellDone
        : progress < 0.34
            ? l10n.urgeSurfingIntro
            : progress < 0.7
                ? l10n.breatheIn
                : l10n.breatheOut;

    return _SessionScaffold(
      title: l10n.urgeSurfingTitle,
      footer: ClayButton(
        icon: Icon(_completed ? Icons.replay_rounded : Icons.check_rounded,
            size: 20),
        onPressed: _completed
            ? _restart
            : () => context.canPop() ? context.pop() : context.go('/coping'),
        variant: ClayButtonVariant.primary,
        size: ClayButtonSize.large,
        isFullWidth: true,
        child: Text(_completed ? l10n.breatheAgain : l10n.doneLabel),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 190,
            width: double.infinity,
            child: AnimatedBuilder(
              animation: _wave,
              builder: (context, _) => CustomPaint(
                painter: _WavePainter(
                  phase: _wave.value,
                  progress: progress,
                  color: theme.colorScheme.primary,
                  glow: theme.colorScheme.primaryContainer,
                  dark: AppType.isDark(context),
                ),
              ),
            ),
          ),
          Text(
            '$_secondsLeft',
            style: AppType.stat(b).copyWith(
              fontSize: 44,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: Space.xs),
          Text(
            phase,
            textAlign: TextAlign.center,
            style: AppType.bodyMuted(b).copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }
}

/// Sine wave whose amplitude follows the session: it swells through the middle
/// of the exercise and settles at the end, mirroring "rise, peak, fall".
class _WavePainter extends CustomPainter {
  const _WavePainter({
    required this.phase,
    required this.progress,
    required this.color,
    required this.glow,
    required this.dark,
  });

  final double phase;
  final double progress;
  final Color color;
  final Color glow;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final baseline = size.height * 0.55;
    final swell = 0.35 + (progress <= 0.7 ? progress : (1 - progress)) * 1.05;
    final amplitude = size.height * 0.16 * swell;
    final path = Path()..moveTo(0, baseline);

    for (var x = 0.0; x <= size.width; x += 3) {
      final t = x / size.width * math.pi * 2;
      final y = baseline - math.sin(t * 1.16 - phase * math.pi * 2) * amplitude;
      path.lineTo(x, y);
    }

    final fill = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            glow.withValues(alpha: dark ? 0.40 : 0.55),
            glow.withValues(alpha: 0),
          ],
        ).createShader(Offset.zero & size),
    );

    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..color = color.withValues(alpha: 0.9),
    );
  }

  @override
  bool shouldRepaint(_WavePainter old) =>
      old.phase != phase ||
      old.progress != progress ||
      old.color != color ||
      old.dark != dark;
}
