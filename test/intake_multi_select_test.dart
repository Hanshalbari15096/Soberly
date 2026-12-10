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

  Future<SharedPreferences> pumpIntake(
    WidgetTester tester,
    Locale locale,
  ) async {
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
          locale: locale,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return prefs;
  }

  testWidgets('IntakeScreen renders fully in Hindi when Hindi is selected',
      (tester) async {
    final prefs = await pumpIntake(tester, const Locale('hi'));

    // Step 1: every visible element is Hindi, nothing English leaks.
    expect(find.text('चरण 1 / 4'), findsOneWidget);
    expect(find.text('आप किन आदतों को हराना चाहते हैं?'), findsOneWidget);
    expect(find.text('धूम्रपान / सिगरेट'), findsOneWidget);
    expect(find.text('शराब / मदिरापान'), findsOneWidget);
    expect(find.text('Which habits do you want to conquer?'), findsNothing);
    expect(find.text('Smoking / Cigarettes'), findsNothing);
    expect(find.text('Next'), findsNothing);
    expect(find.text('आगे'), findsOneWidget);

    await tester.tap(find.text('धूम्रपान / सिगरेट'));
    await tester.pump();
    await tester.tap(find.text('आगे'));
    await tester.pumpAndSettle();

    // Step 2: duration question + options in Hindi.
    expect(find.text('चरण 2 / 4'), findsOneWidget);
    expect(find.text('आप यह कितने समय से झेल रहे हैं?'), findsOneWidget);
    expect(find.text('1 - 3 वर्ष'), findsOneWidget);
    await tester.tap(find.text('1 - 3 वर्ष'));
    await tester.pump();
    await tester.tap(find.text('आगे'));
    await tester.pumpAndSettle();

    // Step 3: hobby question + option in Hindi.
    expect(find.text('आपको कौन से स्वस्थ शौक या आदतें पसंद हैं?'),
        findsOneWidget);
    expect(find.text('पुश-अप्स और फिटनेस'), findsOneWidget);
    await tester.tap(find.text('पुश-अप्स और फिटनेस'));
    await tester.pump();
    await tester.tap(find.text('आगे'));
    await tester.pumpAndSettle();

    // Step 4: challenge card + CTA in Hindi.
    expect(find.text('10 पुश-अप्स क्रेविंग क्रशर चुनौती 💪'), findsOneWidget);
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    await tester.tap(find.text('चुनौती स्वीकार करें और आगे बढ़ें 💪'));
    await tester.pumpAndSettle();

    expect(find.text('PRIVACY_SCREEN'), findsOneWidget);
    // Storage stays canonical English regardless of display language.
    expect(
      prefs.getStringList(PrefKeys.addictionTypesList),
      ['Smoking / Cigarettes'],
    );
    expect(
      prefs.getStringList(PrefKeys.preferredHabitsList),
      ['Push-ups & Fitness'],
    );
    expect(prefs.getString(PrefKeys.startedDuration), '1 - 3 years');
  });

  testWidgets('IntakeScreen renders fully in Gujarati when Gujarati selected',
      (tester) async {
    await pumpIntake(tester, const Locale('gu'));

    expect(find.text('પગલું 1 / 4'), findsOneWidget);
    expect(find.text('તમે કઈ ટેવોને જીતવા માંગો છો?'), findsOneWidget);
    expect(find.text('ધૂમ્રપાન / સિગારેટ'), findsOneWidget);
    expect(find.text('આલ્કોહોલ / દારૂ'), findsOneWidget);
    expect(find.text('Which habits do you want to conquer?'), findsNothing);
    expect(find.text('Smoking / Cigarettes'), findsNothing);
    expect(find.text('Next'), findsNothing);
    expect(find.text('આગળ'), findsOneWidget);

    await tester.tap(find.text('ધૂમ્રપાન / સિગારેટ'));
    await tester.pump();
    await tester.tap(find.text('આગળ'));
    await tester.pumpAndSettle();

    expect(find.text('પગલું 2 / 4'), findsOneWidget);
    expect(find.text('તમે આ કેટલા સમયથી સહન કરી રહ્યા છો?'), findsOneWidget);
    expect(find.text('1 - 3 વર્ષ'), findsOneWidget);
    expect(find.text('How long have you been dealing with this?'),
        findsNothing);
  });
}
