import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Ambient backdrop for the whole app: a slow aurora of soft colour fields
/// that the frosted panels sample through.
///
/// Glass only reads as glass when something is happening behind it, so this
/// layer is not decoration — it is the material the UI is made of. The blobs
/// are static, painted once inside a [RepaintBoundary]; nothing here animates,
/// so scrolling stays cheap.
class GlassBackground extends StatelessWidget {
  const GlassBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cs = theme.colorScheme;

    return ColoredBox(
      color: isDark ? const Color(0xFF08090B) : cs.surfaceContainerHighest,
      child: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(
            child: _Aurora(isDark: isDark, cs: cs),
          ),
          child,
        ],
      ),
    );
  }
}

class _Aurora extends StatelessWidget {
  const _Aurora({required this.isDark, required this.cs});

  final bool isDark;
  final ColorScheme cs;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final w = size.width;
    final h = size.height;

    final baseTop = isDark
        ? const Color(0xFF0B0C0F)
        : Color.lerp(cs.surfaceContainerHighest, cs.primaryContainer, 0.55)!;
    final baseMid = isDark
        ? Color.lerp(const Color(0xFF101215), cs.primary, 0.08)!
        : cs.surfaceContainerHighest;
    final baseBottom = isDark
        ? const Color(0xFF0A0A0C)
        : Color.lerp(cs.surfaceContainerHighest, cs.secondaryContainer, 0.45)!;

    return Stack(
      fit: StackFit.expand,
      children: [
        // Base wash derived from the active theme palette.
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [baseTop, baseMid, baseBottom],
              stops: const [0.0, 0.55, 1.0],
            ),
          ),
        ),

        // Colour fields driven by the theme's primary & secondary hues.
        _Blob(
          center: Offset(w * 0.12, h * 0.10),
          radius: w * 0.85,
          color: cs.primary,
          alpha: isDark ? 0.28 : 0.34,
        ),
        _Blob(
          center: Offset(w * 0.92, h * 0.36),
          radius: w * 0.75,
          color: cs.secondary,
          alpha: isDark ? 0.26 : 0.32,
        ),
        _Blob(
          center: Offset(w * 0.30, h * 0.72),
          radius: w * 0.90,
          color: isDark ? cs.secondary : cs.primaryContainer,
          alpha: isDark ? 0.18 : 0.55,
        ),
        _Blob(
          center: Offset(w * 0.85, h * 0.92),
          radius: w * 0.70,
          color: isDark ? cs.primary : cs.secondaryContainer,
          alpha: isDark ? 0.20 : 0.48,
        ),

        // A whisper of top light, so the first screen has somewhere to fall
        // from. In dark mode it is the opposite: a soft floor of shadow.
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? [
                      Colors.black.withValues(alpha: 0.35),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.55),
                    ]
                  : [
                      Colors.white.withValues(alpha: 0.30),
                      Colors.transparent,
                      Colors.white.withValues(alpha: 0.10),
                    ],
              stops: const [0.0, 0.45, 1.0],
            ),
          ),
        ),
      ],
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({
    required this.center,
    required this.radius,
    required this.color,
    required this.alpha,
  });

  final Offset center;
  final double radius;
  final Color color;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: center.dx - radius,
      top: center.dy - radius,
      width: radius * 2,
      height: radius * 2,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                color.withValues(alpha: alpha * 0.85),
                color.withValues(alpha: alpha * 0.50),
                color.withValues(alpha: alpha * 0.14),
                color.withValues(alpha: 0.0),
              ],
              stops: const [0.0, 0.30, 0.65, 1.0],
            ),
          ),
        ),
      ),
    );
  }
}

/// Wraps pushed routes in their own opaque [GlassBackground] before applying
/// the page transition, and fades the covered underlying route out early so
/// Home text never lingers during or after navigation.
class GlassPageTransitionsBuilder extends PageTransitionsBuilder {
  const GlassPageTransitionsBuilder({
    PageTransitionsBuilder? inner,
  }) : _inner = inner ?? const CupertinoPageTransitionsBuilder();

  final PageTransitionsBuilder _inner;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final backedChild = (route.isFirst || !route.opaque)
        ? child
        : RepaintBoundary(child: GlassBackground(child: child));

    final transitioned = _inner.buildTransitions(
      route,
      context,
      animation,
      secondaryAnimation,
      backedChild,
    );

    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduceMotion) return transitioned;

    // Fade out the covered route in the first 30% of the push so Home text
    // never persists on screen while the incoming route settles.
    final outgoingFade = Tween<double>(begin: 1.0, end: 0.0).animate(
      secondaryAnimation.drive(
        CurveTween(curve: const Interval(0.0, 0.30, curve: Curves.easeOut)),
      ),
    );

    return FadeTransition(
      opacity: outgoingFade,
      child: transitioned,
    );
  }
}

/// A thin strip of the aurora used behind modal sheets and hero images.
class AuroraStrip extends StatelessWidget {
  const AuroraStrip({
    super.key,
    this.colors,
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
    this.child,
    this.height,
    this.borderRadius,
  });

  final List<Color>? colors;
  final Alignment begin;
  final Alignment end;
  final Widget? child;
  final double? height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cs = theme.colorScheme;
    final palette = colors ??
        (isDark
            ? [
                Color.lerp(const Color(0xFF1E2B36), cs.primary, 0.35)!,
                Color.lerp(const Color(0xFF3A2824), cs.secondary, 0.35)!,
                const Color(0xFF221D29),
              ]
            : [
                Color.lerp(cs.primaryContainer, cs.primary, 0.28)!,
                Color.lerp(cs.secondaryContainer, cs.secondary, 0.25)!,
                cs.primaryContainer,
              ]);

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: palette,
            begin: begin,
            end: end,
            stops: const [0.0, 0.55, 1.0],
          ),
        ),
        child: child,
      ),
    );
  }
}
