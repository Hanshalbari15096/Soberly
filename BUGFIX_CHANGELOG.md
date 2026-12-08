# Soberly / MuktiPath — Bugfix Changelog

## Critical Crashes & Safety Fixes
- **Mitr Chat (`lib/features/mitr/screens/chat_screen.dart`, `lib/shared/widgets/clay_widgets.dart`)**:
  - Added `onSubmitted` to `ClayTextField` and switched `_Composer` from `onChanged: (_) => onSend()` to `onSubmitted: (_) => onSend()`.
  - Replaced `ref.listen` inside `addPostFrameCallback` with `ref.listenManual` in `initState` + `.close()` in `dispose`.
  - Made AppBar back button conditional on `context.canPop()`.
  - Wired empty-state `_SuggestionChip` and `_InlineCrisisCard` "Call Now" buttons.
  - Removed leaked static `AnimationController` + `_DummyTickerProvider` in `_BreathingBeaver`.
- **Trackers Nicotine Tab (`lib/features/trackers/screens/tracker_dashboard_screen.dart`)**:
  - Wrapped `_NicotineTab` in `DefaultTabController(length: 3)` to prevent `No TabController for TabBar` crash.
  - Removed duplicate nested `Scaffold`/`SliverAppBar` layers and broken `/nicotine/log` FAB.
  - Fixed hardcoded `'Cigarette'` label and replaced `'Weekly chart (fl_chart)'` placeholder with a live `BarChart`.
- **Android 11+ `url_launcher` (`android/app/src/main/AndroidManifest.xml`)**:
  - Added `<queries>` intents for `tel`, `https`, `http`, `geo`, and fixed `android:label="MuktiPath"`.
- **Crisis Detection (`lib/features/mitr/services/crisis_detector.dart`)**:
  - Enabled cross-locale (`en`, `hi`, and `hinglish_patterns`) crisis detection regardless of UI language.
- **Navigation & Router (`lib/app/router.dart`)**:
  - Stopped recreating `GoRouter` on `localeProvider` changes (fixes Settings language toggle kick-out).
  - Allowed `/sos` even before onboarding finishes.
  - Guarded `state.extra` casts for Story, Wisdom, and Library detail routes.
- **Onboarding & Pledge Back Buttons + Tall Screen Lockout (`privacy_screen.dart`, `pledge_screen.dart`, `language_screen.dart`, `persona_screen.dart`)**:
  - Guarded `context.pop()` with `context.canPop()` fallback.
  - Auto-enabled scroll acknowledgment on tall screens where `maxScrollExtent <= 0`.
  - Made `LanguageScreen` scrollable and persisted `selectedPersonaProvider` to `SharedPreferences`.

## Core Feature & Logic Fixes
- **Sobriety Streak (`pledge_screen.dart`, `tracker_providers.dart`)**: Persisted onboarding pledge to Drift `Pledges` table and updated `quitDateProvider` to read both `SharedPreferences` (`pledge_date`) and `db.pledges`.
- **Relapse Risk Engine (`risk_engine.dart`, `risk_screen.dart`)**: Fixed `_computeScore()` normalization (no longer always 100% Critical), widened craving query to 14 days with division-by-zero guard, and wired `_RiskFactorCard` tap dialog.
- **Library Downloads (`library_repository.dart`, `library_screen.dart`, `content_detail_screen.dart`)**: Changed `markDownloaded()` to upsert into SQLite, fixed provider invalidation for current locale + All tab, watched `downloadStatusProvider` in detail screen, and removed duplicate duration badge.
- **WHO ASSIST Assessment (`who_assist.json`, `assessment_screen.dart`, `assessment_result_screen.dart`)**: Fixed Hindi typos (`पेग`, `गांजा`), aligned risk bands to the 8-question 0..3 scale (max 24), fixed Submit label, added Previous button, persisted score to `UserProfile`, and made result screen scrollable.
- **Mitr History & Crisis Modal (`mitr_provider.dart`, `crisis_modal.dart`)**: Resumed latest session on startup, persisted `activeSessionId`, made `CrisisModal` scrollable, listed saved emergency contacts, and wrapped helpline labels in `Expanded`.
- **Coping Exercise (`coping_screen.dart`)**: Fixed breathing animation (`reverse: true`), handled 0s completion with Restart option, and made "Talk to Mitr →" clickable.
- **Community (`new_pledge_screen.dart`, `community_screen.dart`)**: Invalidated `pledgesProvider`/`quitDateProvider`/`recoveryStatsProvider` on pledge submit, made `NewPledgeScreen` scrollable, wired `_WisdomCard` tap to `WisdomDetailScreen`, and fixed Tab 1 label to "Stories".
- **Home & SOS (`home_screen.dart`, `sos_screen.dart`)**: Made SOS FAB persistent across tabs, added Quick Actions for Treatment Centres and Relapse Risk, prevented nested `PageView` swipe conflicts, and made `SosScreen` scrollable.
- **Settings Wipe & Offline Fonts (`settings_screen.dart`, `main.dart`, `pubspec.yaml`, `certificate_screen.dart`)**: Invalidated all in-memory providers on Delete All Data, disabled runtime `GoogleFonts` HTTP fetching, removed missing `assets/images/` from `pubspec.yaml`, and updated Certificate to use saved `pledge_date` + persistent app documents directory.
