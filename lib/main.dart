import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/i18n/generated/app_localizations.dart';
import 'core/prefs.dart';
import 'features/security/widgets/lock_screen.dart';
import 'shared/widgets/glass_background.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Fonts ship inside the APK (declared in pubspec), so there is no runtime
  // fetch to disable and no network dependency on the text path.
  // Loaded before the first frame so the router can decide between onboarding
  // and home without an async gap.
  final prefs = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const SoberlyApp(),
    ),
  );
}

class _SoberlyScrollBehavior extends MaterialScrollBehavior {
  const _SoberlyScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => const {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const BouncingScrollPhysics(
        decelerationRate: ScrollDecelerationRate.fast,
        parent: AlwaysScrollableScrollPhysics(),
      );
}

class SoberlyApp extends ConsumerWidget {
  const SoberlyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final palette = ref.watch(appPaletteProvider);
    final themeMode = ref.watch(themeModeProvider);
    final theme = buildThemeData(palette);

    return MaterialApp.router(
      title: 'Soberly',
      debugShowCheckedModeBanner: false,
      theme: theme,
      darkTheme: palette.isDark ? theme : darkTheme,
      themeMode: themeMode,
      scrollBehavior: const _SoberlyScrollBehavior(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: ref.watch(localeProvider),
      // Slightly lighter touch slop (12 vs Android default 18) keeps swipes
      // and scroll gestures responsive without feeling twitchy.
      builder: (context, child) => LockGate(
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(
            gestureSettings: const DeviceGestureSettings(touchSlop: 10.5),
          ),
          child: GlassBackground(child: child ?? const SizedBox.shrink()),
        ),
      ),
      routerConfig: router,
    );
  }
}
