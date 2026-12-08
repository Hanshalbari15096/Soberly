import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../app/theme/design.dart';
import 'motion.dart';

/// How much frost a surface gets. Thin for chrome that sits over busy content,
/// regular for cards, thick for sheets and modals.
enum GlassTier { thin, regular, thick }

/// Resolved glass look for the current theme.
///
/// Glass is four properties working together — frost, translucency, a lit rim
/// and layered depth. If any one is missing the surface reads as a plain
/// translucent box, so they live here together instead of at call sites.
class GlassStyle {
  const GlassStyle({
    required this.dark,
    required this.fill,
    required this.highlightTint,
    required this.depthTint,
    required this.edgeTop,
    required this.edgeBottom,
    required this.edgeGlint,
    required this.shadow,
    required this.insetTop,
  });

  final bool dark;
  final Color fill;
  final Color highlightTint;
  final Color depthTint;
  final Color edgeTop;
  final Color edgeBottom;

  /// Soft optical highlight that catches rounded shoulders of the glass.
  final Color edgeGlint;
  final List<BoxShadow> shadow;
  final Color insetTop;

  static GlassStyle of(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    if (dark) {
      return GlassStyle(
        dark: true,
        fill: Color.lerp(Colors.white, cs.primary, 0.18)!,
        highlightTint: Color.lerp(Colors.white, cs.primary, 0.22)!
            .withValues(alpha: 0.16),
        depthTint: Color.lerp(Colors.black, cs.primary, 0.35)!
            .withValues(alpha: 0.18),
        edgeTop: Color.lerp(
          const Color(0xFFEAF3FF),
          cs.primary,
          0.24,
        )!.withValues(alpha: 0.44),
        edgeBottom: Color.lerp(
          Colors.black,
          cs.primary,
          0.28,
        )!.withValues(alpha: 0.22),
        edgeGlint: Color.lerp(
          const Color(0xFFE6F0FF),
          cs.primary,
          0.22,
        )!.withValues(alpha: 0.56),
        insetTop: Color.lerp(
          Colors.white,
          cs.primary,
          0.18,
        )!.withValues(alpha: 0.18),
        shadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.42),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.24),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      );
    }
    return GlassStyle(
      dark: false,
      fill: Color.lerp(Colors.white, cs.primaryContainer, 0.24)!,
      highlightTint: Colors.white.withValues(alpha: 0.52),
      depthTint: cs.primary.withValues(alpha: 0.08),
      edgeTop: Colors.white.withValues(alpha: 0.78),
      edgeBottom: cs.primary.withValues(alpha: 0.14),
      edgeGlint: const Color(0xFFF5F9FF).withValues(alpha: 0.82),
      insetTop: Colors.white.withValues(alpha: 0.42),
      shadow: [
        BoxShadow(
          color: cs.primary.withValues(alpha: 0.10),
          blurRadius: 28,
          offset: const Offset(0, 12),
        ),
        BoxShadow(
          color: const Color(0xFF4B5563).withValues(alpha: 0.06),
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  double blurFor(GlassTier tier) => switch (tier) {
    GlassTier.thin => 8,
    GlassTier.regular => 12,
    GlassTier.thick => 18,
  };

  /// Effective fill opacity for [tier].
  ///
  /// Light glass is a white frost (up to 60% on thick sheets). Dark glass is
  /// mostly the aurora showing through a whisper of white, so the same tier
  /// must stay near-transparent or panels render as flat grey slabs.
  double fillAlpha(GlassTier tier) {
    if (dark) {
      return switch (tier) {
        GlassTier.thin => 0.08,
        GlassTier.regular => 0.11,
        GlassTier.thick => 0.16,
      };
    }
    return switch (tier) {
      GlassTier.thin => 0.28,
      GlassTier.regular => 0.40,
      GlassTier.thick => 0.58,
    };
  }
}

/// Frosted panel — the single surface primitive for the app.
///
/// Renders a translucent multi-stop surface gradient, optical frosted blur
/// (enabled by default unless reduced-transparency is active), and a beveled
/// edge catchlight that reads as cut liquid glass rather than a flat outline.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.radius,
    this.tier = GlassTier.regular,
    this.blur = false,
    this.tint,
    this.tintOpacity = 0.35,
    this.onTap,
    this.border = true,
    this.glow,
    this.clip = true,
    this.animatePress = true,
    this.semanticLabel,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? radius;
  final GlassTier tier;
  final bool blur;

  /// Optional colour wash — used for the pastel story/timeline cards.
  final Color? tint;
  final double tintOpacity;
  final VoidCallback? onTap;
  final bool border;

  /// Soft outer light. Dark mode uses it to lift a panel off near-black.
  final Color? glow;
  final bool clip;
  final bool animatePress;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final style = GlassStyle.of(context);
    final r = radius ?? Radii.card;
    final br = BorderRadius.circular(r);
    final reduceTransparency = MediaQuery.maybeHighContrastOf(context) ?? false;

    var fill = style.fill.withValues(alpha: style.fillAlpha(tier));
    if (tint != null) {
      fill = Color.alphaBlend(
        tint!.withValues(alpha: tintOpacity),
        style.dark ? fill : Colors.white.withValues(alpha: 0.30),
      );
    }
    if (reduceTransparency) {
      fill = Color.alphaBlend(
        tint?.withValues(alpha: 0.55) ?? Colors.white,
        style.dark ? const Color(0xFF15181B) : const Color(0xFFF4F1EA),
      ).withValues(alpha: 0.97);
    }

    final shadows = <BoxShadow>[
      ...style.shadow,
      if (glow != null)
        BoxShadow(
          color: glow!.withValues(alpha: style.dark ? 0.22 : 0.30),
          blurRadius: 40,
          spreadRadius: 2,
        ),
    ];

    final surfaceDecoration = reduceTransparency
        ? BoxDecoration(
            color: fill,
            borderRadius: br,
            boxShadow: shadows,
          )
        : BoxDecoration(
            borderRadius: br,
            boxShadow: shadows,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.alphaBlend(
                  style.highlightTint.withValues(
                    alpha: style.dark ? 0.09 : 0.34,
                  ),
                  fill,
                ),
                fill,
                Color.alphaBlend(
                  style.depthTint.withValues(
                    alpha: style.dark ? 0.14 : 0.08,
                  ),
                  fill,
                ),
              ],
              stops: const [0.0, 0.48, 1.0],
            ),
          );

    Widget core = DecoratedBox(
      decoration: surfaceDecoration,
      child: Padding(
        padding: padding ?? const EdgeInsets.all(Space.lg),
        child: child,
      ),
    );

    if (blur && !reduceTransparency) {
      core = ClipRRect(
        borderRadius: br,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(
            sigmaX: style.blurFor(tier),
            sigmaY: style.blurFor(tier),
          ),
          child: core,
        ),
      );
    } else if (clip) {
      core = ClipRRect(borderRadius: br, child: core);
    }

    if (border) {
      core = CustomPaint(
        foregroundPainter: _GlassEdgePainter(
          radius: r,
          top: reduceTransparency
              ? (style.dark ? Colors.white24 : Colors.black12)
              : style.edgeTop,
          bottom: reduceTransparency ? Colors.transparent : style.edgeBottom,
          glint: reduceTransparency ? Colors.transparent : style.edgeGlint,
          inset: reduceTransparency ? Colors.transparent : style.insetTop,
        ),
        child: core,
      );
    }

    if (onTap != null) {
      core = Semantics(
        button: true,
        label: semanticLabel,
        child: PressableScale(
          enabled: animatePress,
          pressedScale: 0.96,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(borderRadius: br, onTap: onTap, child: core),
          ),
        ),
      );
    }

    if (margin == null) return core;
    return Padding(padding: margin!, child: core);
  }
}

/// Draws the beveled rim of the glass: a feathered inner light-refraction halo
/// clipped inside the panel edge, an asymmetric optical outer hairline (lit at
/// top-left, fading cleanly through a quiet shadow side, with a subtle
/// bottom-right bounce reflection), and soft shoulder catchlights on corners.
class _GlassEdgePainter extends CustomPainter {
  const _GlassEdgePainter({
    required this.radius,
    required this.top,
    required this.bottom,
    required this.glint,
    required this.inset,
  });

  final double radius;
  final Color top;
  final Color bottom;

  /// Colour of the shoulder corner glints. Transparent disables them.
  final Color glint;

  /// Colour of the feathered inner edge refraction cushion.
  final Color inset;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final rect = Offset.zero & size;
    final outerRRect = RRect.fromRectAndRadius(rect, Radius.circular(radius));

    // 1. Layered inner glass bevel cushion clipped inside RRect without heavy blur passes.
    if (inset.a > 0) {
      canvas.save();
      canvas.clipRRect(outerRRect);
      final outerBevel = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.5
        ..shader = ui.Gradient.linear(
          rect.topLeft,
          rect.bottomRight,
          [
            inset.withValues(alpha: inset.a * 0.48),
            inset.withValues(alpha: inset.a * 0.08),
            Colors.transparent,
            inset.withValues(alpha: inset.a * 0.18),
          ],
          const [0.0, 0.34, 0.68, 1.0],
        );
      canvas.drawRRect(outerRRect, outerBevel);
      final innerSheen = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..shader = ui.Gradient.linear(
          rect.topLeft,
          rect.bottomRight,
          [
            inset.withValues(alpha: inset.a * 0.68),
            inset.withValues(alpha: inset.a * 0.14),
            Colors.transparent,
            inset.withValues(alpha: inset.a * 0.24),
          ],
          const [0.0, 0.32, 0.66, 1.0],
        );
      canvas.drawRRect(outerRRect, innerSheen);
      canvas.restore();
    }

    // 2. Asymmetric optical rim hairline — soft diagonal specular catchlight
    // dissolving into a quiet shaded side so it never reads as a plain white box.
    final rimPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.95;
    if (glint.a > 0) {
      rimPaint.shader = ui.Gradient.linear(
        rect.topLeft,
        rect.bottomRight,
        [
          top,
          top.withValues(alpha: top.a * 0.36),
          bottom.withValues(alpha: math.max(0.05, bottom.a * 0.45)),
          top.withValues(alpha: top.a * 0.32),
        ],
        const [0.0, 0.30, 0.68, 1.0],
      );
    } else {
      rimPaint.shader = ui.Gradient.linear(
        rect.topLeft,
        rect.bottomRight,
        [top, bottom, top.withValues(alpha: bottom.a * 0.5)],
        const [0.0, 0.62, 1.0],
      );
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect.deflate(0.5), Radius.circular(radius)),
      rimPaint,
    );

    if (glint.a <= 0 || radius <= 2) return;

    // 3. Soft corner catchlights anchored at top-left (brightest) and a gentle
    // opposing reflection at bottom-right.
    final r = math.min(radius, math.min(size.width, size.height) / 2) - 0.6;
    const o = 0.6;
    final w = size.width;
    final h = size.height;
    _cornerGlint(canvas, Offset(o + r, o + r), r, math.pi, glint, rect.topLeft);
    _cornerGlint(
      canvas,
      Offset(w - o - r, o + r),
      r,
      1.5 * math.pi,
      glint.withValues(alpha: glint.a * 0.65),
      rect.topRight,
    );
    _cornerGlint(
      canvas,
      Offset(w - o - r, h - o - r),
      r,
      0,
      glint.withValues(alpha: glint.a * 0.36),
      rect.bottomRight,
    );
  }

  /// A soft specular arc across one rounded corner.
  void _cornerGlint(
    Canvas canvas,
    Offset center,
    double r,
    double start,
    Color color,
    Offset corner,
  ) {
    final arcRect = Rect.fromCircle(center: center, radius: r);
    final dir = center - corner;
    final len = dir.distance;
    if (len == 0) return;
    final end = corner + (dir / len) * (r * 1.15);

    ui.Shader fade(Color c) => ui.Gradient.linear(
      corner,
      end,
      [c, c.withValues(alpha: 0)],
      const [0.28, 0.58],
    );

    final paint = Paint()..style = PaintingStyle.stroke;
    const sweep = math.pi / 2;

    canvas.drawArc(
      arcRect,
      start,
      sweep,
      false,
      paint
        ..strokeWidth = 3.6
        ..shader = fade(color.withValues(alpha: color.a * 0.14)),
    );
    canvas.drawArc(
      arcRect,
      start,
      sweep,
      false,
      paint
        ..strokeWidth = 1.15
        ..shader = fade(color.withValues(alpha: color.a * 0.78)),
    );
  }

  @override
  bool shouldRepaint(covariant _GlassEdgePainter old) =>
      old.radius != radius ||
      old.top != top ||
      old.bottom != bottom ||
      old.glint != glint ||
      old.inset != inset;
}

/// Circular glass button — used for back, share, bell, avatar affordances.
class GlassIconButton extends StatelessWidget {
  const GlassIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 44,
    this.iconSize = 20,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final double iconSize;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final brightness = AppType.brightnessOf(context);
    Widget button = GlassPanel(
      radius: size / 2,
      tier: GlassTier.thin,
      padding: EdgeInsets.zero,
      onTap: onTap,
      semanticLabel: tooltip,
      child: SizedBox(
        width: size,
        height: size,
        child: Icon(icon, size: iconSize, color: AppType.ink(brightness)),
      ),
    );
    if (tooltip == null) return button;
    return Tooltip(message: tooltip!, child: button);
  }
}

/// Pill chip with a pastel fill. Tags on cards, filters, timeline labels.
class GlassChip extends StatelessWidget {
  const GlassChip({
    super.key,
    required this.label,
    this.tone = AccentTone.sand,
    this.icon,
    this.selected = false,
    this.onTap,
  });

  final String label;
  final AccentTone tone;
  final IconData? icon;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, tone);
    final reduceTransparency = MediaQuery.maybeHighContrastOf(context) ?? false;

    final content = Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: selected
            ? t.deep.withValues(alpha: reduceTransparency ? 1.0 : 0.94)
            : t.fill.withValues(alpha: reduceTransparency ? 1.0 : 0.88),
        borderRadius: Radii.chipR,
        border: Border.all(
          color: Colors.white.withValues(
            alpha: b == Brightness.dark ? 0.14 : 0.48,
          ),
          width: 0.75,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: selected ? Colors.white : t.ink),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: AppType.meta(b).copyWith(
              color: selected ? Colors.white : t.ink,
              fontWeight: FontWeight.w600,
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) return content;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: PressableScale(
        pressedScale: 0.96,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: Radii.chipR,
            onTap: onTap,
            child: content,
          ),
        ),
      ),
    );
  }
}

/// Fill treatment for the selected segment.
///
/// The reference uses two: a bright pill riding on a frosted track (Community,
/// Library) and an ink-filled pill (Trackers). Keeping both in one widget stops
/// screens from hand-rolling their own track.
enum GlassSegmentedFill { light, dark }

/// Segmented control that matches the reference: a frosted track with a
/// bright pill riding inside it.
class GlassSegmented<T> extends StatelessWidget {
  const GlassSegmented({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
    this.height = 46,
    this.fill = GlassSegmentedFill.light,
  });

  final Map<T, String> segments;
  final T selected;
  final ValueChanged<T> onChanged;
  final double height;
  final GlassSegmentedFill fill;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final cs = Theme.of(context).colorScheme;
    final style = GlassStyle.of(context);
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final dark = fill == GlassSegmentedFill.dark;

    final darkPrimaryPill = Color.lerp(cs.primary, Colors.black, 0.26)!;
    final selectedFill = dark
        ? (style.dark ? cs.primary.withValues(alpha: 0.28) : darkPrimaryPill)
        : (style.dark
              ? cs.primaryContainer.withValues(alpha: 0.92)
              : Color.lerp(Colors.white, cs.primaryContainer, 0.28)!);
    final selectedInk = dark
        ? (style.dark ? AppType.ink(b) : Colors.white)
        : (style.dark ? cs.onPrimaryContainer : const Color(0xFF1D2126));

    final minHeight = height < 48 ? 48.0 : height;

    return GlassPanel(
      radius: minHeight / 2,
      tier: GlassTier.regular,
      padding: const EdgeInsets.all(4),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: minHeight - 8),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final entry in segments.entries)
                Expanded(
                  child: Semantics(
                    button: true,
                    selected: entry.key == selected,
                    label: entry.value,
                    child: PressableScale(
                      pressedScale: 0.96,
                      child: Material(
                        type: MaterialType.transparency,
                        child: InkWell(
                          borderRadius: Radii.chipR,
                          onTap: () => onChanged(entry.key),
                          child: AnimatedContainer(
                            duration: reduceMotion
                                ? Duration.zero
                                : const Duration(milliseconds: 200),
                            curve: Curves.easeOutCubic,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 8,
                            ),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: entry.key == selected
                                  ? selectedFill
                                  : Colors.transparent,
                              borderRadius: Radii.chipR,
                              border: entry.key == selected
                                  ? Border.all(
                                      color: Colors.white.withValues(
                                        alpha: style.dark ? 0.18 : 0.65,
                                      ),
                                      width: 0.75,
                                    )
                                  : null,
                              boxShadow: entry.key == selected
                                  ? [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: style.dark ? 0.30 : 0.08,
                                        ),
                                        blurRadius: 10,
                                        offset: const Offset(0, 3),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Text(
                              entry.value,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppType.label(b).copyWith(
                                fontSize: 13.5,
                                height: 1.2,
                                fontWeight: entry.key == selected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: entry.key == selected
                                    ? selectedInk
                                    : AppType.inkMuted(b),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Small ghost pill used inside headers ("Share", "All stories").
class GlassPillButton extends StatelessWidget {
  const GlassPillButton({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.dark = false,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    return GlassPanel(
      radius: Radii.chip,
      tier: GlassTier.thin,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      onTap: onTap,
      semanticLabel: label,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: AppType.ink(b)),
            const SizedBox(width: 7),
          ],
          Text(label, style: AppType.label(b).copyWith(fontSize: 13)),
        ],
      ),
    );
  }
}

/// Floating navigation capsule: four destinations plus the SOS pill.
///
/// The navy glass stays dark in both themes on purpose — it is the anchor of
/// the layout and the coral SOS needs a stable, high-contrast neighbour.
class GlassNavBar extends StatelessWidget {
  const GlassNavBar({
    super.key,
    required this.icons,
    required this.index,
    required this.onSelected,
    required this.sosLabel,
    required this.onSos,
    this.semanticLabels = const [],
  });

  final List<IconData> icons;
  final int index;
  final ValueChanged<int> onSelected;
  final String sosLabel;
  final VoidCallback onSos;
  final List<String> semanticLabels;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final reduceTransparency = MediaQuery.maybeHighContrastOf(context) ?? false;
    final capsuleBase = Color.lerp(
      const Color(0xFF1B1F24),
      cs.primary,
      isDark ? 0.22 : 0.42,
    )!;
    final selectedIconColor = Color.lerp(
      const Color(0xFF17191B),
      cs.primary,
      0.45,
    )!;
    final capsuleContent = Row(
      children: [
        for (var i = 0; i < icons.length; i++)
          Expanded(
            child: _NavDestination(
              icon: icons[i],
              selected: i == index,
              selectedIconColor: selectedIconColor,
              label: semanticLabels.length > i ? semanticLabels[i] : null,
              onTap: () => onSelected(i),
            ),
          ),
        const SizedBox(width: 4),
        _SosPill(label: sosLabel, onTap: onSos),
        const SizedBox(width: 4),
      ],
    );

    return PressableScale(
      enabled: false,
      child: CustomPaint(
        foregroundPainter: _GlassEdgePainter(
          radius: Radii.panel,
          top: Color.lerp(
            const Color(0xFFEAF3FF),
            cs.primary,
            0.22,
          )!.withValues(alpha: reduceTransparency ? 0.30 : 0.42),
          bottom: Colors.black.withValues(
            alpha: reduceTransparency ? 0.18 : 0.24,
          ),
          glint: reduceTransparency
              ? Colors.transparent
              : Color.lerp(
                  const Color(0xFFE6F0FF),
                  cs.primary,
                  0.22,
                )!.withValues(alpha: 0.56),
          inset: reduceTransparency
              ? Colors.transparent
              : Colors.white.withValues(alpha: 0.18),
        ),
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Radii.panel),
            color: reduceTransparency
                ? capsuleBase
                : capsuleBase.withValues(alpha: 0.90),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.22),
                blurRadius: 30,
                offset: const Offset(0, 12),
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.10),
                blurRadius: 2,
                offset: const Offset(0, -1),
              ),
              BoxShadow(
                color: const Color(0xFFDCE8F7).withValues(alpha: 0.14),
                blurRadius: 12,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(Radii.panel),
            child: reduceTransparency
                ? capsuleContent
                : BackdropFilter(
                    filter: ui.ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                    child: capsuleContent,
                  ),
          ),
        ),
      ),
    );
  }
}

class _NavDestination extends StatelessWidget {
  const _NavDestination({
    required this.icon,
    required this.selected,
    required this.selectedIconColor,
    required this.onTap,
    this.label,
  });

  final IconData icon;
  final bool selected;
  final Color selectedIconColor;
  final VoidCallback onTap;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final button = Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Center(
            child: AnimatedContainer(
              duration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              width: 48,
              height: 44,
              decoration: BoxDecoration(
                color: selected
                    ? Colors.white.withValues(alpha: 0.95)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Icon(
                icon,
                size: 21,
                color: selected
                    ? selectedIconColor
                    : Colors.white.withValues(alpha: 0.78),
              ),
            ),
          ),
        ),
      ),
    );
    if (label == null) return button;
    return Tooltip(message: label!, child: button);
  }
}

class _SosPill extends StatelessWidget {
  const _SosPill({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      pressedScale: 0.96,
      child: Semantics(
        button: true,
        label: label,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: Radii.chipR,
            onTap: onTap,
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: BrandCoral.gradient,
                borderRadius: Radii.chipR,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.40),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: BrandCoral.base.withValues(alpha: 0.45),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: Colors.white.withValues(alpha: 0.22),
                    blurRadius: 6,
                    offset: const Offset(0, -1),
                  ),
                ],
              ),
              child: Text(
                label,
                style: AppType.label(Brightness.light, weight: FontWeight.w700)
                    .copyWith(
                      color: Colors.white,
                      fontSize: 13.5,
                      letterSpacing: 0.4,
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
