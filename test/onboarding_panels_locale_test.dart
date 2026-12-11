import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:muktipath/app/theme/theme.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/core/prefs.dart';
import 'package:muktipath/features/onboarding/screens/onboarding_slides_screen.dart';
import 'package:muktipath/features/onboarding/screens/privacy_screen.dart';

Future<void> _pump(
  WidgetTester tester,
  Widget home,
  Locale locale, {
  Size surface = const Size(800, 600),
}) async {
  tester.view.physicalSize = surface;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: MaterialApp(
        theme: lightTheme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: locale,
        home: home,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('onboarding slide panels render in Hindi (no English)', (
    tester,
  ) async {
    await _pump(tester, const OnboardingSlidesScreen(), const Locale('hi'));

    // Slide 1: companion panel.
    expect(find.text('ऑल-इन-वन रिकवरी साथी'), findsOneWidget);
    expect(find.textContaining('पूरी तरह ऑफ़लाइन'), findsOneWidget);
    expect(find.text('All-in-One Recovery Companion'), findsNothing);
    expect(find.text('छोड़ें'), findsOneWidget); // Skip in Hindi
    expect(find.text('आगे'), findsOneWidget); // Next in Hindi

    await tester.tap(find.text('आगे'));
    await tester.pumpAndSettle();

    // Slide 2: WHO panel.
    expect(find.text('WHO-मानक स्व-मूल्यांकन'), findsOneWidget);
    expect(find.text('WHO-Standard Self Assessment'), findsNothing);

    await tester.tap(find.text('आगे'));
    await tester.pumpAndSettle();

    // Slide 3: privacy panel (reuses the localized privacy title).
    expect(find.text('आपकी गोपनीयता सर्वोच्च है'), findsOneWidget);
    expect(
      find.textContaining('सब कुछ आपके फोन में ही रहता है'),
      findsOneWidget,
    );
    expect(find.text('Your Privacy is Absolute'), findsNothing);
  });

  testWidgets('onboarding slide panels render in Gujarati (no English)', (
    tester,
  ) async {
    await _pump(tester, const OnboardingSlidesScreen(), const Locale('gu'));

    expect(find.text('ઓલ-ઇન-વન સ્વસ્થતા સાથી'), findsOneWidget);
    expect(find.text('All-in-One Recovery Companion'), findsNothing);
    expect(find.text('છોડો'), findsOneWidget);

    await tester.tap(find.text('આગળ'));
    await tester.pumpAndSettle();
    expect(find.text('WHO-માનક આત્મ-મૂલ્યાંકન'), findsOneWidget);

    await tester.tap(find.text('આગળ'));
    await tester.pumpAndSettle();
    expect(find.text('તમારી ગોપનીયતા સંપૂર્ણ છે'), findsOneWidget);
    expect(find.text('Your Privacy is Absolute'), findsNothing);
  });

  testWidgets('privacy panels render in Hindi (no English)', (tester) async {
    await _pump(
      tester,
      const PrivacyScreen(),
      const Locale('hi'),
      surface: const Size(800, 2600),
    );

    expect(find.text('100% ऑफ़लाइन'), findsOneWidget);
    expect(find.text('कोई अकाउंट नहीं'), findsOneWidget);
    expect(find.text('शून्य एनालिटिक्स'), findsOneWidget);
    expect(find.text('कभी भी डिलीट करें'), findsOneWidget);
    expect(find.text('आपके फोन में क्या रहता है:'), findsOneWidget);
    expect(find.text('तलब के लॉग, कारण, मूड'), findsOneWidget);
    expect(find.text('100% Offline'), findsNothing);
    expect(find.text('No Accounts'), findsNothing);
    expect(find.text('Zero Analytics'), findsNothing);
    expect(find.text('What stays on your phone:'), findsNothing);
  });

  testWidgets('privacy panels render in Gujarati (no English)', (
    tester,
  ) async {
    await _pump(
      tester,
      const PrivacyScreen(),
      const Locale('gu'),
      surface: const Size(800, 2600),
    );

    expect(find.text('100% ઓફલાઇન'), findsOneWidget);
    expect(find.text('કોઈ એકાઉન્ટ નહીં'), findsOneWidget);
    expect(find.text('શૂન્ય એનાલિટિક્સ'), findsOneWidget);
    expect(find.text('ગમે ત્યારે ડિલીટ કરો'), findsOneWidget);
    expect(find.text('તમારા ફોનમાં શું રહે છે:'), findsOneWidget);
    expect(find.text('તલાશ લોગ્સ, કારણો, મૂડ'), findsOneWidget);
    expect(find.text('100% Offline'), findsNothing);
    expect(find.text('No Accounts'), findsNothing);
    expect(find.text('What stays on your phone:'), findsNothing);
  });
}
