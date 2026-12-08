import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:muktipath/app/theme/theme.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/core/prefs.dart';
import 'package:muktipath/features/onboarding/screens/intake_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('IntakeScreen allows multiple addictions & hobbies plus custom entries',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/intake',
      routes: [
        GoRoute(
          path: '/intake',
          builder: (_, __) => const IntakeScreen(),
        ),
        GoRoute(
          path: '/privacy',
          builder: (_, __) => const Scaffold(body: Text('PRIVACY_SCREEN')),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: MaterialApp.router(
          theme: lightTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Step 1: Select two preset addictions + add one custom addiction.
    await tester.tap(find.text('Smoking / Cigarettes'));
    await tester.tap(find.text('Alcohol / Drinking'));
    await tester.pump();
    expect(find.text('2 selected'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Caffeine');
    await tester.ensureVisible(find.text('Add'));
    await tester.tap(find.text('Add'));
    await tester.pump();
    expect(find.text('3 selected'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Step 2: Select duration.
    await tester.tap(find.text('1 - 3 years'));
    await tester.pump();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Step 3: Select two preset hobbies + add one custom hobby.
    await tester.tap(find.text('Push-ups & Fitness'));
    await tester.tap(find.text('Reading & Learning'));
    await tester.pump();
    expect(find.text('2 selected'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Sketching');
    await tester.ensureVisible(find.text('Add'));
    await tester.tap(find.text('Add'));
    await tester.pump();
    expect(find.text('3 selected'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Step 4: Accept challenge and proceed.
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    await tester.tap(find.text('Accept Challenge & Continue 💪'));
    await tester.pumpAndSettle();

    expect(find.text('PRIVACY_SCREEN'), findsOneWidget);
    expect(
      prefs.getStringList(PrefKeys.addictionTypesList),
      ['Smoking / Cigarettes', 'Alcohol / Drinking', 'Caffeine'],
    );
    expect(
      prefs.getStringList(PrefKeys.preferredHabitsList),
      ['Push-ups & Fitness', 'Reading & Learning', 'Sketching'],
    );
  });
}
