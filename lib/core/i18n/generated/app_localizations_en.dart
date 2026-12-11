// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Soberly';

  @override
  String get appTagline => 'Your Path to Freedom';

  @override
  String get offlineChip => 'Operating 100% Offline ✓';

  @override
  String get onlineChip => 'Online Mode Active';

  @override
  String get langHindi => 'हिन्दी';

  @override
  String get langEnglish => 'English';

  @override
  String get langGujarati => 'ગુજરાતી';

  @override
  String get selectLanguage => 'Choose Your Language';

  @override
  String get continueButton => 'Continue';

  @override
  String get personaTitle => 'Who are you here for?';

  @override
  String get personaRecovery => 'For Myself';

  @override
  String get personaRecoverySub =>
      'I want to recover, track my progress, and get daily support';

  @override
  String get personaAwareness => 'To Learn & Understand';

  @override
  String get personaAwarenessSub =>
      'I want information, self-assessment, and awareness';

  @override
  String get personaSupporter => 'To Help Someone Else';

  @override
  String get personaSupporterSub =>
      'I want resources and guidance to support a friend or family member';

  @override
  String get privacyTitle => 'Your Privacy is Absolute';

  @override
  String get privacyBody =>
      'Soberly works completely offline. Your health data, craving logs, questionnaire answers, and chat conversations stay strictly on your phone. Nothing is uploaded to any server.';

  @override
  String get privacyAcknowledge => 'I agree with terms and conditions';

  @override
  String get slideCompanionTitle => 'All-in-One Recovery Companion';

  @override
  String get slideCompanionBody =>
      'Track your sobriety streak, money saved, cravings, and nicotine-free milestones — all in one place, completely offline.';

  @override
  String get slideWhoTitle => 'WHO-Standard Self Assessment';

  @override
  String get slideWhoBody =>
      'Take the ASSIST or AUDIT screening to understand your risk level. Get clear guidance on next steps — no diagnosis, just facts.';

  @override
  String get slidePrivacyBody =>
      'Everything stays on your phone. No accounts, no cloud sync, no analytics. Your health data never leaves your device.';

  @override
  String get slideMitrTitle => 'AI Companion \"Mitr\"';

  @override
  String get slideMitrBody =>
      'Chat with Mitr for craving support, motivation, and coping strategies. Works offline with smart responses, gets smarter online.';

  @override
  String get slideSosTitle => 'Emergency Help in One Tap';

  @override
  String get slideSosBody =>
      'Persistent SOS button calls national helplines (1800-11-0031, 14416) instantly. Pre-load emergency contacts too.';

  @override
  String get privacyOfflineTitle => '100% Offline';

  @override
  String get privacyOfflineBody =>
      'The app works without internet. No data leaves your device.';

  @override
  String get privacyNoAccountsTitle => 'No Accounts';

  @override
  String get privacyNoAccountsBody =>
      'No login, no email, no phone number required. Ever.';

  @override
  String get privacyZeroAnalyticsTitle => 'Zero Analytics';

  @override
  String get privacyZeroAnalyticsBody =>
      'No tracking, no crash reporting, no usage statistics.';

  @override
  String get privacyDeleteTitle => 'Delete Anytime';

  @override
  String get privacyDeleteBody =>
      'One tap in Settings wipes all your data permanently.';

  @override
  String get privacyStaysHeading => 'What stays on your phone:';

  @override
  String get privacyDataStreak => 'Sobriety streak & money saved';

  @override
  String get privacyDataCravings => 'Craving logs, triggers, moods';

  @override
  String get privacyDataWho => 'WHO ASSIST/AUDIT answers';

  @override
  String get privacyDataMitr => 'Chat with Mitr (AI companion)';

  @override
  String get privacyDataPledge => 'Pledge text & date';

  @override
  String get privacyDataPrefs => 'Language & notification preferences';

  @override
  String get privacyScrollHint => 'Scroll to read all';

  @override
  String get tabHome => 'Home';

  @override
  String get tabTrackers => 'Trackers';

  @override
  String get tabLibrary => 'Library';

  @override
  String get tabMitr => 'Mitr AI';

  @override
  String get mitrTitle => 'Mitr AI';

  @override
  String get homeGreetingMorning => 'Good morning';

  @override
  String get homeGreetingAfternoon => 'Good afternoon';

  @override
  String get homeGreetingEvening => 'Good evening';

  @override
  String get homeSubtitle =>
      'Every day clean is a victory. You\'re doing great.';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get dailyTip => 'Quote of the Day';

  @override
  String get dailyTipBody =>
      'One day at a time, every clean choice builds the life you deserve.';

  @override
  String get mitrTalkTitle => 'Talk to Mitr';

  @override
  String get mitrTalkSubtitle =>
      'Your AI companion for cravings, motivation & coping';

  @override
  String get mitrIntroBody =>
      'Your AI companion for cravings, motivation & coping. Works offline — no judgment, just support.';

  @override
  String get mitrSuggestionCraving => 'I have a craving';

  @override
  String get mitrSuggestionMotivation => 'I need motivation';

  @override
  String get mitrSuggestionCheckIn => 'Just checking in';

  @override
  String get mitrSuggestionBoredom => 'I\'m bored';

  @override
  String get mitrSuggestionStress => 'Stress at work';

  @override
  String get mitrSuggestionSleep => 'I can\'t sleep';

  @override
  String get mitrSuggestionLonely => 'I feel alone';

  @override
  String streakDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Days',
      one: '1 Day',
      zero: 'Day 0',
    );
    return '$_temp0';
  }

  @override
  String get streakClean => 'Clean Streak';

  @override
  String moneySaved(Object amount) {
    return '₹$amount Saved';
  }

  @override
  String cigsAvoided(Object count) {
    return '$count Cigs Avoided';
  }

  @override
  String get moneySavedLabel => 'Money Saved';

  @override
  String get cigsAvoidedLabel => 'Cigarettes Avoided';

  @override
  String get sosEmergencyTitle => 'Emergency Support (24x7)';

  @override
  String get sosMosje => 'National Drug De-addiction Helpline';

  @override
  String get sosTeleManas => 'Tele-MANAS Mental Health Helpline';

  @override
  String get sosCallNow => 'Call Now';

  @override
  String get pledgeTitle => 'Digital Pledge';

  @override
  String get pledgeSubtitle =>
      'Anonymous commitments. Share yours, inspire others.';

  @override
  String get takePledge => 'Take the Pledge';

  @override
  String get shareCertificate => 'Share Certificate';

  @override
  String get certificateSaved =>
      'Certificate saved! Tap Share to export to your gallery.';

  @override
  String get certificateSaveToDevice => 'Save to Device';

  @override
  String get goToHomeLabel => 'Go to Home';

  @override
  String certificateFailedShare(String error) {
    return 'Failed to share: $error';
  }

  @override
  String certificateFailedSave(String error) {
    return 'Failed to save: $error';
  }

  @override
  String get certificateShareText => 'My Soberly Certificate';

  @override
  String get certificateShareSubject => 'Soberly — My Drug-Free Pledge';

  @override
  String get pledgeAddedToWall => 'Pledge added to the wall! 💪';

  @override
  String get addToWall => 'Add to Wall';

  @override
  String get newPledgeHint => 'I promise to...';

  @override
  String get pledgeSuggestionsHeading => 'Or start with one of these:';

  @override
  String get pledgeSuggestionOneDay => 'One day at a time';

  @override
  String get pledgeSuggestionOneDayText =>
      'One day at a time. I choose recovery today.';

  @override
  String get pledgeSuggestionRecovery => 'I choose recovery';

  @override
  String get pledgeSuggestionRecoveryText =>
      'I choose recovery today and every day after.';

  @override
  String get pledgeSuggestionFamily => 'For my family';

  @override
  String get pledgeSuggestionFamilyText =>
      'My family deserves the real me. Today I choose them.';

  @override
  String get pledgeSuggestionForgive => 'I forgive myself';

  @override
  String get pledgeSuggestionForgiveText =>
      'I forgive myself for yesterday. Today is a new chance.';

  @override
  String get wisdomUpvotes => 'Upvotes';

  @override
  String get wisdomCleanTime => 'Clean Time';

  @override
  String get shareStory => 'Share Story';

  @override
  String shareWisdomText(String text, String author, int days) {
    return '$text\n\n— $author, $days days clean\nShared from Soberly';
  }

  @override
  String shareStoryText(String title, String content) {
    return '$title\n\n$content\n\n— Shared from Soberly';
  }

  @override
  String get logCraving => 'Log Craving';

  @override
  String get cravingsToday => 'Cravings Today';

  @override
  String get copingExercise => '60-sec Breathing';

  @override
  String get whoAssessTitle => 'WHO Standard Self-Assessment';

  @override
  String get whoAssistDesc =>
      'ASSIST: Comprehensive substance involvement screening';

  @override
  String get whoAuditDesc => 'AUDIT: Alcohol use disorders screening';

  @override
  String get startAssessment => 'Start Assessment';

  @override
  String get centresTitle => 'Treatment Centres';

  @override
  String get centresSubtitle =>
      'Verified government & NGO de-addiction facilities';

  @override
  String get filterState => 'Filter by State';

  @override
  String get communityTitle => 'Community Stories';

  @override
  String get communityPledgeWall => 'Anonymous Pledge Wall';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsEmergencyContacts => 'Emergency Contacts';

  @override
  String get settingsEmergencyEmpty =>
      'No contacts yet. Add someone you trust.';

  @override
  String get settingsAddContact => 'Add contact';

  @override
  String get contactName => 'Name';

  @override
  String get contactPhone => 'Phone number';

  @override
  String get contactAdded => 'Emergency contact added';

  @override
  String get settingsData => 'Your Data';

  @override
  String get settingsDataBody =>
      'Everything you enter stays on this phone. Soberly has no servers to upload to.';

  @override
  String get settingsDeleteAll => 'Delete all data';

  @override
  String get settingsDeleteAllBody =>
      'This permanently deletes your pledge, trackers, cravings, assessments and chats from this phone. It cannot be undone.';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get settingsAbout => 'About';

  @override
  String settingsVersion(Object version) {
    return 'Version $version';
  }

  @override
  String get add => 'Add';

  @override
  String get settingsContactRemove => 'Remove';

  @override
  String get streakTableTitle => 'Last 3 months';

  @override
  String get streakLegendClean => 'No smoke';

  @override
  String get streakLegendSmoke => 'Smoked';

  @override
  String get streakTableHint =>
      'Tap a recent day to mark it. Green means you stayed clean.';

  @override
  String get streakMarkWindow => 'You can mark today or the last 7 days.';

  @override
  String get streakMarkedSmoke => 'Marked as a smoking day.';

  @override
  String get streakMarkedClean => 'Marked as a clean day.';

  @override
  String get homeDaysClean => 'Days Clean';

  @override
  String get homeStreakLabel => 'Streak';

  @override
  String get homeManageTitle => 'Care & Support';

  @override
  String get riskCheck => 'Relapse Risk';

  @override
  String get dayOneTitle => 'Daily Journey';

  @override
  String get dayOneSubtitle => 'Watch the fog lift as your streak grows.';

  @override
  String get pushupTitle => '10 Push-ups';

  @override
  String pushupSubtitle(int count) {
    return 'A 60-second craving crusher. $count done today.';
  }

  @override
  String get pushupCta => 'Do 10 now';

  @override
  String pushupDone(int count) {
    return 'Nice. $count push-ups today.';
  }

  @override
  String get pressBackToExit => 'Press back again to exit';

  @override
  String get communityScreenTitle => 'Community';

  @override
  String get communityTabStories => 'Stories';

  @override
  String get communityTabWisdom => 'Peer Wisdom';

  @override
  String get communityTabPledges => 'Pledge Wall';

  @override
  String get communityStoriesHeading => 'Recovery Journey Stories';

  @override
  String get communityStoriesSubtitle =>
      'Real stories from people walking the path. You are not alone.';

  @override
  String get wisdomHeading => 'Peer Wisdom';

  @override
  String get wisdomSubtitle =>
      'Bite-sized insights from the community. Tap to read more.';

  @override
  String get pledgeHeading => 'Anonymous Pledge Wall';

  @override
  String get addPledge => 'Add Pledge';

  @override
  String readMinutes(int count) {
    return '$count min read';
  }

  @override
  String get allStories => 'All stories';

  @override
  String get allTopics => 'All topics';

  @override
  String get emptyStoriesTitle => 'No stories yet';

  @override
  String get emptyStoriesSubtitle => 'Be the first to share your journey.';

  @override
  String get emptyWisdomTitle => 'No wisdom yet';

  @override
  String get emptyWisdomSubtitle =>
      'Wisdom shared by the community will appear here.';

  @override
  String get emptyPledgesTitle => 'No pledges yet';

  @override
  String get emptyPledgesSubtitle => 'Be the first to make a commitment.';

  @override
  String get loadErrorTitle => 'Unable to load';

  @override
  String get loadErrorSubtitle => 'Please try again in a moment.';

  @override
  String get libraryTitle => 'Offline Library';

  @override
  String get filterAll => 'All';

  @override
  String get filterAudio => 'Audio';

  @override
  String get filterVideo => 'Video';

  @override
  String get downloaded => 'Downloaded';

  @override
  String get saveOffline => 'Save offline';

  @override
  String get savedOffline => 'Saved for offline use.';

  @override
  String get libraryEmptyTitle => 'Nothing here yet';

  @override
  String get libraryEmptySubtitle => 'Bundled guides and audio appear here.';

  @override
  String get libraryOfflineBody =>
      'This resource is bundled with the app, so it works without a connection.';

  @override
  String get shareLabel => 'Share';

  @override
  String get playLabel => 'Play';

  @override
  String get mitrTypeMessage => 'Type a message...';

  @override
  String get mitrSend => 'Send';

  @override
  String get mitrThinking => 'Mitr is thinking';

  @override
  String get mitrStatusOffline => 'Offline companion';

  @override
  String get mitrStatusOnline => 'Online';

  @override
  String get crisisDetected => 'Crisis detected';

  @override
  String get crisisInlineBody =>
      'Mitr detected concerning language. You\'re not alone — help is here.';

  @override
  String get crisisSupport => 'Crisis support';

  @override
  String get mitrSuggestionHeading => 'Try one of these';

  @override
  String get trackerRecovery => 'Recovery';

  @override
  String get trackerNicotine => 'Nicotine';

  @override
  String get trackerToday => 'Today';

  @override
  String get trackerWeek => 'Week';

  @override
  String get trackerHealth => 'Health';

  @override
  String get quickAddTitle => 'Quick Add';

  @override
  String quickAddHint(String unit) {
    return 'Tap to log 1 $unit avoided';
  }

  @override
  String quickAddProduct(String product) {
    return 'Quick Add ($product)';
  }

  @override
  String get avoidedToday => 'Avoided Today';

  @override
  String get savedToday => 'Saved';

  @override
  String logProduct(String product) {
    return 'Log $product';
  }

  @override
  String get productLabel => 'Product';

  @override
  String get unitsLabel => 'Units';

  @override
  String get logAction => 'Add';

  @override
  String get todaysLogs => 'Today\'s Logs';

  @override
  String get noLogsToday => 'No logs yet today';

  @override
  String get noLogsHint => 'Tap Add to add your first entry';

  @override
  String get totalAvoided => 'Total Avoided';

  @override
  String get entriesLabel => 'Entries';

  @override
  String get weeklyTrend => 'Weekly Trend';

  @override
  String get byProduct => 'By Product';

  @override
  String get yourRecovery => 'Your Recovery';

  @override
  String get healthProgress => 'Recovery progress';

  @override
  String daysSmokeFree(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days smoke-free',
      one: '1 day smoke-free',
    );
    return '$_temp0';
  }

  @override
  String nextMilestone(String title) {
    return 'Next: $title';
  }

  @override
  String get milestones => 'Milestones';

  @override
  String get whoTimelineNote => 'Based on WHO tobacco quit timeline';

  @override
  String get reachedBadge => 'REACHED';

  @override
  String inDuration(String duration) {
    return 'In $duration';
  }

  @override
  String get errorStats => 'Could not load stats';

  @override
  String get errorLogs => 'Could not load logs';

  @override
  String get errorChart => 'Could not load chart';

  @override
  String couldNotSaveLog(String error) {
    return 'Could not save log: $error';
  }

  @override
  String unitsAvoidedToast(int count, String unit) {
    return '$count $unit avoided';
  }

  @override
  String get productCigarette => 'Cigarette';

  @override
  String get productVape => 'Vape';

  @override
  String get productPouch => 'Tobacco';

  @override
  String get productsCigarettes => 'Cigarettes';

  @override
  String get productsVape => 'Vape';

  @override
  String get productsPouches => 'Tobacco';

  @override
  String get unitSticks => 'sticks';

  @override
  String get unitPuffs => 'puffs';

  @override
  String get unitPouches => 'tobacco';

  @override
  String get milestone20mTitle => '20 minutes';

  @override
  String get milestone20mDesc => 'Heart rate and blood pressure drop to normal';

  @override
  String get milestone8hTitle => '8 hours';

  @override
  String get milestone8hDesc =>
      'Carbon monoxide level in blood drops to normal';

  @override
  String get milestone24hTitle => '24 hours';

  @override
  String get milestone24hDesc => 'Risk of heart attack begins to drop';

  @override
  String get milestone48hTitle => '48 hours';

  @override
  String get milestone48hDesc =>
      'Nerve endings start regrowing; smell and taste improve';

  @override
  String get milestone72hTitle => '72 hours';

  @override
  String get milestone72hDesc =>
      'Bronchial tubes relax; breathing becomes easier';

  @override
  String get milestone2wTitle => '2 weeks';

  @override
  String get milestone2wDesc => 'Circulation improves; walking becomes easier';

  @override
  String get milestone1mTitle => '1 month';

  @override
  String get milestone1mDesc =>
      'Lung function improves; coughing and shortness of breath decrease';

  @override
  String get milestone1yTitle => '1 year';

  @override
  String get milestone1yDesc =>
      'Risk of coronary heart disease is half that of a smoker';

  @override
  String get sosShort => 'SOS';

  @override
  String addOneProduct(String product) {
    return '+1 $product';
  }

  @override
  String get statsTitle => 'Stats';

  @override
  String get weeklyChart => 'Weekly Chart';

  @override
  String get completedLabel => 'Completed';

  @override
  String get inProgressLabel => 'In progress';

  @override
  String get lockedLabel => 'Locked';

  @override
  String get minsShort => 'mins';

  @override
  String get hrsShort => 'hrs';

  @override
  String daysCleanLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Days Clean',
      one: 'Day Clean',
    );
    return '$_temp0';
  }

  @override
  String get backLabel => 'Back';

  @override
  String get closeLabel => 'Close';

  @override
  String get nextLabel => 'Next';

  @override
  String get previousLabel => 'Previous';

  @override
  String get submitLabel => 'Submit';

  @override
  String get skipLabel => 'Skip';

  @override
  String get okLabel => 'OK';

  @override
  String get doneLabel => 'Done';

  @override
  String get skipToHome => 'Skip to Home';

  @override
  String get themeSystem => 'System';

  @override
  String get decreaseUnits => 'Decrease units';

  @override
  String get increaseUnits => 'Increase units';

  @override
  String get mitrMoreOptions => 'More options';

  @override
  String get mitrClearCrisis => 'Clear crisis alert';

  @override
  String get mitrOpenSos => 'Emergency SOS';

  @override
  String get sosReassurance =>
      'You are not alone. Help is available right now.';

  @override
  String get sosStrengthFooter =>
      'Seeking help is a sign of strength, not weakness.';

  @override
  String get sosEmergencyContactsTitle => 'Emergency Contacts';

  @override
  String get sosAddTrustedHint => 'Add someone you trust for one-tap calling.';

  @override
  String get sosAddContactButton => 'Add contact';

  @override
  String dialFallback(String number) {
    return 'Dial $number from your phone app.';
  }

  @override
  String get crisisModalTitle => 'You\'re Not Alone';

  @override
  String get crisisModalBody =>
      'Mitr detected that you might be in crisis. Please reach out right now — help is available 24/7.';

  @override
  String get crisisAddContactHint =>
      'Add a trusted contact so you can reach them with one tap.';

  @override
  String get crisisAddContactButton => 'Add Emergency Contact';

  @override
  String get nationalEmergency => 'National Emergency';

  @override
  String get nationalEmergencySub => 'Police / Ambulance / Fire';

  @override
  String get backToChat => 'Back to Chat';

  @override
  String get noCentresFound => 'No centres found';

  @override
  String get allStates => 'All';

  @override
  String get callButton => 'Call';

  @override
  String get directionsButton => 'Directions';

  @override
  String questionOf(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get scoreLabel => 'Score';

  @override
  String get whatThisMeans => 'What this means';

  @override
  String get assessmentDisclaimer =>
      'This is a self-screening tool, not a medical diagnosis. Please consult a healthcare professional or call SOS for guidance.';

  @override
  String get findCentres => 'Find Treatment Centres';

  @override
  String get cravingStrengthTitle => 'How strong is it right now?';

  @override
  String get cravingMild => 'Mild';

  @override
  String get cravingSevere => 'Severe';

  @override
  String get cravingTriggerTitle => 'What triggered it?';

  @override
  String get cravingMoodTitle => 'How are you feeling?';

  @override
  String cravingLoggedCount(int count) {
    return 'Cravings logged today: $count';
  }

  @override
  String get triggerStress => 'Stress';

  @override
  String get triggerBoredom => 'Boredom';

  @override
  String get triggerSadness => 'Sadness';

  @override
  String get triggerAnger => 'Anger';

  @override
  String get triggerSocial => 'Social';

  @override
  String get triggerAlcohol => 'Alcohol';

  @override
  String get triggerSmoke => 'Smoke';

  @override
  String get triggerHabit => 'Habit';

  @override
  String get moodVerySad => 'Very sad';

  @override
  String get moodSad => 'Sad';

  @override
  String get moodNeutral => 'Neutral';

  @override
  String get moodHappy => 'Good';

  @override
  String get moodVeryHappy => 'Very good';

  @override
  String get breatheIn => 'Breathe in…';

  @override
  String get breatheOut => 'Breathe out…';

  @override
  String get wellDone => 'Well done!';

  @override
  String get urgeSurfing => 'Urge surfing';

  @override
  String get urgeSurfingDesc =>
      'Ride the wave. Urges pass like a wave — they peak and fall. Stay with the breath; the urge will lose its grip.';

  @override
  String get breatheAgain => 'Breathe Again';

  @override
  String get stillStrugglingMitr => 'Still struggling? Talk to Mitr';

  @override
  String get riskFactors => 'Risk Factors';

  @override
  String riskScoreLabel(int percent) {
    return 'Risk Score: $percent%';
  }

  @override
  String get riskLowTitle => 'Your risk is low';

  @override
  String get riskLowSubtitle =>
      'Keep up the great work! Continue your daily check-ins and healthy habits.';

  @override
  String get tapForDetails => 'Tap to learn more about this risk factor';

  @override
  String get breathingShort => 'Breathing';

  @override
  String get assessmentShort => 'Assessment';

  @override
  String get unableToLoadRisk => 'Unable to load risk assessment';

  @override
  String get quoteOfDayTitle => 'Quote of the Day';

  @override
  String get cravingTrendTitle => 'Craving Trend';

  @override
  String get cravingTrendSubtitle => 'Average intensity · last 7 days';

  @override
  String get cravingTrendEmptyHint =>
      'Log a craving above to see your 7-day trend.';

  @override
  String cravingEntriesWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logs this week',
      one: '1 log this week',
      zero: 'No logs this week',
    );
    return '$_temp0';
  }

  @override
  String intakeStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get intakeAcceptChallengeContinue => 'Accept Challenge & Continue 💪';

  @override
  String get intakeAddictionQuestion => 'Which habits do you want to conquer?';

  @override
  String get intakeDurationQuestion =>
      'How long have you been dealing with this?';

  @override
  String get intakeDurationHint =>
      'Understanding your timeline helps us tune relapse risk nudges.';

  @override
  String get intakeHobbyQuestion =>
      'What healthy hobbies or habits do you like?';

  @override
  String get intakeChallengeTitle => '10 Push-ups Craving Crusher Challenge 💪';

  @override
  String get intakeChallengeBody =>
      'Whenever a craving strikes, drop and do 10 push-ups instead. Physical exertion floods your nervous system with natural endorphins, killing urges in under 60 seconds.';

  @override
  String get intakeChallengeAccept =>
      'I accept the 10 Push-ups Craving Crusher Challenge!';

  @override
  String get intakeAddictionSmoking => 'Smoking / Cigarettes';

  @override
  String get intakeAddictionVaping => 'Vaping / E-Cigarettes';

  @override
  String get intakeAddictionAlcohol => 'Alcohol / Drinking';

  @override
  String get intakeAddictionPhone => 'Phone / Screen Addiction';

  @override
  String get intakeAddictionGambling => 'Gambling / Betting';

  @override
  String get intakeAddictionOther => 'Other Substance';

  @override
  String get intakeDurationRecent => 'Less than 6 months';

  @override
  String get intakeDurationRecentSub => 'Recent habit';

  @override
  String get intakeDurationUnderYear => '6 - 12 months';

  @override
  String get intakeDurationUnderYearSub => 'Under a year';

  @override
  String get intakeDurationDeveloping => '1 - 3 years';

  @override
  String get intakeDurationDevelopingSub => 'Developing habit';

  @override
  String get intakeDurationLongTerm => 'More than 3 years';

  @override
  String get intakeDurationLongTermSub => 'Long-term pattern';

  @override
  String get intakeHobbyPushups => 'Push-ups & Fitness';

  @override
  String get intakeHobbyReading => 'Reading & Learning';

  @override
  String get intakeHobbyMusic => 'Music & Creative Arts';

  @override
  String get intakeHobbyMeditation => 'Meditation & Breathing';

  @override
  String get intakeHobbySports => 'Outdoor Sports';

  @override
  String get intakeAddictionHint =>
      'Select one or more habits or add your own.';

  @override
  String get intakeHobbyHint => 'Pick or add hobbies you enjoy instead.';

  @override
  String get intakeAddCustomAddiction => 'Add another habit...';

  @override
  String get intakeAddCustomHobby => 'Add a hobby...';

  @override
  String get intakeAddButton => 'Add';

  @override
  String intakeSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
      zero: 'None selected',
    );
    return '$_temp0';
  }

  @override
  String get actionPlanTitle => 'Action Plan';

  @override
  String get actionPlanSubtitle =>
      'Small, specific steps for today — and a plan for the moments that trip you up.';

  @override
  String get actionPlanGoals => 'Today\'s goals';

  @override
  String get actionPlanRules => 'If–then rules';

  @override
  String get actionPlanClinician => 'Clinician-supported plan';

  @override
  String get actionPlanMilestones => 'Milestones';

  @override
  String get actionPlanEmptyGoals =>
      'No goals yet. Add one small step you can finish today.';

  @override
  String get actionPlanEmptyRules =>
      'An if–then rule decides ahead of time what you will do when a trigger shows up.';

  @override
  String get actionPlanEmptyClinician =>
      'Nothing from a clinician yet. Add their instructions here so they stay in one place.';

  @override
  String get actionPlanEmptyMilestones => 'No milestones yet.';

  @override
  String get actionPlanAddGoal => 'Add a goal';

  @override
  String get actionPlanAddRule => 'Add a rule';

  @override
  String get actionPlanAddClinicianItem => 'Add plan item';

  @override
  String get actionPlanItemLabel => 'Step';

  @override
  String get planKindGoal => 'Goal';

  @override
  String get planKindMedication => 'Medication';

  @override
  String get planKindSession => 'Appointment';

  @override
  String get planKindFollowUp => 'Follow-up';

  @override
  String get actionPlanGoalHint => 'e.g. Walk for 10 minutes after dinner';

  @override
  String get actionPlanTriggerLabel => 'If…';

  @override
  String get actionPlanTriggerHint => 'e.g. I get bored after work';

  @override
  String get actionPlanResponseLabel => '…then I will';

  @override
  String get actionPlanResponseHint => 'e.g. Call a friend and step outside';

  @override
  String get actionPlanClinicianName => 'Clinician or centre (optional)';

  @override
  String get actionPlanDetailHint => 'Notes (optional)';

  @override
  String get actionPlanSave => 'Save';

  @override
  String actionPlanProgress(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get actionPlanMarkDone => 'Mark done';

  @override
  String get actionPlanMarkUndone => 'Move back to open';

  @override
  String get actionPlanDelete => 'Delete';

  @override
  String get actionPlanLinkedPledge => 'Your pledge';

  @override
  String get actionPlanNoPledge => 'Take the pledge to link it here.';

  @override
  String actionPlanPledgeDate(String date) {
    return 'Taken on $date';
  }

  @override
  String get actionPlanNonClinical =>
      'This plan records your own decisions. Your clinician\'s instructions always take priority, and this app does not give medical advice.';

  @override
  String get actionPlanAdded => 'Added to your action plan';

  @override
  String get actionPlanDeleted => 'Removed';

  @override
  String actionPlanTodayCount(int count) {
    return '$count open';
  }

  @override
  String get journalTitle => 'Journal';

  @override
  String get journalSubtitle =>
      'Mood check-ins and notes, stored on this phone only.';

  @override
  String get journalNewEntry => 'New entry';

  @override
  String get journalMoodToday => 'How are you feeling today?';

  @override
  String get journalTitleHint => 'Title (optional)';

  @override
  String get journalBodyHint => 'What happened? What helped?';

  @override
  String get journalTagsLabel => 'Tags';

  @override
  String get journalSave => 'Save entry';

  @override
  String get journalSaved => 'Entry saved';

  @override
  String get journalDeleted => 'Entry deleted';

  @override
  String get journalEmptyTitle => 'Nothing written yet';

  @override
  String get journalEmptyBody =>
      'One line a day is enough. Entries never leave this phone.';

  @override
  String get journalDeleteConfirm => 'Delete this entry?';

  @override
  String get journalTodayMood => 'Today\'s mood';

  @override
  String get journalCheckInCta => 'Log today\'s mood';

  @override
  String journalStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days in a row',
      one: '1 day in a row',
      zero: 'No check-ins yet',
    );
    return '$_temp0';
  }

  @override
  String get journalRecent => 'Recent entries';

  @override
  String get journalNoMoodYet => 'Not logged today';

  @override
  String get moodTrendTitle => 'Mood trend';

  @override
  String get moodTrendSubtitle => 'Last 30 days';

  @override
  String get insightsTitle => 'Weekly insight';

  @override
  String insightsMoodAvg(String score, int count) {
    return 'Your mood averaged $score out of 5 across $count check-ins.';
  }

  @override
  String get insightsMoodNone =>
      'No mood check-ins this week — even one starts a trend.';

  @override
  String insightsCravings(int count) {
    return 'You logged $count cravings this week.';
  }

  @override
  String get insightsCravingsNone => 'No cravings logged this week.';

  @override
  String insightsCoping(int count) {
    return 'You completed $count coping sessions.';
  }

  @override
  String insightsJournalDays(int count) {
    return 'You checked in on $count of the last 7 days.';
  }

  @override
  String get insightsSteady =>
      'Steady weeks like this are how recovery gets boring — in the best way.';

  @override
  String get insightsRough =>
      'A harder week is information, not failure. Pick one small action for tomorrow.';

  @override
  String get insightsWeekOf => 'This week';

  @override
  String insightsCompareUp(String score) {
    return 'Up from $score last week.';
  }

  @override
  String insightsCompareDown(String score) {
    return 'Down from $score last week.';
  }

  @override
  String get insightsCompareSame => 'About the same as last week.';

  @override
  String get chartDays7 => '7 days';

  @override
  String get chartDays30 => '30 days';

  @override
  String get chartUnitsTitle => 'Units avoided';

  @override
  String get chartMoodTitle => 'Mood';

  @override
  String get homeForYou => 'For you today';

  @override
  String get recRiskHighTitle => 'Your signals are elevated';

  @override
  String get recRiskHighBody =>
      'Two minutes of slow breathing now does more than a perfect plan later.';

  @override
  String get recRiskElevatedTitle => 'A rougher patch';

  @override
  String get recRiskElevatedBody =>
      'One small action from your plan is enough to change the next hour.';

  @override
  String recTriggerTitle(String trigger) {
    return 'Your trigger: $trigger';
  }

  @override
  String get recTriggerBody =>
      'You have logged this most often lately. Decide now what you will do when it shows up.';

  @override
  String get recAwarenessTitle => 'Ten minutes of reading';

  @override
  String get recAwarenessBody =>
      'Understanding how cravings work makes them easier to spot before they land.';

  @override
  String get recSupporterTitle => 'Supporting someone';

  @override
  String get recSupporterBody =>
      'A short script helps: what to say, what to avoid, and when to bring in a professional.';

  @override
  String get recRecoveryTitle => 'One choice at a time';

  @override
  String recRecoveryBody(int days) {
    return 'Day $days is built the same way as day one: one decision in front of you.';
  }

  @override
  String get recBreathe => 'Breathe for a minute';

  @override
  String get recOpenPlan => 'Open my action plan';

  @override
  String get recRead => 'Read something short';

  @override
  String get recJournal => 'Check in with my mood';

  @override
  String get recLogCraving => 'Log a craving';

  @override
  String get recCentres => 'Find a centre';

  @override
  String get crisisFindSupport => 'Find professional support';

  @override
  String get supportTitle => 'Support close by';

  @override
  String get supportBody =>
      'Saved contacts and de-addiction centres, reachable even offline.';

  @override
  String get communityForYou => 'For you';

  @override
  String get communityEveryone => 'Everyone';

  @override
  String get readerTab => 'Read';

  @override
  String get readerSmaller => 'Smaller text';

  @override
  String get readerLarger => 'Larger text';

  @override
  String get readerSummary => 'In short';

  @override
  String get readerPractice => 'Try this now';

  @override
  String get readerOfflineNote =>
      'Bundled with the app — readable with no network.';

  @override
  String get guidedSession => 'Guided session';

  @override
  String get guidedStart => 'Start session';

  @override
  String get guidedPause => 'Pause';

  @override
  String get guidedResume => 'Resume';

  @override
  String get guidedRestart => 'Restart';

  @override
  String get guidedComplete => 'Session complete';

  @override
  String get guidedOfflineNote => 'On-screen guidance, no download needed.';

  @override
  String guidedMinutes(int count) {
    return '$count min';
  }

  @override
  String get locatorSearchHint => 'Search state, city or centre';

  @override
  String get locatorTypeLabel => 'Facility type';

  @override
  String get locatorTypeGovernment => 'Government';

  @override
  String get locatorTypePrivate => 'Private';

  @override
  String get locatorTypeNgo => 'NGO';

  @override
  String get locatorTypeOther => 'Other';

  @override
  String get locatorTypeAll => 'All types';

  @override
  String locatorNoMaps(String address) {
    return 'No maps app found. Address: $address';
  }

  @override
  String get locatorVerified => 'Verified';

  @override
  String get locatorDirectory => 'Bundled listing';

  @override
  String get locatorNoMatch => 'No centres match that search';

  @override
  String get locatorNote =>
      'Listings ship inside the app. Call ahead to confirm timings and availability.';

  @override
  String locatorResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count centres',
      one: '1 centre',
      zero: 'No centres',
    );
    return '$_temp0';
  }

  @override
  String get settingsPrivacy => 'Privacy & lock';

  @override
  String get settingsPrivacyBody =>
      'Everything is stored on this phone. A PIN keeps the app closed if someone else picks it up.';

  @override
  String get settingsLockEnable => 'Require a PIN to open Soberly';

  @override
  String get settingsLockSetPin => 'Set a 4-digit PIN';

  @override
  String get settingsLockChangePin => 'Change PIN';

  @override
  String get settingsLockPinTitle => 'Choose a 4-digit PIN';

  @override
  String get settingsLockPinConfirm => 'Enter it again';

  @override
  String get settingsLockPinMismatch => 'The two PINs do not match';

  @override
  String get settingsLockPinInvalid => 'Use exactly 4 digits';

  @override
  String get settingsLockPinSaved => 'PIN saved';

  @override
  String get settingsLockOff => 'App lock turned off';

  @override
  String get settingsLockUnlockTitle => 'Soberly is locked';

  @override
  String get settingsLockUnlockBody => 'Enter your PIN to continue.';

  @override
  String get settingsLockWrongPin => 'Wrong PIN. Try again.';

  @override
  String get settingsLockUnlock => 'Unlock';

  @override
  String get settingsLockPinHint => 'PIN';

  @override
  String get settingsReminders => 'Reminders';

  @override
  String get settingsRemindersBody =>
      'Scheduled by this device. Nothing is sent to a server, and you can switch them off any time.';

  @override
  String get settingsReminderMood => 'Daily mood check-in';

  @override
  String get settingsReminderJournal => 'Evening journal nudge';

  @override
  String get settingsReminderTime => 'Time';

  @override
  String get settingsReminderDenied =>
      'Android blocked notifications — allow them in system settings.';

  @override
  String get settingsReminderSaved => 'Reminder updated';

  @override
  String get settingsWipeIncludes =>
      'Deleting removes journal entries, action plans, craving and tracker logs, saved content and trusted contacts from this phone.';

  @override
  String get copingHubTitle => 'Guided coping';

  @override
  String get copingHubSubtitle =>
      'Pick one. Each takes about a minute and works offline.';

  @override
  String get copingBreathingTitle => 'Slow breathing';

  @override
  String get copingBreathingDesc =>
      'Even breathing settles the body first; the mind usually follows.';

  @override
  String get copingGroundingTitle => '5-4-3-2-1 grounding';

  @override
  String get copingGroundingDesc =>
      'Name what you can see, touch and hear to step out of the urge.';

  @override
  String get copingDoneToday => 'Done today';

  @override
  String copingTimesToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times today',
      one: 'Once today',
      zero: 'Not yet today',
    );
    return '$_temp0';
  }

  @override
  String get copingStart => 'Start';

  @override
  String get groundingStep1 => 'Name 5 things you can see';

  @override
  String get groundingStep2 => 'Name 4 things you can touch';

  @override
  String get groundingStep3 => 'Name 3 things you can hear';

  @override
  String get groundingStep4 => 'Name 2 things you can smell';

  @override
  String get groundingStep5 => 'Name 1 thing you can taste';

  @override
  String get groundingDone => 'You are back in the room';

  @override
  String get groundingDoneBody =>
      'The urge may still be there — it is smaller than it was a minute ago.';

  @override
  String get groundingNext => 'Next';

  @override
  String get urgeSurfingTitle => 'Urge surfing';

  @override
  String get urgeSurfingIntro =>
      'Ride the wave instead of fighting it. Cravings rise, peak and fall.';

  @override
  String get tabJournal => 'Journal';

  @override
  String get pledgeAddedToPlan => 'Pledge saved and added to your action plan';

  @override
  String get menuLabel => 'Menu';

  @override
  String get drawerSectionReflect => 'Reflect & Plan';

  @override
  String get drawerSectionSupport => 'Support & Tools';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileSubtitle =>
      'Personal goals, reminders & privacy on this phone.';

  @override
  String get profileGoalTitle => 'Personal goal';

  @override
  String get profileGoalHint => 'e.g. Stay smoke-free for my family and health';

  @override
  String get profileTargetDays => 'Target days';

  @override
  String get profileGoalSaved => 'Goal saved';

  @override
  String get profileFocusHabits => 'Habits in focus';

  @override
  String get profileHealthyHobbies => 'Healthy hobbies';

  @override
  String get profileNotifications => 'Notification preferences';

  @override
  String get profilePrivacySecurity => 'Privacy & security';

  @override
  String get profileOfflineOnly =>
      'All your records stay strictly on this phone.';

  @override
  String get profilePinActive => 'App lock PIN active';

  @override
  String get profilePinOff => 'App lock off';

  @override
  String get profileDataManagement => 'Account & data management';

  @override
  String get profileManageInSettings => 'Manage in Settings';

  @override
  String get costBenefitTitle => 'Cost-Benefit Analysis';

  @override
  String get costBenefitSubtitle =>
      'Weigh what staying clean gives you against what slipping costs.';

  @override
  String get cbBenefitsClean => 'Benefits of staying clean';

  @override
  String get cbCostsUsing => 'Costs of using or slipping';

  @override
  String get cbWhatTempts => 'What pulls me back';

  @override
  String get cbHealthySwaps => 'Healthy swaps that work';

  @override
  String get cbAddPrompt => 'Add a point...';

  @override
  String get progressSectionTitle => 'Progress';

  @override
  String get progressBestStreak => 'Best streak';

  @override
  String get progressTotalDays => 'Total recovery days';

  @override
  String progressNextMilestone(int days) {
    return 'Next milestone: $days days';
  }

  @override
  String get progressTimeSaved => 'Time / life saved';

  @override
  String progressHoursValue(String hours) {
    return '$hours hrs';
  }

  @override
  String get progressTopTriggers => 'Trigger history (7 days)';

  @override
  String get progressNoTriggers => 'No triggers logged in the last 7 days';

  @override
  String get progressRecoveryToolkit => 'Recovery toolkit';

  @override
  String todayUrgesBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count urges logged today',
      one: '1 urge logged today',
      zero: '0 urges today',
    );
    return '$_temp0';
  }

  @override
  String get mascotStageCub => 'Bear cub';

  @override
  String get mascotStageYoung => 'Growing bear';

  @override
  String get mascotStageStrong => 'Strong bear';

  @override
  String get mascotGrowthTitle => 'Bear Growth Stages (Day 1 → Day 60)';

  @override
  String get mascotGrowthSubtitle =>
      'How the bear grows stronger as the addiction stays under control';

  @override
  String mascotDayLabel(int day) {
    return 'Day $day';
  }

  @override
  String get mascotMilestoneBaby => 'Baby Bear';

  @override
  String get mascotMilestoneTeen => 'Teen Bear';

  @override
  String get mascotMilestoneYoung => 'Young Bear';

  @override
  String get mascotMilestoneGrown => 'Grown Bear';

  @override
  String get mascotMilestoneFighting => 'Fighting Bear';

  @override
  String mascotSemanticLabel(String stage, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days clean',
      one: '1 day clean',
    );
    return 'Your Soberly bear companion ($stage), $_temp0';
  }

  @override
  String get filterArticles => 'Articles';

  @override
  String get readArticleLink => 'Read Full Article';

  @override
  String get listenAudioLink => 'Listen Guided Audio';

  @override
  String get watchVideoLink => 'Watch Video';

  @override
  String get openExternalNote =>
      'Opens verified health or educational resource in browser / player.';

  @override
  String get couldNotOpenLink =>
      'Could not open link right now. You can still use the offline summary below.';

  @override
  String get mitrIntentCraving => 'Craving';

  @override
  String get mitrIntentRelapse => 'Relapse / guilt';

  @override
  String get mitrIntentBoredom => 'Boredom';

  @override
  String get mitrIntentStress => 'Stress';

  @override
  String get mitrIntentMotivation => 'Motivation';

  @override
  String get mitrIntentCheckIn => 'Check-in';

  @override
  String get mitrIntentSleep => 'Sleep';

  @override
  String get mitrIntentLoneliness => 'Loneliness';

  @override
  String get mitrIntentAnger => 'Anger';

  @override
  String get mitrIntentFamily => 'Family';

  @override
  String get mitrIntentGeneral => 'General';

  @override
  String get settingsMitr => 'Mitr AI';

  @override
  String get settingsMitrBody =>
      'Mitr answers offline by default. You can add your own AI key for longer, free-form conversations. When online answers are on, the messages in this chat are sent to that provider; nothing else on this phone is.';

  @override
  String get settingsMitrEnable => 'Online answers';

  @override
  String get settingsMitrKeyMissing => 'No key added — Mitr stays offline.';

  @override
  String get settingsMitrKeyPresent => 'Key saved on this phone.';

  @override
  String get settingsMitrAddKey => 'Add key';

  @override
  String get settingsMitrChangeKey => 'Change key';

  @override
  String get settingsMitrRemoveKey => 'Remove key';

  @override
  String get settingsMitrKeyTitle => 'AI provider key';

  @override
  String get settingsMitrKeyLabel => 'API key';

  @override
  String get settingsMitrKeyHint => 'gsk_... or xai-...';

  @override
  String get settingsMitrKeyHelp =>
      'Paste a Groq (gsk_) or xAI (xai-) key. It is kept in this phone\'s secure storage and only used for requests to that provider.';

  @override
  String get settingsMitrSave => 'Save';

  @override
  String get settingsMitrSaved => 'Key saved. Online answers are ready.';

  @override
  String get settingsMitrRemoved => 'Key removed. Mitr is offline again.';

  @override
  String get settingsMitrEnableHint => 'Add a key first.';
}
