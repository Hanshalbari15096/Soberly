import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muktipath/app/theme/theme.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/features/home/widgets/streak_bear_mascot.dart';

void main() {
  test('BearGrowthStage and height grow monotonically with streak days', () {
    expect(BearGrowthStage.forStreak(0), BearGrowthStage.cub);
    expect(BearGrowthStage.forStreak(6), BearGrowthStage.cub);
    expect(BearGrowthStage.forStreak(7), BearGrowthStage.young);
    expect(BearGrowthStage.forStreak(29), BearGrowthStage.young);
    expect(BearGrowthStage.forStreak(30), BearGrowthStage.grown);

    expect(BearGrowthStage.heightForStreak(0), closeTo(90.0, 1e-6));
    expect(BearGrowthStage.heightForStreak(90), closeTo(141.0, 1e-6));
    expect(
      BearGrowthStage.heightForStreak(6),
      greaterThan(BearGrowthStage.heightForStreak(0)),
    );
    expect(
      BearGrowthStage.heightForStreak(15),
      greaterThan(BearGrowthStage.heightForStreak(6)),
    );
    expect(
      BearGrowthStage.heightForStreak(30),
      greaterThan(BearGrowthStage.heightForStreak(15)),
    );
    expect(
      BearGrowthStage.heightForStreak(60),
      greaterThan(BearGrowthStage.heightForStreak(30)),
    );
  });

  testWidgets('StreakBearMascot switches stages, grows, and waves left hand every 4s',
      (tester) async {
    Future<void> pumpMascot(int streakDays) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          theme: buildThemeData(AppThemePalette.teal),
          home: Scaffold(
            body: Center(
              child: StreakBearMascot(streakDays: streakDays),
            ),
          ),
        ),
      );
    }

    await pumpMascot(2);
    // Let initial welcome wave finish cleanly.
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    final cubSize = tester.getSize(
      find.byKey(const ValueKey('streak_bear_mascot')),
    );
    expect(find.byKey(const ValueKey(BearGrowthStage.cub)), findsOneWidget);

    // At rest between waves, left-hand transform is identity (angle == 0).
    double readArmRotation() {
      final t = tester.widget<Transform>(
        find.byKey(const ValueKey('streak_bear_arm')),
      );
      return t.transform.storage[1]; // sin(angle)
    }

    expect(readArmRotation(), closeTo(0.0, 1e-6));

    // Advance cleanly to the 4-second wave trigger.
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 170));
    expect(readArmRotation().abs(), greaterThan(0.03));

    // Complete the wave burst back to rest.
    await tester.pumpAndSettle();
    expect(readArmRotation(), closeTo(0.0, 1e-6));

    // Grow streak into Stage 2 (young bear) and Stage 3 (grown bear).
    await pumpMascot(14);
    await tester.pumpAndSettle();
    final youngSize = tester.getSize(
      find.byKey(const ValueKey('streak_bear_mascot')),
    );
    expect(find.byKey(const ValueKey(BearGrowthStage.young)), findsOneWidget);
    expect(youngSize.height, greaterThan(cubSize.height));

    await pumpMascot(45);
    await tester.pumpAndSettle();
    final grownSize = tester.getSize(
      find.byKey(const ValueKey('streak_bear_mascot')),
    );
    expect(find.byKey(const ValueKey(BearGrowthStage.grown)), findsOneWidget);
    expect(grownSize.height, greaterThan(youngSize.height));
  });

  test('Day One experience omits preview streak slider overlay', () {
    final html = File('assets/day-one-v2.html').readAsStringSync();
    expect(html.contains('id="pvbar"'), isFalse);
    expect(html.contains('window.setAppStreak'), isTrue);
  });
}
