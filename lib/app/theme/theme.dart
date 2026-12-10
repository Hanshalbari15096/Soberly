import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';
import '../../shared/widgets/glass_background.dart';

/// App theme palettes anchored by the top 5 verified palettes from
/// https://www.haishokusokan.com/ (Sanzo Wada *A Dictionary of Color Combinations*):
/// - [teal] Calm Teal & Warm Amber (Default)
/// - [haishoku167] #167 Ecru, Pale King's Blue & Vandar Poel's Blue
/// - [haishokuII044] II-044 Sea-foam Yellow, Light Glaucous & Vandar Poels Blue
/// - [haishoku126] #126 Ivory Buff, Yellow Ocher & Deep Lyons Blue
/// - [haishoku243] #243 Raw Sienna, Ivory Buff, Olive & Slate (Dark)
/// - [haishoku249] #249 Hay's Russet, Ecru, Olive Ocher & Medici Blue (Dark)
/// - [dark] Midnight Dark Onyx
enum AppThemePalette {
  teal,
  haishoku167,
  haishokuII044,
  haishoku126,
  haishoku243,
  haishoku249,
  dark,
}

extension AppThemePaletteExtension on AppThemePalette {
  String get displayName => switch (this) {
        AppThemePalette.teal => 'Calm Teal',
        AppThemePalette.haishoku167 => '#167 Ecru & Blue',
        AppThemePalette.haishokuII044 => 'II-044 Sea-foam',
        AppThemePalette.haishoku126 => '#126 Ivory & Lyons',
        AppThemePalette.haishoku243 => '#243 Sienna Slate',
        AppThemePalette.haishoku249 => '#249 Russet Ecru',
        AppThemePalette.dark => 'Dark Onyx',
      };

  String get description => switch (this) {
        AppThemePalette.teal => 'Teal & Warm Amber (Default)',
        AppThemePalette.haishoku167 => "Ecru, Pale King's & Vandar Poel's Blue",
        AppThemePalette.haishokuII044 => 'Sea-foam Yellow, Glaucous & Mineral',
        AppThemePalette.haishoku126 => 'Ivory Buff, Yellow Ocher & Lyons Blue',
        AppThemePalette.haishoku243 => 'Raw Sienna, Ivory Buff, Olive & Slate',
        AppThemePalette.haishoku249 => "Hay's Russet, Ecru & Olive Ocher",
        AppThemePalette.dark => 'Midnight Slate & Neon Teal',
      };

  Color get primaryColor => switch (this) {
        AppThemePalette.teal => const Color(0xFF0E7C7B),
        AppThemePalette.haishoku167 => const Color(0xFF064F6E),
        AppThemePalette.haishokuII044 => const Color(0xFF2C6B8B),
        AppThemePalette.haishoku126 => const Color(0xFF1C4286),
        AppThemePalette.haishoku243 => const Color(0xFFC3792E),
        AppThemePalette.haishoku249 => const Color(0xFFC27566),
        AppThemePalette.dark => const Color(0xFF14A3A1),
      };

  Color get primaryContainer => switch (this) {
        AppThemePalette.teal => const Color(0xFFD1F0EF),
        AppThemePalette.haishoku167 => const Color(0xFFD2F4FF),
        AppThemePalette.haishokuII044 => const Color(0xFFD2F6FF),
        AppThemePalette.haishoku126 => const Color(0xFFDEF0FF),
        AppThemePalette.haishoku243 => const Color(0xFF341F0B),
        AppThemePalette.haishoku249 => const Color(0xFF371B16),
        AppThemePalette.dark => const Color(0xFF0A5E5D),
      };

  Color get accentColor => switch (this) {
        AppThemePalette.teal => const Color(0xFFFF8A3D),
        AppThemePalette.haishoku167 => const Color(0xFF9F8C72),
        AppThemePalette.haishokuII044 => const Color(0xFF756D49),
        AppThemePalette.haishoku126 => const Color(0xFFB48800),
        AppThemePalette.haishoku243 => const Color(0xFFEBD3A2),
        AppThemePalette.haishoku249 => const Color(0xFFD6B43E),
        AppThemePalette.dark => const Color(0xFFFF8A3D),
      };

  Color get accentContainer => switch (this) {
        AppThemePalette.teal => const Color(0xFFFFCC77),
        AppThemePalette.haishoku167 => const Color(0xFFFFEBCF),
        AppThemePalette.haishokuII044 => const Color(0xFFF7EFCD),
        AppThemePalette.haishoku126 => const Color(0xFFFDEDCD),
        AppThemePalette.haishoku243 => const Color(0xFF24260B),
        AppThemePalette.haishoku249 => const Color(0xFF2C2307),
        AppThemePalette.dark => const Color(0xFFE68900),
      };

  Color get backgroundColor => switch (this) {
        AppThemePalette.teal => const Color(0xFFE8EEF2),
        AppThemePalette.haishoku167 => const Color(0xFFFAF6F1),
        AppThemePalette.haishokuII044 => const Color(0xFFF1F8FA),
        AppThemePalette.haishoku126 => const Color(0xFFF9F6F1),
        AppThemePalette.haishoku243 => const Color(0xFF0B1013),
        AppThemePalette.haishoku249 => const Color(0xFF0A1112),
        AppThemePalette.dark => const Color(0xFF0B0C0E),
      };

  Color get surfaceColor => switch (this) {
        AppThemePalette.haishoku167 => const Color(0xFFFFFDFA),
        AppThemePalette.haishokuII044 => const Color(0xFFFBFEFF),
        AppThemePalette.haishoku126 => const Color(0xFFFFFDFA),
        AppThemePalette.haishoku243 => const Color(0xFF121A1C),
        AppThemePalette.haishoku249 => const Color(0xFF121A1C),
        AppThemePalette.dark => const Color(0xFF161A1D),
        AppThemePalette.teal => const Color(0xFFFFFFFF),
      };

  Color get textPrimaryColor => switch (this) {
        AppThemePalette.haishoku167 => const Color(0xFF251E15),
        AppThemePalette.haishokuII044 => const Color(0xFF142225),
        AppThemePalette.haishoku126 => const Color(0xFF241F14),
        AppThemePalette.haishoku243 => const Color(0xFFE9F0F2),
        AppThemePalette.haishoku249 => const Color(0xFFE9F0F2),
        AppThemePalette.dark => const Color(0xFFF5F2EC),
        AppThemePalette.teal => ClayTokens.textPrimary,
      };

  Color get textSecondaryColor => switch (this) {
        AppThemePalette.haishoku167 => const Color(0xFF6A6257),
        AppThemePalette.haishokuII044 => const Color(0xFF57666A),
        AppThemePalette.haishoku126 => const Color(0xFF686357),
        AppThemePalette.haishoku243 => const Color(0xFF899499),
        AppThemePalette.haishoku249 => const Color(0xFF889598),
        AppThemePalette.dark => ClayTokens.textSecondaryDark,
        AppThemePalette.teal => ClayTokens.textSecondary,
      };

  bool get isDark => switch (this) {
        AppThemePalette.haishoku243 ||
        AppThemePalette.haishoku249 ||
        AppThemePalette.dark =>
          true,
        _ => false,
      };
}

/// Glassmorphism design tokens & fallback defaults
class ClayTokens {
  // Primary colors
  static const primary = Color(0xFF0E7C7B);
  static const primaryLight = Color(0xFF14A3A1);
  static const primaryDark = Color(0xFF0A5E5D);
  static const primaryContainer = Color(0xFFD1F0EF);

  // Accent
  static const accent = Color(0xFFFF8A3D);
  static const accentLight = Color(0xFFFFCC77);
  static const accentDark = Color(0xFFE68900);

  // Background
  static const background = Color(0xFFE8EEF2);
  static const surface = Color(0xFFFFFFFF);

  // Text
  static const textPrimary = Color(0xFF1A1F21);
  static const textSecondary = Color(0xFF52585B);
  static const textSecondaryDark = Color(0xFFB3B8BA);
  static const textOnPrimary = Color(0xFFFFFFFF);
  static const textOnSurface = Color(0xFF1A1F21);

  // SOS - distinct high-contrast coral/orange (matches BrandCoral)
  static const sos = Color(0xFFB83B1F);
  static const sosDark = Color(0xFFFF9A80);
  static const sosContainer = Color(0xFFFDEDEB);
  static const sosContainerDark = Color(0xFF4A1A16);

  // Success
  static const success = Color(0xFF256D29);
  static const successContainer = Color(0xFFE8F5E9);

  // Glass shadows
  static const clayLight = Color(0xFFFFFFFF);
  static const clayDark = Color(0xFFBEC5C9);
  static const clayShadowLight = Color(0xFFFFFFFF);
  static const clayShadowDark = Color(0xFF8D9AA8);

  // Radii
  static const radiusSmall = 12.0;
  static const radiusMedium = 20.0;
  static const radiusLarge = 28.0;
  static const radiusFull = 9999.0;

  // Elevation / depth
  static const elevation0 = 0.0;
  static const elevation1 = 4.0;
  static const elevation2 = 8.0;
  static const elevation3 = 16.0;

  static Color withOpacity(Color color, double opacity) =>
      color.withValues(alpha: opacity);
}

/// Palette Provider backed by SharedPreferences
final appPaletteProvider = StateProvider<AppThemePalette>((ref) {
  final prefs = ref.read(sharedPreferencesProvider);
  final name = prefs.getString(PrefKeys.themePalette);
  if (name != null) {
    try {
      return AppThemePalette.values.byName(name);
    } catch (_) {}
  }
  final mode = prefs.getString(PrefKeys.themeMode);
  if (mode == 'dark') return AppThemePalette.dark;
  return AppThemePalette.teal;
});

/// Legacy ThemeMode provider
final themeModeProvider = StateProvider<ThemeMode>((ref) {
  final palette = ref.watch(appPaletteProvider);
  return palette == AppThemePalette.dark ? ThemeMode.dark : ThemeMode.light;
});

/// Locale provider
final localeProvider = StateProvider<Locale>((ref) {
  final prefs = ref.read(sharedPreferencesProvider);
  return switch (prefs.getString(PrefKeys.localeCode)) {
    'en' => const Locale('en', 'US'),
    'gu' => const Locale('gu', 'IN'),
    _ => const Locale('hi', 'IN'),
  };
});

/// Dynamic theme builder for all theme palettes
ThemeData buildThemeData(AppThemePalette palette) {
  final isDark = palette.isDark;
  final primary = palette.primaryColor;
  final primaryContainer = palette.primaryContainer;
  final secondary = palette.accentColor;
  final secondaryContainer = palette.accentContainer;
  final background = palette.backgroundColor;
  final surface = palette.surfaceColor;

  final textPrimary = palette.textPrimaryColor;
  final textSecondary = palette.textSecondaryColor;
  final textOnPrimary =
      ThemeData.estimateBrightnessForColor(primary) == Brightness.dark
          ? Colors.white
          : ClayTokens.textPrimary;
  final textOnSecondary =
      ThemeData.estimateBrightnessForColor(secondary) == Brightness.dark
          ? Colors.white
          : ClayTokens.textPrimary;

  return ThemeData(
    useMaterial3: true,
    brightness: isDark ? Brightness.dark : Brightness.light,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: GlassPageTransitionsBuilder(),
        TargetPlatform.iOS: GlassPageTransitionsBuilder(),
        TargetPlatform.windows: GlassPageTransitionsBuilder(),
        TargetPlatform.macOS: GlassPageTransitionsBuilder(),
        TargetPlatform.linux: GlassPageTransitionsBuilder(),
      },
    ),
    colorScheme: isDark
        ? ColorScheme.dark(
            primary: primary,
            primaryContainer: primaryContainer,
            secondary: secondary,
            secondaryContainer: secondaryContainer,
            surface: surface,
            surfaceContainerHighest: background,
            error: isDark ? ClayTokens.sosDark : ClayTokens.sos,
            errorContainer: ClayTokens.sosContainerDark,
            onPrimary: textOnPrimary,
            onSecondary: textOnSecondary,
            onSurface: textPrimary,
            onSurfaceVariant: textSecondary,
            onError: const Color(0xFF260905),
            onErrorContainer: const Color(0xFFFFD8D0),
            outline: Colors.white.withValues(alpha: 0.18),
            shadow: Colors.black.withValues(alpha: 0.4),
          )
        : ColorScheme.light(
            primary: primary,
            primaryContainer: primaryContainer,
            secondary: secondary,
            secondaryContainer: secondaryContainer,
            surface: surface,
            surfaceContainerHighest: background,
            error: ClayTokens.sos,
            errorContainer: ClayTokens.sosContainer,
            onPrimary: textOnPrimary,
            onSecondary: textOnSecondary,
            onSurface: textPrimary,
            onSurfaceVariant: textSecondary,
            onError: textOnPrimary,
            onErrorContainer: const Color(0xFF7A210D),
            outline: Colors.white.withValues(alpha: 0.6),
            shadow: ClayTokens.clayShadowDark.withValues(alpha: 0.15),
          ),
    scaffoldBackgroundColor: Colors.transparent,
    canvasColor: Colors.transparent,
    fontFamily: _sansFamily,
    fontFamilyFallback: const ['NotoSansDevanagari', 'NotoSansGujarati'],
    textTheme: _textTheme(isDark ? Brightness.dark : Brightness.light),
    cardTheme: CardThemeData(
      color: surface.withValues(alpha: isDark ? 0.45 : 0.65),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
      ),
      shadowColor: isDark
          ? Colors.black.withValues(alpha: 0.3)
          : ClayTokens.clayShadowDark.withValues(alpha: 0.1),
      surfaceTintColor: Colors.transparent,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: textOnPrimary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
        ),
        textStyle: _sans(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: textOnPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
        ),
        textStyle: _sans(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primary,
        side: BorderSide(color: primary, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
        ),
        textStyle: _sans(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ClayTokens.radiusSmall),
        ),
        textStyle: _sans(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: isDark
          ? const Color(0xFF1E2426).withValues(alpha: 0.45)
          : Colors.white.withValues(alpha: 0.65),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
        borderSide: BorderSide(
          color: isDark
              ? Colors.white.withValues(alpha: 0.15)
              : Colors.white.withValues(alpha: 0.5),
          width: 1.2,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
        borderSide: BorderSide(
          color: isDark
              ? Colors.white.withValues(alpha: 0.15)
              : Colors.white.withValues(alpha: 0.5),
          width: 1.2,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
        borderSide: BorderSide(color: primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
        borderSide: const BorderSide(color: ClayTokens.sos, width: 1.5),
      ),
      labelStyle: _sans(
        color: textSecondary,
        fontSize: 16,
      ),
      hintStyle: _sans(
        color: textSecondary.withValues(alpha: 0.78),
        fontSize: 16,
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: primaryContainer,
      selectedColor: primary,
      disabledColor: (isDark ? ClayTokens.clayLight : ClayTokens.clayDark)
          .withValues(alpha: 0.1),
      labelStyle: _sans(
        color: primary,
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      secondaryLabelStyle: _sans(
        color: textOnPrimary,
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ClayTokens.radiusFull),
      ),
      elevation: 0,
      pressElevation: 0,
    ),
    dividerTheme: DividerThemeData(
      color: (isDark ? ClayTokens.clayLight : ClayTokens.clayDark)
          .withValues(alpha: 0.15),
      thickness: 1,
      space: 24,
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: primary,
      inactiveTrackColor: primaryContainer,
      thumbColor: primary,
      overlayColor: primary.withValues(alpha: 0.15),
      valueIndicatorColor: primary,
      valueIndicatorTextStyle: _sans(
        color: textOnPrimary,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      trackHeight: 6,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
      overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: primary,
      linearTrackColor: primaryContainer,
      circularTrackColor: primaryContainer,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: textPrimary,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
      titleTextStyle: _serif(
        color: textPrimary,
        fontSize: 26,
        fontWeight: FontWeight.w700,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: surface,
      selectedItemColor: primary,
      unselectedItemColor: textSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: ClayTokens.elevation2,
      selectedLabelStyle: _sans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: _sans(
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: textOnPrimary,
      elevation: ClayTokens.elevation2,
      focusElevation: ClayTokens.elevation3,
      hoverElevation: ClayTokens.elevation2,
      highlightElevation: ClayTokens.elevation3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ClayTokens.radiusFull),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: isDark ? const Color(0xFFE8EAEA) : textPrimary,
      contentTextStyle:
          _sans(color: isDark ? const Color(0xFF141A1C) : surface),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
      ),
      elevation: ClayTokens.elevation2,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: surface,
      elevation: ClayTokens.elevation3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ClayTokens.radiusLarge),
      ),
      titleTextStyle: _serif(
        color: textPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
      contentTextStyle: _sans(
        color: textSecondary,
        fontSize: 16,
      ),
    ),
  );
}

ThemeData get lightTheme => buildThemeData(AppThemePalette.teal);
ThemeData get darkTheme => buildThemeData(AppThemePalette.dark);

TextTheme _textTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final primaryColor = isDark ? const Color(0xFFF5F2EC) : ClayTokens.textPrimary;
  final secondaryColor =
      isDark ? ClayTokens.textSecondaryDark : ClayTokens.textSecondary;

  return TextTheme(
    displayLarge: _serif(
      color: primaryColor,
      fontSize: 57,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.25,
      height: 1.12,
    ),
    displayMedium: _serif(
      color: primaryColor,
      fontSize: 45,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      height: 1.16,
    ),
    displaySmall: _serif(
      color: primaryColor,
      fontSize: 36,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      height: 1.22,
    ),
    headlineLarge: _serif(
      color: primaryColor,
      fontSize: 32,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      height: 1.25,
    ),
    headlineMedium: _serif(
      color: primaryColor,
      fontSize: 28,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      height: 1.29,
    ),
    headlineSmall: _serif(
      color: primaryColor,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      height: 1.33,
    ),
    titleLarge: _serif(
      color: primaryColor,
      fontSize: 22,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      height: 1.27,
    ),
    titleMedium: _sans(
      color: primaryColor,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.15,
      height: 1.5,
    ),
    titleSmall: _sans(
      color: primaryColor,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
      height: 1.43,
    ),
    bodyLarge: _sans(
      color: primaryColor,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.5,
      height: 1.5,
    ),
    bodyMedium: _sans(
      color: primaryColor,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.25,
      height: 1.43,
    ),
    bodySmall: _sans(
      color: secondaryColor,
      fontSize: 12,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.4,
      height: 1.33,
    ),
    labelLarge: _sans(
      color: primaryColor,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
      height: 1.43,
    ),
    labelMedium: _sans(
      color: primaryColor,
      fontSize: 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
      height: 1.33,
    ),
    labelSmall: _sans(
      color: secondaryColor,
      fontSize: 11,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
      height: 1.45,
    ),
  );
}


/// Bundled families. Declaring them in pubspec (rather than letting
/// `google_fonts` fetch assets at runtime) keeps text layout synchronous ? no
/// first-frame flash, no pending font callback to race with a disposed tree.
const String _sansFamily = 'Inter';
const String _serifFamily = 'PlayfairDisplay';
const List<String> _fontFallback = ['NotoSansDevanagari', 'NotoSansGujarati'];

TextStyle _sans({
  Color? color,
  double? fontSize,
  FontWeight? fontWeight,
  double? letterSpacing,
  double? height,
}) =>
    TextStyle(
      fontFamily: _sansFamily,
      fontFamilyFallback: _fontFallback,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );

TextStyle _serif({
  Color? color,
  double? fontSize,
  FontWeight? fontWeight,
  double? letterSpacing,
  double? height,
}) =>
    TextStyle(
      fontFamily: _serifFamily,
      fontFamilyFallback: _fontFallback,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );
