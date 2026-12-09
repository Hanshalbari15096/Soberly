import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:muktipath/app/theme/theme.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/core/prefs.dart';
import 'package:muktipath/features/settings/screens/settings_screen.dart';
import 'package:muktipath/shared/widgets/glass_background.dart';

Future<Widget> _app(SharedPreferences prefs) async {
  return ProviderScope(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: const SettingsScreen(),
    ),
  );
}

void main() {
  testWidgets('adding an emergency contact persists it and keeps building',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(await _app(prefs));
    await tester.pumpAndSettle();

    expect(find.text('No contacts yet. Add someone you trust.'), findsOneWidget);

    await tester.tap(find.byTooltip('Add contact'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'Asha');
    await tester.enterText(find.byType(TextField).at(1), '+919876543210');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    // Regression: disposing the dialog's controllers before its close
    // animation finished used to throw and paint Flutter's red error screen.
    expect(tester.takeException(), isNull);

    expect(find.text('Asha'), findsOneWidget);
    expect(find.text('+919876543210'), findsOneWidget);
    expect(
      prefs.getString(PrefKeys.emergencyContacts),
      contains('Asha'),
    );
  });

  testWidgets('an invalid (blank) contact is not added', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(await _app(prefs));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add contact'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'Asha');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    // Dialog stays open, nothing was stored.
    expect(find.byType(TextField), findsNWidgets(2));
    expect(prefs.getString(PrefKeys.emergencyContacts), isNull);
  });

  testWidgets('a saved language is restored on the next launch',
      (tester) async {
    SharedPreferences.setMockInitialValues({PrefKeys.localeCode: 'en'});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(await _app(prefs));
    await tester.pumpAndSettle();

    // English copy means localeProvider read the stored code, not the hi default.
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
  });

  testWidgets('online Mitr is opt-in and off until a key is added',
      (tester) async {
    SharedPreferences.setMockInitialValues({PrefKeys.localeCode: 'en'});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(await _app(prefs));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Mitr AI'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Mitr AI'), findsOneWidget);
    expect(find.text('Online answers'), findsOneWidget);
    // No credential, so the promise stays honest: nothing leaves the phone.
    expect(find.text('No key added — Mitr stays offline.'), findsOneWidget);
    expect(find.text('Add key'), findsOneWidget);
  });

  testWidgets(
      'pushing SettingsScreen wraps it in an opaque GlassBackground so home text does not bleed through',
      (tester) async {
    SharedPreferences.setMockInitialValues({PrefKeys.localeCode: 'en'});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: MaterialApp(
          theme: buildThemeData(AppThemePalette.teal),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          builder: (context, child) =>
              GlassBackground(child: child ?? const SizedBox.shrink()),
          home: Builder(
            builder: (context) => Scaffold(
              body: Column(
                children: [
                  const Text('Home Screen Greeting'),
                  IconButton(
                    tooltip: 'Settings',
                    icon: const Icon(Icons.settings_rounded),
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const SettingsScreen(),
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
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Settings'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));

    final settingsBackdrop = find.ancestor(
      of: find.byType(SettingsScreen),
      matching: find.descendant(
        of: find.byType(CupertinoPageTransition),
        matching: find.byType(GlassBackground),
      ),
    );
    expect(settingsBackdrop, findsOneWidget);

    final coloredBox = tester.widget<ColoredBox>(
      find
          .descendant(
            of: settingsBackdrop,
            matching: find.byType(ColoredBox),
          )
          .first,
    );
    expect(coloredBox.color.a, 1.0);

    await tester.pumpAndSettle();
    expect(find.text('Home Screen Greeting'), findsNothing);
  });
}
