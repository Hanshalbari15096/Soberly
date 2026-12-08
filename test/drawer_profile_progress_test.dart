import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:muktipath/app/theme/theme.dart';
import 'package:muktipath/core/db/database.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/core/prefs.dart';
import 'package:muktipath/features/action_plan/providers/action_plan_providers.dart';
import 'package:muktipath/features/action_plan/screens/cost_benefit_screen.dart';
import 'package:muktipath/features/craving/providers/craving_providers.dart';
import 'package:muktipath/features/home/providers.dart';
import 'package:muktipath/features/home/screens/home_screen.dart';
import 'package:muktipath/features/profile/screens/profile_screen.dart';
import 'package:muktipath/features/settings/screens/settings_screen.dart';
import 'package:muktipath/features/trackers/providers/tracker_providers.dart';
import 'package:muktipath/features/trackers/screens/tracker_dashboard_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Progress & trigger aggregation helpers', () {
    test('computeProgressSummary computes current, best streak, milestone & time',
        () {
      final base = DateTime(2026, 12, 1);
      // 4 clean days, 1 slip, 2 clean days => best=4, current=2, total=6
      final calendar = [
        for (var i = 0; i < 4; i++)
          StreakDay(date: base.add(Duration(days: i)), status: DayStatus.clean),
        StreakDay(date: base.add(const Duration(days: 4)), status: DayStatus.slip),
        StreakDay(date: base.add(const Duration(days: 5)), status: DayStatus.clean),
        StreakDay(date: base.add(const Duration(days: 6)), status: DayStatus.clean),
      ];

      final summary = computeProgressSummary(
        stats: const RecoveryStats(
          streakDays: 2,
          moneySaved: 400,
          cigsAvoided: 12,
        ),
        calendar: calendar,
      );

      expect(summary.bestStreakDays, 4);
      expect(summary.currentStreakDays, 2);
      expect(summary.totalCleanDays, 6);
      expect(summary.nextMilestoneDays, 3);
      expect(summary.hoursSaved, closeTo(2.2, 0.01));
    });

    test('summarizeTriggers counts and sorts multi-trigger strings', () {
      final now = DateTime.now();
      final logs = [
        CravingLog(id: 1, timestamp: now, intensity: 6, trigger: 'Stress, Habit'),
        CravingLog(id: 2, timestamp: now, intensity: 4, trigger: 'Stress'),
        CravingLog(id: 3, timestamp: now, intensity: 5, trigger: 'Boredom'),
      ];

      final top = summarizeTriggers(logs);
      expect(top.first.key, 'Stress');
      expect(top.first.value, 2);
      expect(top.length, 3);
    });
  });

  group('Drawer, Profile, Cost-Benefit & Recovery Progress UI', () {
    testWidgets('Home top-left menu button opens drawer with Journal & Profile',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        'onboarding_completed': true,
        'pledge_taken': true,
        'selected_persona': 'recovery',
        PrefKeys.personalGoal: 'Stay clear for exams',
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
            recentTriggersProvider.overrideWith((_) async => const []),
            actionPlanGroupsProvider.overrideWith(
              (_) => const ActionPlanGroups(
                goals: [],
                rules: [],
                clinician: [],
                milestones: [],
              ),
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

      await tester.tap(find.byTooltip('Menu').first);
      await tester.pumpAndSettle();

      expect(find.byType(Drawer), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
      expect(find.text('Journal'), findsOneWidget);
      expect(find.text('Cost-Benefit Analysis'), findsOneWidget);
      expect(find.text('Action Plan'), findsAtLeastNWidgets(1));
    });

    testWidgets('Swiping horizontally from Trackers back to Home cleanly switches tab',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        'onboarding_completed': true,
        'pledge_taken': true,
        'selected_persona': 'recovery',
      });
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            recoveryStatsProvider.overrideWith(
              (_) async => const RecoveryStats(streakDays: 5),
            ),
            cravingsTodayProvider.overrideWith((_) async => 0),
            weeklyCravingTrendProvider.overrideWith(
              (_) async => buildWeeklyCravingTrend(const [], now),
            ),
            recentTriggersProvider.overrideWith((_) async => const []),
            actionPlanGroupsProvider.overrideWith(
              (_) => const ActionPlanGroups(
                goals: [],
                rules: [],
                clinician: [],
                milestones: [],
              ),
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

      final container = ProviderScope.containerOf(
        tester.element(find.byType(HomeScreen)),
      );
      expect(container.read(homeTabIndexProvider), 0);

      // Swipe left -> Trackers, then swipe right -> Home cleanly.
      await tester.fling(
        find.byType(PageView).first,
        const Offset(-450, 0),
        1200,
      );
      await tester.pumpAndSettle();
      expect(container.read(homeTabIndexProvider), 1);
      expect(find.text('Recovery'), findsOneWidget);

      await tester.fling(
        find.byType(PageView).first,
        const Offset(450, 0),
        1200,
      );
      await tester.pumpAndSettle();
      expect(container.read(homeTabIndexProvider), 0);
    });

    testWidgets(
        'Tapping Settings from Home covers Home text promptly via GlassPageTransitionsBuilder',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        'onboarding_completed': true,
        'pledge_taken': true,
        'selected_persona': 'recovery',
      });
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();

      final router = GoRouter(
        initialLocation: '/home',
        routes: [
          GoRoute(
            path: '/home',
            builder: (_, __) => const HomeScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (_, __) => const SettingsScreen(),
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            recoveryStatsProvider.overrideWith(
              (_) async => const RecoveryStats(streakDays: 5),
            ),
            cravingsTodayProvider.overrideWith((_) async => 0),
            weeklyCravingTrendProvider.overrideWith(
              (_) async => buildWeeklyCravingTrend(const [], now),
            ),
            recentTriggersProvider.overrideWith((_) async => const []),
            actionPlanGroupsProvider.overrideWith(
              (_) => const ActionPlanGroups(
                goals: [],
                rules: [],
                clinician: [],
                milestones: [],
              ),
            ),
          ],
          child: MaterialApp.router(
            theme: buildThemeData(AppThemePalette.teal),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Soberly'), findsOneWidget);
      await tester.tap(find.byTooltip('Settings').first);
      await tester.pumpAndSettle();

      expect(find.text('Settings'), findsOneWidget);
      // Home wordmark should not remain hit-testable or visible after push.
      expect(find.text('Soberly').hitTestable(), findsNothing);
    });

    testWidgets('ProfileScreen saves goal and displays onboarding habits',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        PrefKeys.addictionTypesList: ['Smoking / Cigarettes'],
        PrefKeys.preferredHabitsList: ['Running'],
      });
      final prefs = await SharedPreferences.getInstance();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            recoveryStatsProvider.overrideWith(
              (_) async => const RecoveryStats(streakDays: 3),
            ),
          ],
          child: MaterialApp(
            theme: lightTheme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: const ProfileScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Smoking / Cigarettes'), findsOneWidget);
      expect(find.text('Running'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Reach 60 clean days');
      await tester.tap(find.text('60'));
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(prefs.getString(PrefKeys.personalGoal), 'Reach 60 clean days');
      expect(prefs.getInt(PrefKeys.goalTargetDays), 60);
    });

    testWidgets('CostBenefitScreen adds and persists quadrant points',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        PrefKeys.preferredHabitsList: ['Meditation'],
      });
      final prefs = await SharedPreferences.getInstance();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
          child: MaterialApp(
            theme: lightTheme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: const CostBenefitScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Meditation'), findsOneWidget);

      await tester.enterText(find.byType(TextField).first, 'Better stamina');
      await tester.tap(find.text('Add').first);
      await tester.pumpAndSettle();

      expect(find.text('Better stamina'), findsOneWidget);
      expect(
        prefs.getString(PrefKeys.costBenefitJson),
        contains('Better stamina'),
      );
    });

    testWidgets('TrackerDashboardScreen Recovery tab renders Progress section',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            recoveryStatsProvider.overrideWith(
              (_) async => const RecoveryStats(
                streakDays: 5,
                moneySaved: 300,
                cigsAvoided: 12,
              ),
            ),
            weeklyCravingTrendProvider.overrideWith(
              (_) async => buildWeeklyCravingTrend(const [], now),
            ),
            recentTriggersProvider.overrideWith(
              (_) async => const [MapEntry('Stress', 3)],
            ),
          ],
          child: MaterialApp(
            theme: lightTheme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: const TrackerDashboardScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final listScrollable = find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first;

      await tester.scrollUntilVisible(
        find.text('Progress'),
        220,
        scrollable: listScrollable,
      );
      expect(find.text('Progress'), findsOneWidget);
      expect(find.text('Best streak'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Stress · 3'),
        220,
        scrollable: listScrollable,
      );
      expect(find.text('Stress · 3'), findsOneWidget);
    });
  });
}
