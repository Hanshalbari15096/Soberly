import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Design tokens for the "liquid glass" system used across MuktiPath.
///
/// The visual language is a warm, editorial take on frosted glass: a soft
/// aurora backdrop, translucent panels with a lit top-left rim, generous
/// radii and a high-contrast serif for titles paired with a neutral sans for
/// body copy. Everything here is pure data so screens never invent numbers.
class Radii {
  const Radii._();

  /// Small controls: chips, tags, icon buttons.
  static const double chip = 999;
  static const double control = 18;

  /// Cards and list rows.
  static const double card = 26;

  /// Large floating surfaces: nav bar, sheets, modals.
  static const double panel = 32;

  /// Media blocks inside cards.
  static const double media = 22;

  static BorderRadius get chipR => BorderRadius.circular(chip);
  static BorderRadius get cardR => BorderRadius.circular(card);
  static BorderRadius get panelR => BorderRadius.circular(panel);
}

/// A 4pt spacing scale. Screens use these instead of magic numbers.
class Space {
  const Space._();

  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 44;

  /// Horizontal page gutter used by every scrolling screen.
  static const double gutter = 20;

  /// Clearance for the floating nav bar so content never hides behind it.
  static const double navClearance = 108;
}

/// Type ramp. Serif for voice, sans for information.
///
/// Both families are bundled as assets (see `assets/fonts`), and
/// `GoogleFonts.config.allowRuntimeFetching` is disabled in `main()`, so the
/// app never reaches the network for type — headings render identically
/// offline.
class AppType {
  const AppType._();

  /// "MuktiPath" lockup in the top bar.
  static TextStyle wordmark(Brightness b) => _serif(
        fontSize: 21,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        height: 1.1,
        color: ink(b),
      );

  /// The big screen name — "COMMUNITY", "OFFLINE LIBRARY".
  /// Callers pass the localised string; casing is not forced so Hindi and
  /// sentence-case labels both read correctly.
  static TextStyle screenTitle(Brightness b) => _serif(
        fontSize: 36,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
        height: 1.06,
        color: ink(b),
      );

  /// Two-line greeting on Home.
  static TextStyle greeting(Brightness b) => _serif(
        fontSize: 30,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.1,
        height: 1.16,
        color: ink(b),
      );

  /// Section heading — "Quick Actions", "Recovery Journey Stories".
  static TextStyle section(Brightness b) => _serif(
        fontSize: 21,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        height: 1.2,
        color: ink(b),
      );

  /// Title inside a card — "My First 30 Days", "Mindful Breathing for Urges".
  static TextStyle cardTitle(Brightness b) => _serif(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
        height: 1.16,
        color: ink(b),
      );

  /// Title inside a detail hero.
  static TextStyle heroTitle(Brightness b) => _serif(
        fontSize: 30,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        height: 1.1,
        color: ink(b),
      );

  /// Numerals that carry the emotional payload (streak, money).
  static TextStyle stat(Brightness b) => _serif(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.4,
        height: 1.1,
        color: ink(b),
        fontFeatures: const [ui.FontFeature.tabularFigures()],
      );

  static TextStyle body(Brightness b) => _sans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.05,
        height: 1.5,
        color: ink(b),
      );

  static TextStyle bodyMuted(Brightness b) => _sans(
        fontSize: 14.5,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.05,
        height: 1.45,
        color: inkMuted(b),
      );

  static TextStyle meta(Brightness b) => _sans(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
        height: 1.35,
        color: inkMuted(b),
      );

  static TextStyle label(Brightness b, {FontWeight weight = FontWeight.w600}) =>
      _sans(
        fontSize: 13,
        fontWeight: weight,
        letterSpacing: 0.1,
        height: 1.25,
        color: ink(b),
      );

  // ---- Ink -------------------------------------------------------------

  static Color ink(Brightness b) =>
      b == Brightness.dark ? const Color(0xFFF3EFE8) : const Color(0xFF17191B);

  static Color inkMuted(Brightness b) => b == Brightness.dark
      ? const Color(0xFFF3EFE8).withValues(alpha: 0.72)
      : const Color(0xFF17191B).withValues(alpha: 0.70);

  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Brightness brightnessOf(BuildContext context) =>
      Theme.of(context).brightness;
}

/// Pastel accents used by tags, quick actions and timeline steps.
///
/// These are deliberately low-chroma so they can sit on frosted glass without
/// fighting the backdrop. Each returns a (fill, ink) pair that stays legible
/// in both brightness modes.
enum AccentTone { teal, rose, sand, sky, plum, sage, coral }

class Tone {
  const Tone({required this.fill, required this.ink, required this.deep});

  final Color fill;
  final Color ink;
  final Color deep;

  static Tone of(AccentTone tone, Brightness b) {
    final dark = b == Brightness.dark;
    Color c(int light, int darkColor) =>
        Color(dark ? darkColor : light);

    final (fill, ink, deep) = switch (tone) {
      AccentTone.teal => (
          c(0xFFBEDDDC, 0xFF16403F),
          c(0xFF144243, 0xFFBFE4E2),
          c(0xFF236E6D, 0xFF5FBDB9),
        ),
      AccentTone.rose => (
          c(0xFFF3D2D2, 0xFF4A2226),
          c(0xFF6E2730, 0xFFF6D6D8),
          c(0xFF983F49, 0xFFE39AA2),
        ),
      AccentTone.sand => (
          c(0xFFF1E3CB, 0xFF4A3A1E),
          c(0xFF5D461D, 0xFFF3E3C6),
          c(0xFF7D5F24, 0xFFD8B878),
        ),
      AccentTone.sky => (
          c(0xFFCFE1F1, 0xFF17334A),
          c(0xFF1B4363, 0xFFD3E4F4),
          c(0xFF36628A, 0xFF8FBAD9),
        ),
      AccentTone.plum => (
          c(0xFFE2D3EC, 0xFF36223F),
          c(0xFF452654, 0xFFE7D8F1),
          c(0xFF6B4A80, 0xFFB79AC9),
        ),
      AccentTone.sage => (
          c(0xFFD9E6D2, 0xFF2A3A22),
          c(0xFF354A29, 0xFFDDEBD4),
          c(0xFF4F6B3E, 0xFFA8C193),
        ),
      AccentTone.coral => (
          c(0xFFF6D8CD, 0xFF4C2620),
          c(0xFF7B3322, 0xFFF8DCD2),
          c(0xFFA9432B, 0xFFEBA48D),
        ),
    };

    return Tone(fill: fill, ink: ink, deep: deep);
  }

  /// Harmonizes [tone] with the active [ThemeData.colorScheme] so cards,
  /// action squares, chips, and charts visibly adapt to the user's selected
  /// palette while keeping WCAG AA contrast on every pair.
  static Tone fromTheme(BuildContext context, AccentTone tone) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final b = theme.brightness;
    final dark = b == Brightness.dark;
    final base = Tone.of(tone, b);

    if (tone == AccentTone.teal) {
      final fill = dark
          ? Color.lerp(cs.surface, cs.primary, 0.28)!
          : Color.lerp(cs.primaryContainer, Colors.white, 0.14)!;
      final fillIsDark = fill.computeLuminance() < 0.179;
      final deep = dark
          ? _ensureContrast(cs.primary, cs.surface, min: 4.5, lighten: true)
          : _ensureContrast(cs.primary, Colors.white, min: 4.6, lighten: false);
      final ink = _ensureContrast(
        cs.primary,
        fill,
        min: fillIsDark ? 5.5 : 5.0,
        lighten: fillIsDark,
      );
      return Tone(fill: fill, ink: ink, deep: deep);
    }

    if (tone == AccentTone.sand) {
      final fill = dark
          ? Color.lerp(cs.surface, cs.secondary, 0.26)!
          : Color.lerp(cs.secondaryContainer, Colors.white, 0.14)!;
      final fillIsDark = fill.computeLuminance() < 0.179;
      final deep = dark
          ? _ensureContrast(cs.secondary, cs.surface, min: 4.5, lighten: true)
          : _ensureContrast(cs.secondary, Colors.white, min: 4.6, lighten: false);
      final ink = _ensureContrast(
        cs.secondary,
        fill,
        min: fillIsDark ? 5.5 : 5.0,
        lighten: fillIsDark,
      );
      return Tone(fill: fill, ink: ink, deep: deep);
    }

    // Secondary categorical tones (sky, rose, plum, sage, coral): pull 35%
    // toward the palette's primary/secondary while preserving distinct hues.
    final anchor = (tone == AccentTone.sky || tone == AccentTone.sage)
        ? cs.primary
        : cs.secondary;
    final anchorContainer = (tone == AccentTone.sky || tone == AccentTone.sage)
        ? cs.primaryContainer
        : cs.secondaryContainer;

    final fill = dark
        ? Color.lerp(base.fill, Color.lerp(cs.surface, anchor, 0.30)!, 0.35)!
        : Color.lerp(base.fill, anchorContainer, 0.38)!;
    final fillIsDark = fill.computeLuminance() < 0.179;
    final rawDeep = Color.lerp(base.deep, anchor, 0.32)!;
    final deep = dark
        ? _ensureContrast(rawDeep, cs.surface, min: 4.5, lighten: true)
        : _ensureContrast(rawDeep, Colors.white, min: 4.6, lighten: false);
    final rawInk = Color.lerp(base.ink, anchor, 0.25)!;
    final ink = _ensureContrast(
      rawInk,
      fill,
      min: fillIsDark ? 5.5 : 5.0,
      lighten: fillIsDark,
    );

    return Tone(fill: fill, ink: ink, deep: deep);
  }

  static double _contrast(Color a, Color b) {
    final la = a.computeLuminance();
    final lb = b.computeLuminance();
    return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
  }

  static Color _ensureContrast(
    Color fg,
    Color bg, {
    required double min,
    required bool lighten,
  }) {
    if (_contrast(fg, bg) >= min) return fg;
    var hsl = HSLColor.fromColor(fg);
    for (var i = 0; i < 25; i++) {
      final nextL = lighten
          ? (hsl.lightness + 0.04).clamp(0.0, 0.98)
          : (hsl.lightness - 0.04).clamp(0.04, 1.0);
      hsl = hsl.withLightness(nextL);
      final candidate = hsl.toColor();
      if (_contrast(candidate, bg) >= min) return candidate;
      if ((lighten && nextL >= 0.98) || (!lighten && nextL <= 0.04)) {
        break;
      }
    }
    final fallback = lighten ? const Color(0xFFF3EFE8) : const Color(0xFF17191B);
    return _contrast(fallback, bg) >= _contrast(hsl.toColor(), bg)
        ? fallback
        : hsl.toColor();
  }
}

/// The brand coral used for SOS and primary calls to action. Kept separate
/// from the palette primary so emergency affordances never drift.
class BrandCoral {
  const BrandCoral._();

  static const Color base = Color(0xFFB83B1F);
  static const Color deep = Color(0xFF9E2F18);
  static const Color light = Color(0xFFC64527);
  static const Color onDarkInk = Color(0xFFFF9A80);

  static Color inkFor(Brightness b) =>
      b == Brightness.dark ? onDarkInk : deep;

  static LinearGradient get gradient => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [light, deep],
      );
}


const String _serifFamily = 'PlayfairDisplay';
const String _sansFamily = 'Inter';
const List<String> _fontFallback = ['NotoSansDevanagari', 'NotoSansGujarati'];

TextStyle _serif({
  required double fontSize,
  required FontWeight fontWeight,
  required Color color,
  double? letterSpacing,
  double? height,
  List<ui.FontFeature>? fontFeatures,
}) =>
    TextStyle(
      fontFamily: _serifFamily,
      fontFamilyFallback: _fontFallback,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
      fontFeatures: fontFeatures,
    );

TextStyle _sans({
  required double fontSize,
  required FontWeight fontWeight,
  required Color color,
  double? letterSpacing,
  double? height,
}) =>
    TextStyle(
      fontFamily: _sansFamily,
      fontFamilyFallback: _fontFallback,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
