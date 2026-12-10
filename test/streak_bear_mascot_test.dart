import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muktipath/app/theme/theme.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/features/home/widgets/bear_growth_timeline.dart';
import 'package:muktipath/features/home/widgets/streak_bear_mascot.dart';

void main() {
  test('BearGrowthStage maps 10 gradual stages and monotonic heights across streak days', () {
    expect(BearGrowthStage.values.length, 10);
    expect(BearGrowthStage.forStreak(0), BearGrowthStage.stage01);
    expect(BearGrowthStage.forStreak(4), BearGrowthStage.stage02);
    expect(BearGrowthStage.forStreak(10), BearGrowthStage.stage03);
    expect(BearGrowthStage.forStreak(20), BearGrowthStage.stage04);
    expect(BearGrowthStage.forStreak(25), BearGrowthStage.stage05);
    expect(BearGrowthStage.forStreak(35), BearGrowthStage.stage06);
    expect(BearGrowthStage.forStreak(45), BearGrowthStage.stage07);
    expect(BearGrowthStage.forStreak(55), BearGrowthStage.stage08);
    expect(BearGrowthStage.forStreak(60), BearGrowthStage.stage09);
    expect(BearGrowthStage.forStreak(90), BearGrowthStage.stage10);

    for (final stage in BearGrowthStage.values) {
      expect(File(stage.bodyAsset).existsSync(), isTrue, reason: stage.bodyAsset);
      expect(File(stage.armAsset).existsSync(), isTrue, reason: stage.armAsset);
    }

    expect(BearGrowthStage.heightForStreak(0), closeTo(90.0, 1e-6));
    expect(BearGrowthStage.heightForStreak(90), closeTo(141.0, 1e-6));
    expect(
      BearGrowthStage.heightForStreak(20),
      greaterThan(BearGrowthStage.heightForStreak(6)),
    );
    expect(
      BearGrowthStage.heightForStreak(45),
      greaterThan(BearGrowthStage.heightForStreak(20)),
    );
    expect(
      BearGrowthStage.heightForStreak(60),
      greaterThan(BearGrowthStage.heightForStreak(45)),
    );
    expect(
      BearGrowthStage.heightForStreak(90),
      greaterThan(BearGrowthStage.heightForStreak(60)),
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

    await pumpMascot(1);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    final stage01Size = tester.getSize(
      find.byKey(const ValueKey('streak_bear_mascot')),
    );
    expect(find.byKey(const ValueKey(BearGrowthStage.stage01)), findsOneWidget);

    double readArmRotation() {
      final t = tester.widget<Transform>(
        find.byKey(const ValueKey('streak_bear_arm')),
      );
      return t.transform.storage[1];
    }

    expect(readArmRotation(), closeTo(0.0, 1e-6));

    // Advance cleanly to the 4-second wave trigger.
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 170));
    expect(readArmRotation().abs(), greaterThan(0.03));

    await tester.pumpAndSettle();
    expect(readArmRotation(), closeTo(0.0, 1e-6));

    // Grow smoothly to Day 20 (stage04), Day 45 (stage07), and Day 60 (stage09).
    await pumpMascot(20);
    await tester.pumpAndSettle();
    final day20Size = tester.getSize(
      find.byKey(const ValueKey('streak_bear_mascot')),
    );
    expect(find.byKey(const ValueKey(BearGrowthStage.stage04)), findsOneWidget);
    expect(day20Size.height, greaterThan(stage01Size.height));

    await pumpMascot(45);
    await tester.pumpAndSettle();
    final day45Size = tester.getSize(
      find.byKey(const ValueKey('streak_bear_mascot')),
    );
    expect(find.byKey(const ValueKey(BearGrowthStage.stage07)), findsOneWidget);
    expect(day45Size.height, greaterThan(day20Size.height));

    await pumpMascot(60);
    await tester.pumpAndSettle();
    final day60Size = tester.getSize(
      find.byKey(const ValueKey('streak_bear_mascot')),
    );
    expect(find.byKey(const ValueKey(BearGrowthStage.stage09)), findsOneWidget);
    expect(day60Size.height, greaterThan(day45Size.height));
  });

  test('BearGrowthMilestone maps reference days 1/15/30/45/60 to stages', () {
    expect(BearGrowthMilestone.values.map((m) => m.day).toList(),
        [1, 15, 30, 45, 60]);
    expect(BearGrowthMilestone.baby.stage, BearGrowthStage.stage01);
    expect(BearGrowthMilestone.teen.stage, BearGrowthStage.stage04);
    expect(BearGrowthMilestone.young.stage, BearGrowthStage.stage06);
    expect(BearGrowthMilestone.grown.stage, BearGrowthStage.stage07);
    expect(BearGrowthMilestone.fighting.stage, BearGrowthStage.stage09);

    expect(BearGrowthMilestone.currentFor(0), BearGrowthMilestone.baby);
    expect(BearGrowthMilestone.currentFor(20), BearGrowthMilestone.teen);
    expect(BearGrowthMilestone.currentFor(44), BearGrowthMilestone.young);
    expect(BearGrowthMilestone.currentFor(60), BearGrowthMilestone.fighting);
    expect(BearGrowthMilestone.fighting.isUnlockedAt(59), isFalse);
    expect(BearGrowthMilestone.fighting.isUnlockedAt(60), isTrue);
  });

  testWidgets('BearGrowthTimeline shows 5 milestones with lock/check states',
      (tester) async {
    // Phone-width viewport: the 5-node row must fit without overflow.
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        theme: buildThemeData(AppThemePalette.teal),
        home: const Scaffold(
          body: SingleChildScrollView(
            child: BearGrowthTimeline(streakDays: 20),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('bear_growth_timeline')), findsOneWidget);
    expect(
      find.text('Bear Growth Stages (Day 1 → Day 60)'),
      findsOneWidget,
    );
    for (final day in [1, 15, 30, 45, 60]) {
      expect(
        find.byKey(ValueKey('bear_milestone_day$day')),
        findsOneWidget,
        reason: 'milestone Day $day',
      );
    }
    expect(find.text('Day 15'), findsOneWidget);
    expect(find.text('Teen Bear'), findsOneWidget);
    expect(find.text('Fighting Bear'), findsOneWidget);
    // Day 1 + Day 15 unlocked at streak 20; later milestones locked.
    expect(find.byIcon(Icons.check_circle_rounded), findsNWidgets(2));
    expect(find.byIcon(Icons.lock_rounded), findsNWidgets(3));

    // Every bear — locked ones included — composites body + arm layers so
    // no hand is chopped off.
    for (final day in [1, 15, 30, 45, 60]) {
      expect(
        find.byKey(ValueKey('bear_milestone_arm_day$day')),
        findsOneWidget,
        reason: 'arm layer for Day $day',
      );
    }

    // Locked bears wave too: advance past the Day 60 bear's staggered
    // initial wave (350ms + 4 * 450ms) and into its wave burst.
    await tester.pump(const Duration(milliseconds: 2250));
    await tester.pump(const Duration(milliseconds: 170));
    final lockedArmRotation = tester
        .widget<Transform>(
          find.byKey(const ValueKey('bear_milestone_arm_day60')),
        )
        .transform
        .storage[1];
    expect(lockedArmRotation.abs(), greaterThan(0.03));
  });

  testWidgets('BearGrowthTimeline renders in Gujarati', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('gu'),
        theme: buildThemeData(AppThemePalette.teal),
        home: const Scaffold(
          body: SingleChildScrollView(
            child: BearGrowthTimeline(streakDays: 45),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('રીંછના વિકાસ તબક્કા (દિવસ ૧ → દિવસ ૬૦)'),
      findsOneWidget,
    );
    expect(find.text('દિવસ 45'), findsOneWidget);
    expect(find.text('પુખ્ત રીંછ'), findsOneWidget);
    expect(find.text('લડાયક રીંછ'), findsOneWidget);
  });

  test('Gujarati is a supported locale with translated core strings', () async {
    expect(
      AppLocalizations.supportedLocales.map((l) => l.languageCode),
      contains('gu'),
    );
    final gu = await AppLocalizations.delegate.load(const Locale('gu'));
    expect(gu.langGujarati, 'ગુજરાતી');
    expect(gu.privacyAcknowledge, 'હું નિયમો અને શરતો સાથે સહમત છું');
    expect(gu.mascotMilestoneFighting, 'લડાયક રીંછ');
    expect(gu.logAction, 'ઉમેરો');
    expect(gu.productPouch, 'તમાકુ');
  });

  test('app logo asset and launcher icons exist at every density', () {
    expect(File('assets/images/app_logo.png').existsSync(), isTrue);
    for (final density in ['mdpi', 'hdpi', 'xhdpi', 'xxhdpi', 'xxxhdpi']) {
      final icon = File(
        'android/app/src/main/res/mipmap-$density/ic_launcher.png',
      );
      expect(icon.existsSync(), isTrue, reason: density);
      expect(icon.lengthSync(), greaterThan(0), reason: density);
      final fg = File(
        'android/app/src/main/res/mipmap-$density-v26/'
        'ic_launcher_foreground.png',
      );
      expect(fg.existsSync(), isTrue, reason: 'adaptive $density');
    }
    expect(
      File('android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml')
          .existsSync(),
      isTrue,
    );
  });

  test('Day One experience omits preview streak slider overlay', () {
    final html = File('assets/day-one-v2.html').readAsStringSync();
    expect(html.contains('id="pvbar"'), isFalse);
    expect(html.contains('window.setAppStreak'), isTrue);
  });
}
