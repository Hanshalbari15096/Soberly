import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:muktipath/app/router.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/core/prefs.dart';

Future<Widget> _buildApp(SharedPreferences prefs) async {
  return ProviderScope(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    child: Consumer(
      builder: (context, ref, _) {
        final router = ref.watch(routerProvider);
        return MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          routerConfig: router,
        );
      },
    ),
  );
}

void main() {
  testWidgets('first-launch onboarding traverses /intake without looping back to /language',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(await _buildApp(prefs));
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(MaterialApp)),
    );
    final router = container.read(routerProvider);

    expect(router.routeInformationProvider.value.uri.path, '/language');

    for (final route in ['/persona', '/onboarding', '/intake', '/privacy']) {
      router.go(route);
      await tester.pumpAndSettle();
      expect(
        router.routeInformationProvider.value.uri.path,
        route,
        reason: 'Expected $route not to redirect back to /language',
      );
    }
  });
}
