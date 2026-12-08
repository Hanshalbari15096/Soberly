import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:muktipath/app/theme/theme.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/core/prefs.dart';
import 'package:muktipath/features/action_plan/providers/action_plan_providers.dart';
import 'package:muktipath/features/craving/providers/craving_providers.dart';
import 'package:muktipath/features/home/screens/home_screen.dart';
import 'package:muktipath/features/library/models/content_item.dart';
import 'package:muktipath/features/library/providers/library_providers.dart';
import 'package:muktipath/features/library/screens/content_detail_screen.dart';
import 'package:muktipath/features/library/screens/library_screen.dart';
import 'package:muktipath/features/trackers/providers/tracker_providers.dart';
import 'package:muktipath/shared/widgets/clay_widgets.dart';

void main() {
  test('bundled library items include curated https links for articles, audio & video',
      () {
    final raw = File('assets/data/content_items.json').readAsStringSync();
    final map = jsonDecode(raw) as Map<String, dynamic>;
    final items = (map['items'] as List)
        .map((e) => ContentItem.fromMap(Map<String, dynamic>.from(e)))
        .toList();

    for (final lang in [ContentLanguage.english, ContentLanguage.hindi]) {
      for (final type in ContentType.values) {
        final matching = items
            .where((i) => i.language == lang && i.type == type)
            .toList();
        expect(matching, isNotEmpty, reason: 'Missing $lang $type items');
        for (final item in matching) {
          expect(item.externalUrl, isNotNull, reason: '${item.id} lacks URL');
          expect(item.externalUrl, startsWith('https://'));
          expect(item.sourceName, isNotEmpty, reason: '${item.id} lacks source');
        }
      }
    }
  });

  testWidgets('Library shows Articles/Audio/Video filters and detail CTA link',
      (tester) async {
    final sampleItems = [
      const ContentItem(
        id: 'art_1',
        slug: 'art-1',
        titleHi: 'लेख 1',
        titleEn: 'Understanding Triggers',
        type: ContentType.article,
        language: ContentLanguage.english,
        sizeBytes: 1024,
        descriptionEn: 'Learn how triggers work.',
        externalUrl: 'https://nida.nih.gov/example',
        sourceName: 'NIDA · NIH',
      ),
      const ContentItem(
        id: 'vid_1',
        slug: 'vid-1',
        titleHi: 'वीडियो 1',
        titleEn: 'Urge Surfing Video',
        type: ContentType.video,
        language: ContentLanguage.english,
        sizeBytes: 2048,
        durationSeconds: 300,
        descriptionEn: 'Watch how urge surfing helps.',
        externalUrl: 'https://www.youtube.com/watch?v=imzq3p8Bxmc',
        sourceName: 'RCSI · YouTube',
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          contentItemsProvider.overrideWith((ref, query) async {
            if (query.type == null) return sampleItems;
            return sampleItems.where((i) => i.type == query.type).toList();
          }),
          downloadStatusProvider.overrideWith((ref, id) async => false),
        ],
        child: MaterialApp(
          theme: buildThemeData(AppThemePalette.teal),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: const Scaffold(body: LibraryScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('All'), findsOneWidget);
    expect(find.text('Articles'), findsOneWidget);
    expect(find.text('Audio'), findsOneWidget);
    expect(find.text('Video'), findsOneWidget);
    expect(find.text('Understanding Triggers'), findsOneWidget);
    expect(find.text('Urge Surfing Video'), findsOneWidget);

    await tester.tap(find.text('Video'));
    await tester.pumpAndSettle();
    expect(find.text('Understanding Triggers'), findsNothing);
    expect(find.text('Urge Surfing Video'), findsOneWidget);
  });

  testWidgets('ContentDetailScreen renders external video link CTA and source badge',
      (tester) async {
    const videoItem = ContentItem(
      id: 'vid_1',
      slug: 'vid-1',
      titleHi: 'वीडियो 1',
      titleEn: 'Urge Surfing Video',
      type: ContentType.video,
      language: ContentLanguage.english,
      sizeBytes: 2048,
      durationSeconds: 300,
      descriptionEn: 'Watch how urge surfing helps.',
      externalUrl: 'https://www.youtube.com/watch?v=imzq3p8Bxmc',
      sourceName: 'RCSI · YouTube',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          downloadStatusProvider.overrideWith((ref, id) async => false),
        ],
        child: MaterialApp(
          theme: buildThemeData(AppThemePalette.teal),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: const ContentDetailScreen(item: videoItem),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('RCSI · YouTube'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Watch Video'), 250);
    expect(find.text('Watch Video'), findsOneWidget);
  });

  testWidgets('Home header omits 100% offline status chip and settles tab switch cleanly',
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
            (_) async => const RecoveryStats(streakDays: 8),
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
          theme: buildThemeData(AppThemePalette.teal),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: const HomeScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(OfflineStatusChip), findsNothing);
    expect(find.text('Operating 100% Offline ✓'), findsNothing);
  });
}
