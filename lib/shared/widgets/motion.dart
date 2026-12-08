import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Gives a tap target a physical reaction to being pressed.
///
/// The motion is deliberately small and fast, the way real clay behaves:
///  * press-in is 90 ms to 0.96 — the surface gives the moment the finger lands;
///  * release springs back over 260 ms with a slight overshoot, so it reads as
///    elastic rather than as a plain tween;
///  * a drag (a scroll starting under the finger) cancels the press instead of
///    leaving the surface squashed;
///  * nothing animates when the platform asks for reduced motion.
///
/// This widget never handles the tap itself — it only listens to raw pointer
/// events, so the child keeps its own [InkWell]/[GestureDetector] and its ink
/// splash. That avoids fighting the gesture arena with the child.
class PressableScale extends StatefulWidget {
  const PressableScale({
    super.key,
    required this.child,
    this.enabled = true,
    this.pressedScale = 0.96,
    this.haptic = true,
    this.pressDuration = const Duration(milliseconds: 75),
    this.releaseDuration = const Duration(milliseconds: 140),
  });

  final Widget child;

  /// A disabled target should look and feel inert: no scale, no haptic.
  final bool enabled;

  /// How far the surface compresses. 0.96 suits full-width buttons and cards;
  /// small icon targets read better around 0.9.
  final double pressedScale;

  final bool haptic;
  final Duration pressDuration;
  final Duration releaseDuration;

  @override
  State<PressableScale> createState() => _PressableScaleState();
}

class _PressableScaleState extends State<PressableScale> {
  bool _pressed = false;
  Offset? _origin;

  /// Past this distance the gesture is a drag, not a press.
  static const double _dragSlop = 10;

  void _down(PointerDownEvent event) {
    if (!widget.enabled) return;
    _origin = event.position;
    if (_pressed) return;
    if (widget.haptic) HapticFeedback.selectionClick();
    setState(() => _pressed = true);
  }

  void _move(PointerMoveEvent event) {
    if (!_pressed || _origin == null) return;
    if ((event.position - _origin!).distance > _dragSlop) _release();
  }

  void _release() {
    _origin = null;
    if (!_pressed) return;
    setState(() => _pressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final canAnimate = widget.enabled && !reduceMotion;

    return Listener(
      onPointerDown: canAnimate ? _down : null,
      onPointerMove: canAnimate ? _move : null,
      onPointerUp: canAnimate ? (_) => _release() : null,
      onPointerCancel: canAnimate ? (_) => _release() : null,
      child: AnimatedScale(
        scale: _pressed ? widget.pressedScale : 1.0,
        duration: _pressed ? widget.pressDuration : widget.releaseDuration,
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

/// A number that counts up to its value instead of snapping to it.
///
/// Used for the recovery stats: the streak, rupees and cigarettes avoided are
/// the emotional payload of the home screen, so they earn a 900 ms count.
class CountUpText extends StatelessWidget {
  const CountUpText({
    super.key,
    required this.value,
    required this.builder,
    this.duration = const Duration(milliseconds: 900),
    this.curve = Curves.easeOutCubic,
  });

  final num value;
  final Widget Function(BuildContext context, num value) builder;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduceMotion) return builder(context, value);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: value.toDouble()),
      duration: duration,
      curve: curve,
      builder: (context, animated, _) {
        final display = value is int ? animated.round() : _roundNicely(animated);
        return builder(context, display);
      },
    );
  }

  static num _roundNicely(double v) {
    // Keep money readable while it counts (no long decimals).
    if (v >= 100) return v.round();
    return (v * 10).round() / 10;
  }
}

/// Fades and lifts its child in once, when it first appears.
///
/// Cheap entrance for list rows and cards: 320 ms, ~14 px, no bounce.
class FadeSlideIn extends StatefulWidget {
  const FadeSlideIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.offset = 0.06,
  });

  final Widget child;
  final Duration delay;

  /// Vertical offset as a fraction of the child's size (0.06 ≈ a small lift).
  final double offset;

  @override
  State<FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<FadeSlideIn> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    if (widget.delay == Duration.zero) {
      _visible = true;
    } else {
      Future<void>.delayed(widget.delay, () {
        if (mounted) setState(() => _visible = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduceMotion) return widget.child;

    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOut,
      child: AnimatedSlide(
        offset: _visible ? Offset.zero : Offset(0, widget.offset),
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}
