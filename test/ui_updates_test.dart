import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:muktipath/app/theme/theme.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/core/prefs.dart';
import 'package:muktipath/features/assessment/screens/assessment_screen.dart';
import 'package:muktipath/features/craving/providers/craving_providers.dart';
import 'package:muktipath/features/onboarding/screens/privacy_screen.dart';
import 'package:muktipath/features/trackers/providers/tracker_providers.dart';
import 'package:muktipath/features/trackers/screens/tracker_dashboard_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
      'PrivacyScreen puts tick mark and "I agree with terms and conditions" in one line',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: MaterialApp(
          theme: lightTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: const PrivacyScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final labelFinder = find.text('I agree with terms and conditions');
    expect(labelFinder, findsOneWidget);

    final checkboxFinder = find.byType(Checkbox);
    expect(checkboxFinder, findsOneWidget);

    final checkboxCenterY = tester.getCenter(checkboxFinder).dy;
    final labelCenterY = tester.getCenter(labelFinder).dy;
    expect((checkboxCenterY - labelCenterY).abs(), lessThan(8.0));

    final Text textWidget = tester.widget(labelFinder);
    expect(textWidget.maxLines, 1);

    await tester.ensureVisible(labelFinder);
    await tester.tap(labelFinder);
    await tester.pump();
    expect(tester.widget<Checkbox>(checkboxFinder).value, isTrue);
  });

  testWidgets(
      'AssessmentScreen removes Next button and advances immediately when an answer is tapped',
      (tester) async {
    final router = GoRouter(
      initialLocation: '/assessment',
      routes: [
        GoRoute(
          path: '/assessment',
          builder: (_, __) => const AssessmentScreen(),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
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

    expect(find.text('Question 1 of 8'), findsOneWidget);
    expect(find.text('Next'), findsNothing);
    expect(find.text('Submit'), findsNothing);

    await tester.tap(find.text('Sometimes'));
    await tester.pumpAndSettle();

    expect(find.text('Question 2 of 8'), findsOneWidget);
    expect(find.text('Next'), findsNothing);
    expect(find.text('Previous'), findsOneWidget);
  });

  testWidgets('Nicotine tab shows Tobacco instead of Pouch and + Add instead of + Log',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          recoveryStatsProvider.overrideWith(
            (_) async => const RecoveryStats(
              streakDays: 3,
              moneySaved: 100,
              cigsAvoided: 6,
            ),
          ),
          todayNicotineLogsProvider.overrideWith((_) async => const []),
          weeklyCravingTrendProvider.overrideWith(
            (_) async => buildWeeklyCravingTrend(const [], DateTime.now()),
          ),
          recentTriggersProvider.overrideWith((_) async => const []),
        ],
        child: MaterialApp(
          theme: lightTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: const Scaffold(body: TrackerDashboardScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Nicotine'));
    await tester.pumpAndSettle();

    expect(find.text('Tobacco'), findsOneWidget);
    expect(find.text('Pouch'), findsNothing);
    expect(find.text('Add'), findsOneWidget);
    expect(find.text('Log'), findsNothing);
  });
}
