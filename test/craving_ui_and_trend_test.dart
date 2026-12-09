import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muktipath/app/theme/theme.dart';
import 'package:muktipath/core/db/database.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/core/prefs.dart';
import 'package:muktipath/features/craving/providers/craving_providers.dart';
import 'package:muktipath/features/craving/screens/craving_log_screen.dart';
import 'package:muktipath/features/home/screens/home_screen.dart';
import 'package:muktipath/features/home/widgets/recommendation_card.dart';
import 'package:muktipath/features/trackers/providers/tracker_providers.dart';
import 'package:muktipath/features/trackers/screens/tracker_dashboard_screen.dart';
import 'package:muktipath/shared/widgets/daily_quote_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('buildWeeklyCravingTrend', () {
    test('buckets last 7 days, averages intensity & mood, drops older logs',
        () {
      final now = DateTime(2026, 12, 8, 15, 0);
      final logs = [
        CravingLog(
          id: 1,
          timestamp: DateTime(2026, 12, 8, 9, 0),
          intensity: 8,
          mood: 2,
        ),
        CravingLog(
          id: 2,
          timestamp: DateTime(2026, 12, 8, 12, 0),
          intensity: 4,
          mood: 4,
        ),
        CravingLog(
          id: 3,
          timestamp: DateTime(2026, 12, 6, 18, 0),
          intensity: 7,
          mood: 3,
        ),
        // Older than 7 days -> should be ignored
        CravingLog(
          id: 4,
          timestamp: DateTime(2026, 11, 30, 10, 0),
          intensity: 10,
          mood: 1,
        ),
      ];

      final points = buildWeeklyCravingTrend(logs, now);
      expect(points.length, 7);
      expect(points.first.day, DateTime(2026, 12, 2));
      expect(points.last.day, DateTime(2026, 12, 8));

      expect(points.last.count, 2);
      expect(points.last.avgIntensity, closeTo(6.0, 0.001));
      expect(points.last.avgMood, closeTo(3.0, 0.001));

      expect(points[4].day, DateTime(2026, 12, 6));
      expect(points[4].count, 1);
      expect(points[4].avgIntensity, closeTo(7.0, 0.001));

      expect(points[0].count, 0);
      expect(points[0].avgIntensity, 0.0);
    });
  });

  group('Craving UI & layout updates', () {
    testWidgets('CravingLogScreen displays mood and trigger emojis',
        (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            cravingsTodayProvider.overrideWith((_) async => 2),
          ],
          child: MaterialApp(
            theme: lightTheme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: const CravingLogScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      for (final emoji in ['😢', '😟', '😐', '🙂', '😄', '😣', '🍺', '🚬']) {
        expect(find.text(emoji), findsOneWidget);
      }
    });

    testWidgets(
        'TrackerDashboardScreen removes Quote of the Day and Quick Actions heading while keeping action tiles and Craving Trend',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();
      final points = buildWeeklyCravingTrend([
        CravingLog(id: 1, timestamp: now, intensity: 6, mood: 3),
      ], now);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            recoveryStatsProvider.overrideWith(
              (_) async => const RecoveryStats(
                streakDays: 4,
                moneySaved: 200,
                cigsAvoided: 12,
              ),
            ),
            weeklyCravingTrendProvider.overrideWith((_) async => points),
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

      expect(find.byType(DailyQuoteCard), findsNothing);
      expect(find.text('Quick Actions'), findsNothing);
      expect(find.text('Log Craving'), findsOneWidget);
      expect(find.text('60-sec Breathing'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Craving Trend'),
        200,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(find.text('Craving Trend'), findsOneWidget);
      expect(find.text('6/10'), findsOneWidget);
    });

    testWidgets(
        'HomeScreen removes For You Today and Quick Actions heading while keeping Quote of the Day above action tiles',
        (tester) async {
      // A tall viewport so the whole top of Home (hero, quote, action tiles)
      // is built at once; the assertion is about what was kept and removed.
      tester.view.physicalSize = const Size(1080, 2800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      SharedPreferences.setMockInitialValues({
        'onboarding_done': true,
        'selected_persona': 'recovery',
      });
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            recoveryStatsProvider.overrideWith(
              (_) async => const RecoveryStats(
                streakDays: 5,
                moneySaved: 250,
                cigsAvoided: 15,
              ),
            ),
            cravingsTodayProvider.overrideWith((_) async => 0),
            weeklyCravingTrendProvider.overrideWith(
              (_) async => buildWeeklyCravingTrend(const [], now),
            ),
          ],
          child: MaterialApp(
            theme: lightTheme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: const HomeScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(RecommendationCard), findsNothing);
      expect(find.text('FOR YOU TODAY'), findsNothing);
      expect(find.text('Quick Actions'), findsNothing);

      final quoteY = tester.getTopLeft(find.byType(DailyQuoteCard)).dy;
      final logCravingY = tester.getTopLeft(find.text('Log Craving')).dy;
      expect(quoteY, lessThan(logCravingY));

      // Verify Talk to Mitr card is removed from Home.
      expect(find.text('Talk to Mitr'), findsNothing);
    });
  });
}
