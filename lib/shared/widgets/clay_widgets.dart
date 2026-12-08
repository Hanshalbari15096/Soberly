import 'package:flutter/material.dart';

import '../../app/theme/design.dart';
import '../../core/i18n/generated/app_localizations.dart';
import 'glass.dart';
import 'motion.dart';

export 'daily_quote_card.dart';
export 'glass.dart';
export 'glass_background.dart';
export 'motion.dart';
export 'soberly_drawer.dart';
export 'streak_calendar_card.dart';

/// Frosted card — the app's default surface.
///
/// Thin wrapper over [GlassPanel] so existing screens inherit the glass look
/// without touching their layout. `depth` maps to how much frost the card
/// earns: level2 cards float (and blur), level1 cards sit flat on the aurora.
class ClayCard extends StatelessWidget {
  const ClayCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.onTap,
    this.borderRadius,
    this.color,
    this.depth = ClayDepth.level1,
    this.elevation,
    this.animatePress = true,
    this.semanticLabel,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final BorderRadius? borderRadius;

  /// Optional wash. Pass a pastel tone for story/timeline cards.
  final Color? color;
  final ClayDepth depth;
  final double? elevation;
  final bool animatePress;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: padding ?? const EdgeInsets.all(Space.lg),
      margin: margin,
      radius: borderRadius?.topLeft.x ?? Radii.card,
      tier: switch (depth) {
        ClayDepth.level0 => GlassTier.thin,
        ClayDepth.level1 => GlassTier.regular,
        ClayDepth.level2 => GlassTier.thick,
        ClayDepth.inset => GlassTier.thin,
      },
      tint: color,
      tintOpacity: 0.42,
      onTap: onTap,
      animatePress: animatePress,
      semanticLabel: semanticLabel,
      child: child,
    );
  }
}

/// Primary action button. Pill shaped, frosted, with a single bright rim.
class ClayButton extends StatelessWidget {
  const ClayButton({
    super.key,
    this.child = const SizedBox.shrink(),
    this.onPressed,
    this.variant = ClayButtonVariant.primary,
    this.size = ClayButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
    this.borderRadius,
    this.padding,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final ClayButtonVariant variant;
  final ClayButtonSize size;
  final Widget? icon;
  final bool isLoading;
  final bool isFullWidth;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final enabled = onPressed != null && !isLoading;

    final Color fg;
    Gradient? gradient;
    Color? solid;
    Border? border;

    switch (variant) {
      case ClayButtonVariant.primary:
        fg = theme.colorScheme.onPrimary;
        gradient = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(theme.colorScheme.primary, Colors.white, 0.08)!,
            theme.colorScheme.primary,
            Color.lerp(theme.colorScheme.primary, Colors.black, 0.14)!,
          ],
          stops: const [0.0, 0.55, 1.0],
        );
        border =
            Border.all(color: Colors.white.withValues(alpha: 0.34), width: 1);
      case ClayButtonVariant.secondary:
        fg = Tone.fromTheme(context, AccentTone.sand).ink;
        solid = theme.colorScheme.secondaryContainer.withValues(alpha: 0.85);
        border =
            Border.all(color: Colors.white.withValues(alpha: 0.42), width: 1);
      case ClayButtonVariant.outline:
        fg = AppType.ink(dark ? Brightness.dark : Brightness.light);
        solid = theme.colorScheme.primaryContainer
            .withValues(alpha: dark ? 0.22 : 0.44);
        border = Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.60),
          width: 1.2,
        );
      case ClayButtonVariant.ghost:
        fg = dark
            ? Tone.fromTheme(context, AccentTone.teal).ink
            : Tone.fromTheme(context, AccentTone.teal).deep;
      case ClayButtonVariant.sos:
        fg = Colors.white;
        gradient = BrandCoral.gradient;
        border =
            Border.all(color: Colors.white.withValues(alpha: 0.30), width: 1);
    }

    final radius =
        borderRadius?.topLeft.x ?? (size == ClayButtonSize.small ? 16 : 999.0);
    final vertical = switch (size) {
      ClayButtonSize.small => 10.0,
      ClayButtonSize.medium => 14.0,
      ClayButtonSize.large => 17.0,
    };
    final horizontal = switch (size) {
      ClayButtonSize.small => 16.0,
      ClayButtonSize.medium => 22.0,
      ClayButtonSize.large => 28.0,
    };
    final fontSize = switch (size) {
      ClayButtonSize.small => 13.0,
      ClayButtonSize.medium => 15.0,
      ClayButtonSize.large => 16.0,
    };

    final buttonWidget = SizedBox(
      width: isFullWidth ? double.infinity : null,
      child: Semantics(
        button: true,
        enabled: enabled,
        label: semanticLabel,
        child: PressableScale(
          enabled: enabled,
          pressedScale: 0.96,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: BorderRadius.circular(radius),
              onTap: enabled ? onPressed : null,
              child: Opacity(
                opacity: enabled ? 1 : 0.55,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                  child: Container(
                    padding: padding ??
                        EdgeInsets.symmetric(
                            horizontal: horizontal, vertical: vertical),
                    decoration: BoxDecoration(
                      gradient: gradient,
                      color: gradient == null ? solid : null,
                      borderRadius: BorderRadius.circular(radius),
                      border: border,
                      boxShadow: [
                        if (gradient != null)
                          BoxShadow(
                            color: (variant == ClayButtonVariant.sos
                                    ? BrandCoral.base
                                    : theme.colorScheme.primary)
                                .withValues(alpha: 0.34),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                        if (variant != ClayButtonVariant.ghost)
                          BoxShadow(
                            color:
                                Colors.white.withValues(alpha: dark ? 0.08 : 0.35),
                            blurRadius: 1.5,
                            offset: const Offset(0, 1),
                          ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize:
                          isFullWidth ? MainAxisSize.max : MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (isLoading)
                          SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation(fg),
                            ),
                          )
                        else if (icon != null) ...[
                          IconTheme(
                            data: IconThemeData(color: fg, size: fontSize + 3),
                            child: icon!,
                          ),
                          if (child is! SizedBox) const SizedBox(width: 8),
                        ],
                        if (child is! SizedBox)
                          Flexible(
                            child: DefaultTextStyle(
                              style: AppType.label(
                                dark ? Brightness.dark : Brightness.light,
                              ).copyWith(
                                color: fg,
                                fontSize: fontSize,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.1,
                              ),
                              child: child,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    if (semanticLabel == null) return buttonWidget;
    return Tooltip(message: semanticLabel!, child: buttonWidget);
  }
}

/// Text field with the same frosted treatment as the rest of the chrome.
class ClayTextField extends StatelessWidget {
  const ClayTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.hint,
    this.onChanged,
    this.onSubmitted,
    this.obscureText = false,
    this.keyboardType,
    this.maxLines = 1,
    this.minLines,
    this.textInputAction,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.enabled = true,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label;
  final String? hint;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int maxLines;
  final int? minLines;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool enabled;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      obscureText: obscureText,
      keyboardType: keyboardType,
      maxLines: maxLines,
      minLines: minLines,
      textInputAction: textInputAction,
      validator: validator,
      enabled: enabled,
      autofocus: autofocus,
      style: theme.textTheme.bodyLarge,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }
}

/// Selectable chip. Used for filters and tag rows.
class ClayChip extends StatelessWidget {
  const ClayChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onSelected,
    this.icon,
    this.variant = ClayChipVariant.default_,
    this.tone,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final Widget? icon;
  final ClayChipVariant variant;

  /// Optional pastel colour for the chip body.
  final AccentTone? tone;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final theme = Theme.of(context);
    final t = Tone.fromTheme(context, tone ?? AccentTone.sand);
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final reduceTransparency = MediaQuery.maybeHighContrastOf(context) ?? false;

    final fill = selected
        ? theme.colorScheme.primary.withValues(alpha: reduceTransparency ? 1.0 : 0.92)
        : (variant == ClayChipVariant.accent
            ? t.fill.withValues(alpha: reduceTransparency ? 1.0 : 0.9)
            : t.fill.withValues(alpha: reduceTransparency ? 0.95 : 0.55));
    final selectedFg = theme.colorScheme.onPrimary;

    return Semantics(
      button: onSelected != null,
      selected: selected,
      label: label,
      child: PressableScale(
        enabled: onSelected != null,
        pressedScale: 0.96,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onSelected == null ? null : () => onSelected!(!selected),
            borderRadius: Radii.chipR,
            child: AnimatedContainer(
              duration:
                  reduceMotion ? Duration.zero : const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: fill,
                borderRadius: Radii.chipR,
                border: Border.all(
                  color: selected
                      ? Colors.white.withValues(alpha: 0.35)
                      : Colors.white
                          .withValues(alpha: b == Brightness.dark ? 0.14 : 0.50),
                  width: 0.9,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    IconTheme(
                      data: IconThemeData(
                        size: 14,
                        color: selected ? selectedFg : t.ink,
                      ),
                      child: icon!,
                    ),
                    const SizedBox(width: 6),
                  ],
                  Text(
                    label,
                    style: AppType.meta(b).copyWith(
                      color: selected ? selectedFg : t.ink,
                      fontWeight: FontWeight.w600,
                      fontSize: 12.5,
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

/// Circular glass avatar. Used for the wordmark badge and story authors.
class ClayAvatar extends StatelessWidget {
  const ClayAvatar({
    super.key,
    this.child,
    this.radius = 22,
    this.backgroundColor,
    this.depth = ClayDepth.level1,
  });

  final Widget? child;
  final double radius;
  final Color? backgroundColor;
  final ClayDepth depth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;

    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor?.withValues(alpha: 0.75) ??
            (dark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.white.withValues(alpha: 0.55)),
        border: Border.all(
          color: Colors.white.withValues(alpha: dark ? 0.18 : 0.70),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.30 : 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(child: child),
    );
  }
}

/// Recovery progress ring.
///
/// Two-arc treatment like the reference: a dim track and a lit arc that runs
/// teal → rose, with a soft halo so it reads as light rather than paint.
class ClayProgressRing extends StatelessWidget {
  const ClayProgressRing({
    super.key,
    required this.progress,
    this.size = 92,
    this.strokeWidth = 10,
    this.backgroundColor,
    this.progressColor,
    this.progressEndColor,
    this.child,
    this.showBackground = true,
    this.glow = true,
  });

  final double progress; // 0.0 to 1.0
  final double size;
  final double strokeWidth;
  final Color? backgroundColor;
  final Color? progressColor;
  final Color? progressEndColor;
  final Widget? child;
  final bool showBackground;
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final start = progressColor ?? theme.colorScheme.primary;
    final end = progressEndColor ?? theme.colorScheme.secondary;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (showBackground)
            CustomPaint(
              size: Size(size, size),
              painter: _RingPainter(
                progress: 1.0,
                strokeWidth: strokeWidth,
                color: backgroundColor ??
                    AppType.ink(AppType.brightnessOf(context))
                        .withValues(alpha: 0.10),
              ),
            ),
          CustomPaint(
            size: Size(size, size),
            painter: _RingPainter(
              progress: progress.clamp(0.0, 1.0),
              strokeWidth: strokeWidth,
              color: start,
              endColor: end,
              glow: glow,
            ),
          ),
          if (child != null) child!,
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color color;
  final Color? endColor;
  final bool glow;

  _RingPainter({
    required this.progress,
    required this.strokeWidth,
    required this.color,
    this.endColor,
    this.glow = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final paint = Paint()
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    if (endColor != null) {
      paint.shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [color, endColor!],
      ).createShader(rect);
    } else {
      paint.color = color;
    }

    if (glow && progress > 0) {
      final halo = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth * 1.9
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8)
        ..color = color.withValues(alpha: 0.22);
      canvas.drawArc(rect, -1.5708, 6.2832 * progress, false, halo);
    }

    canvas.drawArc(rect, -1.5708, 6.2832 * progress, false, paint);
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) =>
      old.progress != progress ||
      old.color != color ||
      old.endColor != endColor ||
      old.strokeWidth != strokeWidth;
}

/// Floating action button.
class ClayFAB extends StatelessWidget {
  const ClayFAB({
    super.key,
    required this.onPressed,
    required this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.mini = false,
    this.depth = ClayDepth.level2,
    this.semanticLabel,
  });

  final VoidCallback onPressed;
  final Widget icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool mini;
  final ClayDepth depth;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final double size = mini ? 48 : 56;

    return Semantics(
      button: true,
      label: semanticLabel,
      child: PressableScale(
        pressedScale: 0.96,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onPressed,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: backgroundColor ?? BrandCoral.base,
                shape: BoxShape.circle,
                border: Border.all(
                    color: Colors.white.withValues(alpha: 0.32), width: 1),
                boxShadow: [
                  BoxShadow(
                    color: (backgroundColor ?? BrandCoral.base)
                        .withValues(alpha: 0.40),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Center(
                child: IconTheme(
                  data: IconThemeData(
                    size: mini ? 22 : 26,
                    color: foregroundColor ?? Colors.white,
                  ),
                  child: icon,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Segmented control. Kept for compatibility; renders as [GlassSegmented].
class ClaySegmentedControl<T> extends StatelessWidget {
  const ClaySegmentedControl({
    super.key,
    required this.segments,
    required this.selectedValue,
    required this.onChanged,
    this.height = 46,
  });

  final Map<T, String> segments;
  final T selectedValue;
  final ValueChanged<T> onChanged;
  final double height;

  @override
  Widget build(BuildContext context) {
    return GlassSegmented<T>(
      segments: segments,
      selected: selectedValue,
      onChanged: onChanged,
      height: height,
    );
  }
}

/// Enum variants
enum ClayDepth { level0, level1, level2, inset }

enum ClayButtonVariant { primary, secondary, outline, ghost, sos }

enum ClayButtonSize { small, medium, large }

enum ClayChipVariant { default_, outline, accent }

/// Small pill that tells the user the app is working without a connection.
class OfflineStatusChip extends StatelessWidget {
  const OfflineStatusChip({super.key, this.isOnline = false});

  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(
        context, isOnline ? AccentTone.sage : AccentTone.sand);
    final reduceTransparency = MediaQuery.maybeHighContrastOf(context) ?? false;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: t.fill.withValues(alpha: reduceTransparency ? 1.0 : 0.85),
        borderRadius: Radii.chipR,
        border: Border.all(
          color: Colors.white
              .withValues(alpha: b == Brightness.dark ? 0.16 : 0.55),
          width: 0.8,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isOnline ? Icons.wifi_rounded : Icons.wifi_off_rounded,
            size: 13,
            color: t.ink,
          ),
          const SizedBox(width: 6),
          Text(
            isOnline ? l10n.onlineChip : l10n.offlineChip,
            style: AppType.meta(b).copyWith(
              color: t.ink,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact value+label pill with a toned icon disc ? the hero stat on Home
/// and the Trackers recovery summary. The label may wrap to two lines
/// ("Cigarettes Avoided") instead of truncating: at half-screen width one
/// line is never enough and truncated text has no way back to the full value.
class StatPill extends StatelessWidget {
  const StatPill({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    required this.tone,
  });

  final IconData icon;
  final String value;
  final String label;
  final AccentTone tone;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, tone);
    final reduceTransparency = MediaQuery.maybeHighContrastOf(context) ?? false;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: reduceTransparency
            ? (b == Brightness.dark
                ? const Color(0xFF1F2429)
                : const Color(0xFFF6F2EA))
            : t.fill.withValues(alpha: b == Brightness.dark ? 0.35 : 0.55),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white
              .withValues(alpha: b == Brightness.dark ? 0.14 : 0.65),
          width: 0.8,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: t.fill.withValues(alpha: 0.9),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 15, color: t.ink),
          ),
          const SizedBox(width: Space.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    maxLines: 1,
                    style: AppType.label(b, weight: FontWeight.w700).copyWith(
                      fontSize: 15,
                      color: t.ink,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                Text(
                  label,
                  maxLines: 2,
                  style: AppType.meta(b).copyWith(fontSize: 12, height: 1.25),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
