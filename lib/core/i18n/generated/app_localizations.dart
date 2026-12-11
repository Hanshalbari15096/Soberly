import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('hi'),
    Locale('en'),
    Locale('gu')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Soberly'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Your Path to Freedom'**
  String get appTagline;

  /// No description provided for @offlineChip.
  ///
  /// In en, this message translates to:
  /// **'Operating 100% Offline ✓'**
  String get offlineChip;

  /// No description provided for @onlineChip.
  ///
  /// In en, this message translates to:
  /// **'Online Mode Active'**
  String get onlineChip;

  /// No description provided for @langHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get langHindi;

  /// No description provided for @langEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEnglish;

  /// No description provided for @langGujarati.
  ///
  /// In en, this message translates to:
  /// **'ગુજરાતી'**
  String get langGujarati;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Language'**
  String get selectLanguage;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @personaTitle.
  ///
  /// In en, this message translates to:
  /// **'Who are you here for?'**
  String get personaTitle;

  /// No description provided for @personaRecovery.
  ///
  /// In en, this message translates to:
  /// **'For Myself'**
  String get personaRecovery;

  /// No description provided for @personaRecoverySub.
  ///
  /// In en, this message translates to:
  /// **'I want to recover, track my progress, and get daily support'**
  String get personaRecoverySub;

  /// No description provided for @personaAwareness.
  ///
  /// In en, this message translates to:
  /// **'To Learn & Understand'**
  String get personaAwareness;

  /// No description provided for @personaAwarenessSub.
  ///
  /// In en, this message translates to:
  /// **'I want information, self-assessment, and awareness'**
  String get personaAwarenessSub;

  /// No description provided for @personaSupporter.
  ///
  /// In en, this message translates to:
  /// **'To Help Someone Else'**
  String get personaSupporter;

  /// No description provided for @personaSupporterSub.
  ///
  /// In en, this message translates to:
  /// **'I want resources and guidance to support a friend or family member'**
  String get personaSupporterSub;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Privacy is Absolute'**
  String get privacyTitle;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'Soberly works completely offline. Your health data, craving logs, questionnaire answers, and chat conversations stay strictly on your phone. Nothing is uploaded to any server.'**
  String get privacyBody;

  /// No description provided for @privacyAcknowledge.
  ///
  /// In en, this message translates to:
  /// **'I agree with terms and conditions'**
  String get privacyAcknowledge;

  /// No description provided for @slideCompanionTitle.
  ///
  /// In en, this message translates to:
  /// **'All-in-One Recovery Companion'**
  String get slideCompanionTitle;

  /// No description provided for @slideCompanionBody.
  ///
  /// In en, this message translates to:
  /// **'Track your sobriety streak, money saved, cravings, and nicotine-free milestones — all in one place, completely offline.'**
  String get slideCompanionBody;

  /// No description provided for @slideWhoTitle.
  ///
  /// In en, this message translates to:
  /// **'WHO-Standard Self Assessment'**
  String get slideWhoTitle;

  /// No description provided for @slideWhoBody.
  ///
  /// In en, this message translates to:
  /// **'Take the ASSIST or AUDIT screening to understand your risk level. Get clear guidance on next steps — no diagnosis, just facts.'**
  String get slideWhoBody;

  /// No description provided for @slidePrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'Everything stays on your phone. No accounts, no cloud sync, no analytics. Your health data never leaves your device.'**
  String get slidePrivacyBody;

  /// No description provided for @slideMitrTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Companion \"Mitr\"'**
  String get slideMitrTitle;

  /// No description provided for @slideMitrBody.
  ///
  /// In en, this message translates to:
  /// **'Chat with Mitr for craving support, motivation, and coping strategies. Works offline with smart responses, gets smarter online.'**
  String get slideMitrBody;

  /// No description provided for @slideSosTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency Help in One Tap'**
  String get slideSosTitle;

  /// No description provided for @slideSosBody.
  ///
  /// In en, this message translates to:
  /// **'Persistent SOS button calls national helplines (1800-11-0031, 14416) instantly. Pre-load emergency contacts too.'**
  String get slideSosBody;

  /// No description provided for @privacyOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'100% Offline'**
  String get privacyOfflineTitle;

  /// No description provided for @privacyOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'The app works without internet. No data leaves your device.'**
  String get privacyOfflineBody;

  /// No description provided for @privacyNoAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'No Accounts'**
  String get privacyNoAccountsTitle;

  /// No description provided for @privacyNoAccountsBody.
  ///
  /// In en, this message translates to:
  /// **'No login, no email, no phone number required. Ever.'**
  String get privacyNoAccountsBody;

  /// No description provided for @privacyZeroAnalyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Zero Analytics'**
  String get privacyZeroAnalyticsTitle;

  /// No description provided for @privacyZeroAnalyticsBody.
  ///
  /// In en, this message translates to:
  /// **'No tracking, no crash reporting, no usage statistics.'**
  String get privacyZeroAnalyticsBody;

  /// No description provided for @privacyDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Anytime'**
  String get privacyDeleteTitle;

  /// No description provided for @privacyDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'One tap in Settings wipes all your data permanently.'**
  String get privacyDeleteBody;

  /// No description provided for @privacyStaysHeading.
  ///
  /// In en, this message translates to:
  /// **'What stays on your phone:'**
  String get privacyStaysHeading;

  /// No description provided for @privacyDataStreak.
  ///
  /// In en, this message translates to:
  /// **'Sobriety streak & money saved'**
  String get privacyDataStreak;

  /// No description provided for @privacyDataCravings.
  ///
  /// In en, this message translates to:
  /// **'Craving logs, triggers, moods'**
  String get privacyDataCravings;

  /// No description provided for @privacyDataWho.
  ///
  /// In en, this message translates to:
  /// **'WHO ASSIST/AUDIT answers'**
  String get privacyDataWho;

  /// No description provided for @privacyDataMitr.
  ///
  /// In en, this message translates to:
  /// **'Chat with Mitr (AI companion)'**
  String get privacyDataMitr;

  /// No description provided for @privacyDataPledge.
  ///
  /// In en, this message translates to:
  /// **'Pledge text & date'**
  String get privacyDataPledge;

  /// No description provided for @privacyDataPrefs.
  ///
  /// In en, this message translates to:
  /// **'Language & notification preferences'**
  String get privacyDataPrefs;

  /// No description provided for @privacyScrollHint.
  ///
  /// In en, this message translates to:
  /// **'Scroll to read all'**
  String get privacyScrollHint;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabTrackers.
  ///
  /// In en, this message translates to:
  /// **'Trackers'**
  String get tabTrackers;

  /// No description provided for @tabLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get tabLibrary;

  /// No description provided for @tabMitr.
  ///
  /// In en, this message translates to:
  /// **'Mitr AI'**
  String get tabMitr;

  /// No description provided for @mitrTitle.
  ///
  /// In en, this message translates to:
  /// **'Mitr AI'**
  String get mitrTitle;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGreetingEvening;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every day clean is a victory. You\'re doing great.'**
  String get homeSubtitle;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @dailyTip.
  ///
  /// In en, this message translates to:
  /// **'Quote of the Day'**
  String get dailyTip;

  /// No description provided for @dailyTipBody.
  ///
  /// In en, this message translates to:
  /// **'One day at a time, every clean choice builds the life you deserve.'**
  String get dailyTipBody;

  /// No description provided for @mitrTalkTitle.
  ///
  /// In en, this message translates to:
  /// **'Talk to Mitr'**
  String get mitrTalkTitle;

  /// No description provided for @mitrTalkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your AI companion for cravings, motivation & coping'**
  String get mitrTalkSubtitle;

  /// No description provided for @mitrIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Your AI companion for cravings, motivation & coping. Works offline — no judgment, just support.'**
  String get mitrIntroBody;

  /// No description provided for @mitrSuggestionCraving.
  ///
  /// In en, this message translates to:
  /// **'I have a craving'**
  String get mitrSuggestionCraving;

  /// No description provided for @mitrSuggestionMotivation.
  ///
  /// In en, this message translates to:
  /// **'I need motivation'**
  String get mitrSuggestionMotivation;

  /// No description provided for @mitrSuggestionCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Just checking in'**
  String get mitrSuggestionCheckIn;

  /// No description provided for @mitrSuggestionBoredom.
  ///
  /// In en, this message translates to:
  /// **'I\'m bored'**
  String get mitrSuggestionBoredom;

  /// No description provided for @mitrSuggestionStress.
  ///
  /// In en, this message translates to:
  /// **'Stress at work'**
  String get mitrSuggestionStress;

  /// No description provided for @mitrSuggestionSleep.
  ///
  /// In en, this message translates to:
  /// **'I can\'t sleep'**
  String get mitrSuggestionSleep;

  /// No description provided for @mitrSuggestionLonely.
  ///
  /// In en, this message translates to:
  /// **'I feel alone'**
  String get mitrSuggestionLonely;

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Day 0} =1{1 Day} other{{count} Days}}'**
  String streakDays(num count);

  /// No description provided for @streakClean.
  ///
  /// In en, this message translates to:
  /// **'Clean Streak'**
  String get streakClean;

  /// No description provided for @moneySaved.
  ///
  /// In en, this message translates to:
  /// **'₹{amount} Saved'**
  String moneySaved(Object amount);

  /// No description provided for @cigsAvoided.
  ///
  /// In en, this message translates to:
  /// **'{count} Cigs Avoided'**
  String cigsAvoided(Object count);

  /// No description provided for @moneySavedLabel.
  ///
  /// In en, this message translates to:
  /// **'Money Saved'**
  String get moneySavedLabel;

  /// No description provided for @cigsAvoidedLabel.
  ///
  /// In en, this message translates to:
  /// **'Cigarettes Avoided'**
  String get cigsAvoidedLabel;

  /// No description provided for @sosEmergencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency Support (24x7)'**
  String get sosEmergencyTitle;

  /// No description provided for @sosMosje.
  ///
  /// In en, this message translates to:
  /// **'National Drug De-addiction Helpline'**
  String get sosMosje;

  /// No description provided for @sosTeleManas.
  ///
  /// In en, this message translates to:
  /// **'Tele-MANAS Mental Health Helpline'**
  String get sosTeleManas;

  /// No description provided for @sosCallNow.
  ///
  /// In en, this message translates to:
  /// **'Call Now'**
  String get sosCallNow;

  /// No description provided for @pledgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Digital Pledge'**
  String get pledgeTitle;

  /// No description provided for @pledgeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Anonymous commitments. Share yours, inspire others.'**
  String get pledgeSubtitle;

  /// No description provided for @takePledge.
  ///
  /// In en, this message translates to:
  /// **'Take the Pledge'**
  String get takePledge;

  /// No description provided for @shareCertificate.
  ///
  /// In en, this message translates to:
  /// **'Share Certificate'**
  String get shareCertificate;

  /// No description provided for @certificateSaved.
  ///
  /// In en, this message translates to:
  /// **'Certificate saved! Tap Share to export to your gallery.'**
  String get certificateSaved;

  /// No description provided for @certificateSaveToDevice.
  ///
  /// In en, this message translates to:
  /// **'Save to Device'**
  String get certificateSaveToDevice;

  /// No description provided for @goToHomeLabel.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get goToHomeLabel;

  /// No description provided for @certificateFailedShare.
  ///
  /// In en, this message translates to:
  /// **'Failed to share: {error}'**
  String certificateFailedShare(String error);

  /// No description provided for @certificateFailedSave.
  ///
  /// In en, this message translates to:
  /// **'Failed to save: {error}'**
  String certificateFailedSave(String error);

  /// No description provided for @certificateShareText.
  ///
  /// In en, this message translates to:
  /// **'My Soberly Certificate'**
  String get certificateShareText;

  /// No description provided for @certificateShareSubject.
  ///
  /// In en, this message translates to:
  /// **'Soberly — My Drug-Free Pledge'**
  String get certificateShareSubject;

  /// No description provided for @pledgeAddedToWall.
  ///
  /// In en, this message translates to:
  /// **'Pledge added to the wall! 💪'**
  String get pledgeAddedToWall;

  /// No description provided for @addToWall.
  ///
  /// In en, this message translates to:
  /// **'Add to Wall'**
  String get addToWall;

  /// No description provided for @newPledgeHint.
  ///
  /// In en, this message translates to:
  /// **'I promise to...'**
  String get newPledgeHint;

  /// No description provided for @pledgeSuggestionsHeading.
  ///
  /// In en, this message translates to:
  /// **'Or start with one of these:'**
  String get pledgeSuggestionsHeading;

  /// No description provided for @pledgeSuggestionOneDay.
  ///
  /// In en, this message translates to:
  /// **'One day at a time'**
  String get pledgeSuggestionOneDay;

  /// No description provided for @pledgeSuggestionOneDayText.
  ///
  /// In en, this message translates to:
  /// **'One day at a time. I choose recovery today.'**
  String get pledgeSuggestionOneDayText;

  /// No description provided for @pledgeSuggestionRecovery.
  ///
  /// In en, this message translates to:
  /// **'I choose recovery'**
  String get pledgeSuggestionRecovery;

  /// No description provided for @pledgeSuggestionRecoveryText.
  ///
  /// In en, this message translates to:
  /// **'I choose recovery today and every day after.'**
  String get pledgeSuggestionRecoveryText;

  /// No description provided for @pledgeSuggestionFamily.
  ///
  /// In en, this message translates to:
  /// **'For my family'**
  String get pledgeSuggestionFamily;

  /// No description provided for @pledgeSuggestionFamilyText.
  ///
  /// In en, this message translates to:
  /// **'My family deserves the real me. Today I choose them.'**
  String get pledgeSuggestionFamilyText;

  /// No description provided for @pledgeSuggestionForgive.
  ///
  /// In en, this message translates to:
  /// **'I forgive myself'**
  String get pledgeSuggestionForgive;

  /// No description provided for @pledgeSuggestionForgiveText.
  ///
  /// In en, this message translates to:
  /// **'I forgive myself for yesterday. Today is a new chance.'**
  String get pledgeSuggestionForgiveText;

  /// No description provided for @wisdomUpvotes.
  ///
  /// In en, this message translates to:
  /// **'Upvotes'**
  String get wisdomUpvotes;

  /// No description provided for @wisdomCleanTime.
  ///
  /// In en, this message translates to:
  /// **'Clean Time'**
  String get wisdomCleanTime;

  /// No description provided for @shareStory.
  ///
  /// In en, this message translates to:
  /// **'Share Story'**
  String get shareStory;

  /// No description provided for @shareWisdomText.
  ///
  /// In en, this message translates to:
  /// **'{text}\n\n— {author}, {days} days clean\nShared from Soberly'**
  String shareWisdomText(String text, String author, int days);

  /// No description provided for @shareStoryText.
  ///
  /// In en, this message translates to:
  /// **'{title}\n\n{content}\n\n— Shared from Soberly'**
  String shareStoryText(String title, String content);

  /// No description provided for @logCraving.
  ///
  /// In en, this message translates to:
  /// **'Log Craving'**
  String get logCraving;

  /// No description provided for @cravingsToday.
  ///
  /// In en, this message translates to:
  /// **'Cravings Today'**
  String get cravingsToday;

  /// No description provided for @copingExercise.
  ///
  /// In en, this message translates to:
  /// **'60-sec Breathing'**
  String get copingExercise;

  /// No description provided for @whoAssessTitle.
  ///
  /// In en, this message translates to:
  /// **'WHO Standard Self-Assessment'**
  String get whoAssessTitle;

  /// No description provided for @whoAssistDesc.
  ///
  /// In en, this message translates to:
  /// **'ASSIST: Comprehensive substance involvement screening'**
  String get whoAssistDesc;

  /// No description provided for @whoAuditDesc.
  ///
  /// In en, this message translates to:
  /// **'AUDIT: Alcohol use disorders screening'**
  String get whoAuditDesc;

  /// No description provided for @startAssessment.
  ///
  /// In en, this message translates to:
  /// **'Start Assessment'**
  String get startAssessment;

  /// No description provided for @centresTitle.
  ///
  /// In en, this message translates to:
  /// **'Treatment Centres'**
  String get centresTitle;

  /// No description provided for @centresSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Verified government & NGO de-addiction facilities'**
  String get centresSubtitle;

  /// No description provided for @filterState.
  ///
  /// In en, this message translates to:
  /// **'Filter by State'**
  String get filterState;

  /// No description provided for @communityTitle.
  ///
  /// In en, this message translates to:
  /// **'Community Stories'**
  String get communityTitle;

  /// No description provided for @communityPledgeWall.
  ///
  /// In en, this message translates to:
  /// **'Anonymous Pledge Wall'**
  String get communityPledgeWall;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @settingsEmergencyContacts.
  ///
  /// In en, this message translates to:
  /// **'Emergency Contacts'**
  String get settingsEmergencyContacts;

  /// No description provided for @settingsEmergencyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No contacts yet. Add someone you trust.'**
  String get settingsEmergencyEmpty;

  /// No description provided for @settingsAddContact.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get settingsAddContact;

  /// No description provided for @contactName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get contactName;

  /// No description provided for @contactPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get contactPhone;

  /// No description provided for @contactAdded.
  ///
  /// In en, this message translates to:
  /// **'Emergency contact added'**
  String get contactAdded;

  /// No description provided for @settingsData.
  ///
  /// In en, this message translates to:
  /// **'Your Data'**
  String get settingsData;

  /// No description provided for @settingsDataBody.
  ///
  /// In en, this message translates to:
  /// **'Everything you enter stays on this phone. Soberly has no servers to upload to.'**
  String get settingsDataBody;

  /// No description provided for @settingsDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all data'**
  String get settingsDeleteAll;

  /// No description provided for @settingsDeleteAllBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your pledge, trackers, cravings, assessments and chats from this phone. It cannot be undone.'**
  String get settingsDeleteAllBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String settingsVersion(Object version);

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @settingsContactRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get settingsContactRemove;

  /// No description provided for @streakTableTitle.
  ///
  /// In en, this message translates to:
  /// **'Last 3 months'**
  String get streakTableTitle;

  /// No description provided for @streakLegendClean.
  ///
  /// In en, this message translates to:
  /// **'No smoke'**
  String get streakLegendClean;

  /// No description provided for @streakLegendSmoke.
  ///
  /// In en, this message translates to:
  /// **'Smoked'**
  String get streakLegendSmoke;

  /// No description provided for @streakTableHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a recent day to mark it. Green means you stayed clean.'**
  String get streakTableHint;

  /// No description provided for @streakMarkWindow.
  ///
  /// In en, this message translates to:
  /// **'You can mark today or the last 7 days.'**
  String get streakMarkWindow;

  /// No description provided for @streakMarkedSmoke.
  ///
  /// In en, this message translates to:
  /// **'Marked as a smoking day.'**
  String get streakMarkedSmoke;

  /// No description provided for @streakMarkedClean.
  ///
  /// In en, this message translates to:
  /// **'Marked as a clean day.'**
  String get streakMarkedClean;

  /// No description provided for @homeDaysClean.
  ///
  /// In en, this message translates to:
  /// **'Days Clean'**
  String get homeDaysClean;

  /// No description provided for @homeStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get homeStreakLabel;

  /// No description provided for @homeManageTitle.
  ///
  /// In en, this message translates to:
  /// **'Care & Support'**
  String get homeManageTitle;

  /// No description provided for @riskCheck.
  ///
  /// In en, this message translates to:
  /// **'Relapse Risk'**
  String get riskCheck;

  /// No description provided for @dayOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Journey'**
  String get dayOneTitle;

  /// No description provided for @dayOneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Watch the fog lift as your streak grows.'**
  String get dayOneSubtitle;

  /// No description provided for @pushupTitle.
  ///
  /// In en, this message translates to:
  /// **'10 Push-ups'**
  String get pushupTitle;

  /// No description provided for @pushupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A 60-second craving crusher. {count} done today.'**
  String pushupSubtitle(int count);

  /// No description provided for @pushupCta.
  ///
  /// In en, this message translates to:
  /// **'Do 10 now'**
  String get pushupCta;

  /// No description provided for @pushupDone.
  ///
  /// In en, this message translates to:
  /// **'Nice. {count} push-ups today.'**
  String pushupDone(int count);

  /// No description provided for @pressBackToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get pressBackToExit;

  /// No description provided for @communityScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get communityScreenTitle;

  /// No description provided for @communityTabStories.
  ///
  /// In en, this message translates to:
  /// **'Stories'**
  String get communityTabStories;

  /// No description provided for @communityTabWisdom.
  ///
  /// In en, this message translates to:
  /// **'Peer Wisdom'**
  String get communityTabWisdom;

  /// No description provided for @communityTabPledges.
  ///
  /// In en, this message translates to:
  /// **'Pledge Wall'**
  String get communityTabPledges;

  /// No description provided for @communityStoriesHeading.
  ///
  /// In en, this message translates to:
  /// **'Recovery Journey Stories'**
  String get communityStoriesHeading;

  /// No description provided for @communityStoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Real stories from people walking the path. You are not alone.'**
  String get communityStoriesSubtitle;

  /// No description provided for @wisdomHeading.
  ///
  /// In en, this message translates to:
  /// **'Peer Wisdom'**
  String get wisdomHeading;

  /// No description provided for @wisdomSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bite-sized insights from the community. Tap to read more.'**
  String get wisdomSubtitle;

  /// No description provided for @pledgeHeading.
  ///
  /// In en, this message translates to:
  /// **'Anonymous Pledge Wall'**
  String get pledgeHeading;

  /// No description provided for @addPledge.
  ///
  /// In en, this message translates to:
  /// **'Add Pledge'**
  String get addPledge;

  /// No description provided for @readMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min read'**
  String readMinutes(int count);

  /// No description provided for @allStories.
  ///
  /// In en, this message translates to:
  /// **'All stories'**
  String get allStories;

  /// No description provided for @allTopics.
  ///
  /// In en, this message translates to:
  /// **'All topics'**
  String get allTopics;

  /// No description provided for @emptyStoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'No stories yet'**
  String get emptyStoriesTitle;

  /// No description provided for @emptyStoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Be the first to share your journey.'**
  String get emptyStoriesSubtitle;

  /// No description provided for @emptyWisdomTitle.
  ///
  /// In en, this message translates to:
  /// **'No wisdom yet'**
  String get emptyWisdomTitle;

  /// No description provided for @emptyWisdomSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Wisdom shared by the community will appear here.'**
  String get emptyWisdomSubtitle;

  /// No description provided for @emptyPledgesTitle.
  ///
  /// In en, this message translates to:
  /// **'No pledges yet'**
  String get emptyPledgesTitle;

  /// No description provided for @emptyPledgesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Be the first to make a commitment.'**
  String get emptyPledgesSubtitle;

  /// No description provided for @loadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Unable to load'**
  String get loadErrorTitle;

  /// No description provided for @loadErrorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please try again in a moment.'**
  String get loadErrorSubtitle;

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline Library'**
  String get libraryTitle;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get filterAudio;

  /// No description provided for @filterVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get filterVideo;

  /// No description provided for @downloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloaded;

  /// No description provided for @saveOffline.
  ///
  /// In en, this message translates to:
  /// **'Save offline'**
  String get saveOffline;

  /// No description provided for @savedOffline.
  ///
  /// In en, this message translates to:
  /// **'Saved for offline use.'**
  String get savedOffline;

  /// No description provided for @libraryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get libraryEmptyTitle;

  /// No description provided for @libraryEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bundled guides and audio appear here.'**
  String get libraryEmptySubtitle;

  /// No description provided for @libraryOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'This resource is bundled with the app, so it works without a connection.'**
  String get libraryOfflineBody;

  /// No description provided for @shareLabel.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareLabel;

  /// No description provided for @playLabel.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get playLabel;

  /// No description provided for @mitrTypeMessage.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get mitrTypeMessage;

  /// No description provided for @mitrSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get mitrSend;

  /// No description provided for @mitrThinking.
  ///
  /// In en, this message translates to:
  /// **'Mitr is thinking'**
  String get mitrThinking;

  /// No description provided for @mitrStatusOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline companion'**
  String get mitrStatusOffline;

  /// No description provided for @mitrStatusOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get mitrStatusOnline;

  /// No description provided for @crisisDetected.
  ///
  /// In en, this message translates to:
  /// **'Crisis detected'**
  String get crisisDetected;

  /// No description provided for @crisisInlineBody.
  ///
  /// In en, this message translates to:
  /// **'Mitr detected concerning language. You\'re not alone — help is here.'**
  String get crisisInlineBody;

  /// No description provided for @crisisSupport.
  ///
  /// In en, this message translates to:
  /// **'Crisis support'**
  String get crisisSupport;

  /// No description provided for @mitrSuggestionHeading.
  ///
  /// In en, this message translates to:
  /// **'Try one of these'**
  String get mitrSuggestionHeading;

  /// No description provided for @trackerRecovery.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get trackerRecovery;

  /// No description provided for @trackerNicotine.
  ///
  /// In en, this message translates to:
  /// **'Nicotine'**
  String get trackerNicotine;

  /// No description provided for @trackerToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get trackerToday;

  /// No description provided for @trackerWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get trackerWeek;

  /// No description provided for @trackerHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get trackerHealth;

  /// No description provided for @quickAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Add'**
  String get quickAddTitle;

  /// No description provided for @quickAddHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to log 1 {unit} avoided'**
  String quickAddHint(String unit);

  /// No description provided for @quickAddProduct.
  ///
  /// In en, this message translates to:
  /// **'Quick Add ({product})'**
  String quickAddProduct(String product);

  /// No description provided for @avoidedToday.
  ///
  /// In en, this message translates to:
  /// **'Avoided Today'**
  String get avoidedToday;

  /// No description provided for @savedToday.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedToday;

  /// No description provided for @logProduct.
  ///
  /// In en, this message translates to:
  /// **'Log {product}'**
  String logProduct(String product);

  /// No description provided for @productLabel.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get productLabel;

  /// No description provided for @unitsLabel.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get unitsLabel;

  /// No description provided for @logAction.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get logAction;

  /// No description provided for @todaysLogs.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Logs'**
  String get todaysLogs;

  /// No description provided for @noLogsToday.
  ///
  /// In en, this message translates to:
  /// **'No logs yet today'**
  String get noLogsToday;

  /// No description provided for @noLogsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap Add to add your first entry'**
  String get noLogsHint;

  /// No description provided for @totalAvoided.
  ///
  /// In en, this message translates to:
  /// **'Total Avoided'**
  String get totalAvoided;

  /// No description provided for @entriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get entriesLabel;

  /// No description provided for @weeklyTrend.
  ///
  /// In en, this message translates to:
  /// **'Weekly Trend'**
  String get weeklyTrend;

  /// No description provided for @byProduct.
  ///
  /// In en, this message translates to:
  /// **'By Product'**
  String get byProduct;

  /// No description provided for @yourRecovery.
  ///
  /// In en, this message translates to:
  /// **'Your Recovery'**
  String get yourRecovery;

  /// No description provided for @healthProgress.
  ///
  /// In en, this message translates to:
  /// **'Recovery progress'**
  String get healthProgress;

  /// No description provided for @daysSmokeFree.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day smoke-free} other{{count} days smoke-free}}'**
  String daysSmokeFree(int count);

  /// No description provided for @nextMilestone.
  ///
  /// In en, this message translates to:
  /// **'Next: {title}'**
  String nextMilestone(String title);

  /// No description provided for @milestones.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get milestones;

  /// No description provided for @whoTimelineNote.
  ///
  /// In en, this message translates to:
  /// **'Based on WHO tobacco quit timeline'**
  String get whoTimelineNote;

  /// No description provided for @reachedBadge.
  ///
  /// In en, this message translates to:
  /// **'REACHED'**
  String get reachedBadge;

  /// No description provided for @inDuration.
  ///
  /// In en, this message translates to:
  /// **'In {duration}'**
  String inDuration(String duration);

  /// No description provided for @errorStats.
  ///
  /// In en, this message translates to:
  /// **'Could not load stats'**
  String get errorStats;

  /// No description provided for @errorLogs.
  ///
  /// In en, this message translates to:
  /// **'Could not load logs'**
  String get errorLogs;

  /// No description provided for @errorChart.
  ///
  /// In en, this message translates to:
  /// **'Could not load chart'**
  String get errorChart;

  /// No description provided for @couldNotSaveLog.
  ///
  /// In en, this message translates to:
  /// **'Could not save log: {error}'**
  String couldNotSaveLog(String error);

  /// No description provided for @unitsAvoidedToast.
  ///
  /// In en, this message translates to:
  /// **'{count} {unit} avoided'**
  String unitsAvoidedToast(int count, String unit);

  /// No description provided for @productCigarette.
  ///
  /// In en, this message translates to:
  /// **'Cigarette'**
  String get productCigarette;

  /// No description provided for @productVape.
  ///
  /// In en, this message translates to:
  /// **'Vape'**
  String get productVape;

  /// No description provided for @productPouch.
  ///
  /// In en, this message translates to:
  /// **'Tobacco'**
  String get productPouch;

  /// No description provided for @productsCigarettes.
  ///
  /// In en, this message translates to:
  /// **'Cigarettes'**
  String get productsCigarettes;

  /// No description provided for @productsVape.
  ///
  /// In en, this message translates to:
  /// **'Vape'**
  String get productsVape;

  /// No description provided for @productsPouches.
  ///
  /// In en, this message translates to:
  /// **'Tobacco'**
  String get productsPouches;

  /// No description provided for @unitSticks.
  ///
  /// In en, this message translates to:
  /// **'sticks'**
  String get unitSticks;

  /// No description provided for @unitPuffs.
  ///
  /// In en, this message translates to:
  /// **'puffs'**
  String get unitPuffs;

  /// No description provided for @unitPouches.
  ///
  /// In en, this message translates to:
  /// **'tobacco'**
  String get unitPouches;

  /// No description provided for @milestone20mTitle.
  ///
  /// In en, this message translates to:
  /// **'20 minutes'**
  String get milestone20mTitle;

  /// No description provided for @milestone20mDesc.
  ///
  /// In en, this message translates to:
  /// **'Heart rate and blood pressure drop to normal'**
  String get milestone20mDesc;

  /// No description provided for @milestone8hTitle.
  ///
  /// In en, this message translates to:
  /// **'8 hours'**
  String get milestone8hTitle;

  /// No description provided for @milestone8hDesc.
  ///
  /// In en, this message translates to:
  /// **'Carbon monoxide level in blood drops to normal'**
  String get milestone8hDesc;

  /// No description provided for @milestone24hTitle.
  ///
  /// In en, this message translates to:
  /// **'24 hours'**
  String get milestone24hTitle;

  /// No description provided for @milestone24hDesc.
  ///
  /// In en, this message translates to:
  /// **'Risk of heart attack begins to drop'**
  String get milestone24hDesc;

  /// No description provided for @milestone48hTitle.
  ///
  /// In en, this message translates to:
  /// **'48 hours'**
  String get milestone48hTitle;

  /// No description provided for @milestone48hDesc.
  ///
  /// In en, this message translates to:
  /// **'Nerve endings start regrowing; smell and taste improve'**
  String get milestone48hDesc;

  /// No description provided for @milestone72hTitle.
  ///
  /// In en, this message translates to:
  /// **'72 hours'**
  String get milestone72hTitle;

  /// No description provided for @milestone72hDesc.
  ///
  /// In en, this message translates to:
  /// **'Bronchial tubes relax; breathing becomes easier'**
  String get milestone72hDesc;

  /// No description provided for @milestone2wTitle.
  ///
  /// In en, this message translates to:
  /// **'2 weeks'**
  String get milestone2wTitle;

  /// No description provided for @milestone2wDesc.
  ///
  /// In en, this message translates to:
  /// **'Circulation improves; walking becomes easier'**
  String get milestone2wDesc;

  /// No description provided for @milestone1mTitle.
  ///
  /// In en, this message translates to:
  /// **'1 month'**
  String get milestone1mTitle;

  /// No description provided for @milestone1mDesc.
  ///
  /// In en, this message translates to:
  /// **'Lung function improves; coughing and shortness of breath decrease'**
  String get milestone1mDesc;

  /// No description provided for @milestone1yTitle.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get milestone1yTitle;

  /// No description provided for @milestone1yDesc.
  ///
  /// In en, this message translates to:
  /// **'Risk of coronary heart disease is half that of a smoker'**
  String get milestone1yDesc;

  /// No description provided for @sosShort.
  ///
  /// In en, this message translates to:
  /// **'SOS'**
  String get sosShort;

  /// No description provided for @addOneProduct.
  ///
  /// In en, this message translates to:
  /// **'+1 {product}'**
  String addOneProduct(String product);

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get statsTitle;

  /// No description provided for @weeklyChart.
  ///
  /// In en, this message translates to:
  /// **'Weekly Chart'**
  String get weeklyChart;

  /// No description provided for @completedLabel.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedLabel;

  /// No description provided for @inProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get inProgressLabel;

  /// No description provided for @lockedLabel.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get lockedLabel;

  /// No description provided for @minsShort.
  ///
  /// In en, this message translates to:
  /// **'mins'**
  String get minsShort;

  /// No description provided for @hrsShort.
  ///
  /// In en, this message translates to:
  /// **'hrs'**
  String get hrsShort;

  /// No description provided for @daysCleanLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Day Clean} other{Days Clean}}'**
  String daysCleanLabel(int count);

  /// No description provided for @backLabel.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backLabel;

  /// No description provided for @closeLabel.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeLabel;

  /// No description provided for @nextLabel.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextLabel;

  /// No description provided for @previousLabel.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previousLabel;

  /// No description provided for @submitLabel.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitLabel;

  /// No description provided for @skipLabel.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipLabel;

  /// No description provided for @okLabel.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get okLabel;

  /// No description provided for @doneLabel.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneLabel;

  /// No description provided for @skipToHome.
  ///
  /// In en, this message translates to:
  /// **'Skip to Home'**
  String get skipToHome;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @decreaseUnits.
  ///
  /// In en, this message translates to:
  /// **'Decrease units'**
  String get decreaseUnits;

  /// No description provided for @increaseUnits.
  ///
  /// In en, this message translates to:
  /// **'Increase units'**
  String get increaseUnits;

  /// No description provided for @mitrMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get mitrMoreOptions;

  /// No description provided for @mitrClearCrisis.
  ///
  /// In en, this message translates to:
  /// **'Clear crisis alert'**
  String get mitrClearCrisis;

  /// No description provided for @mitrOpenSos.
  ///
  /// In en, this message translates to:
  /// **'Emergency SOS'**
  String get mitrOpenSos;

  /// No description provided for @sosReassurance.
  ///
  /// In en, this message translates to:
  /// **'You are not alone. Help is available right now.'**
  String get sosReassurance;

  /// No description provided for @sosStrengthFooter.
  ///
  /// In en, this message translates to:
  /// **'Seeking help is a sign of strength, not weakness.'**
  String get sosStrengthFooter;

  /// No description provided for @sosEmergencyContactsTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency Contacts'**
  String get sosEmergencyContactsTitle;

  /// No description provided for @sosAddTrustedHint.
  ///
  /// In en, this message translates to:
  /// **'Add someone you trust for one-tap calling.'**
  String get sosAddTrustedHint;

  /// No description provided for @sosAddContactButton.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get sosAddContactButton;

  /// No description provided for @dialFallback.
  ///
  /// In en, this message translates to:
  /// **'Dial {number} from your phone app.'**
  String dialFallback(String number);

  /// No description provided for @crisisModalTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re Not Alone'**
  String get crisisModalTitle;

  /// No description provided for @crisisModalBody.
  ///
  /// In en, this message translates to:
  /// **'Mitr detected that you might be in crisis. Please reach out right now — help is available 24/7.'**
  String get crisisModalBody;

  /// No description provided for @crisisAddContactHint.
  ///
  /// In en, this message translates to:
  /// **'Add a trusted contact so you can reach them with one tap.'**
  String get crisisAddContactHint;

  /// No description provided for @crisisAddContactButton.
  ///
  /// In en, this message translates to:
  /// **'Add Emergency Contact'**
  String get crisisAddContactButton;

  /// No description provided for @nationalEmergency.
  ///
  /// In en, this message translates to:
  /// **'National Emergency'**
  String get nationalEmergency;

  /// No description provided for @nationalEmergencySub.
  ///
  /// In en, this message translates to:
  /// **'Police / Ambulance / Fire'**
  String get nationalEmergencySub;

  /// No description provided for @backToChat.
  ///
  /// In en, this message translates to:
  /// **'Back to Chat'**
  String get backToChat;

  /// No description provided for @noCentresFound.
  ///
  /// In en, this message translates to:
  /// **'No centres found'**
  String get noCentresFound;

  /// No description provided for @allStates.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allStates;

  /// No description provided for @callButton.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get callButton;

  /// No description provided for @directionsButton.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get directionsButton;

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String questionOf(int current, int total);

  /// No description provided for @scoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get scoreLabel;

  /// No description provided for @whatThisMeans.
  ///
  /// In en, this message translates to:
  /// **'What this means'**
  String get whatThisMeans;

  /// No description provided for @assessmentDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is a self-screening tool, not a medical diagnosis. Please consult a healthcare professional or call SOS for guidance.'**
  String get assessmentDisclaimer;

  /// No description provided for @findCentres.
  ///
  /// In en, this message translates to:
  /// **'Find Treatment Centres'**
  String get findCentres;

  /// No description provided for @cravingStrengthTitle.
  ///
  /// In en, this message translates to:
  /// **'How strong is it right now?'**
  String get cravingStrengthTitle;

  /// No description provided for @cravingMild.
  ///
  /// In en, this message translates to:
  /// **'Mild'**
  String get cravingMild;

  /// No description provided for @cravingSevere.
  ///
  /// In en, this message translates to:
  /// **'Severe'**
  String get cravingSevere;

  /// No description provided for @cravingTriggerTitle.
  ///
  /// In en, this message translates to:
  /// **'What triggered it?'**
  String get cravingTriggerTitle;

  /// No description provided for @cravingMoodTitle.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling?'**
  String get cravingMoodTitle;

  /// No description provided for @cravingLoggedCount.
  ///
  /// In en, this message translates to:
  /// **'Cravings logged today: {count}'**
  String cravingLoggedCount(int count);

  /// No description provided for @triggerStress.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get triggerStress;

  /// No description provided for @triggerBoredom.
  ///
  /// In en, this message translates to:
  /// **'Boredom'**
  String get triggerBoredom;

  /// No description provided for @triggerSadness.
  ///
  /// In en, this message translates to:
  /// **'Sadness'**
  String get triggerSadness;

  /// No description provided for @triggerAnger.
  ///
  /// In en, this message translates to:
  /// **'Anger'**
  String get triggerAnger;

  /// No description provided for @triggerSocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get triggerSocial;

  /// No description provided for @triggerAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get triggerAlcohol;

  /// No description provided for @triggerSmoke.
  ///
  /// In en, this message translates to:
  /// **'Smoke'**
  String get triggerSmoke;

  /// No description provided for @triggerHabit.
  ///
  /// In en, this message translates to:
  /// **'Habit'**
  String get triggerHabit;

  /// No description provided for @moodVerySad.
  ///
  /// In en, this message translates to:
  /// **'Very sad'**
  String get moodVerySad;

  /// No description provided for @moodSad.
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get moodSad;

  /// No description provided for @moodNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get moodNeutral;

  /// No description provided for @moodHappy.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get moodHappy;

  /// No description provided for @moodVeryHappy.
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get moodVeryHappy;

  /// No description provided for @breatheIn.
  ///
  /// In en, this message translates to:
  /// **'Breathe in…'**
  String get breatheIn;

  /// No description provided for @breatheOut.
  ///
  /// In en, this message translates to:
  /// **'Breathe out…'**
  String get breatheOut;

  /// No description provided for @wellDone.
  ///
  /// In en, this message translates to:
  /// **'Well done!'**
  String get wellDone;

  /// No description provided for @urgeSurfing.
  ///
  /// In en, this message translates to:
  /// **'Urge surfing'**
  String get urgeSurfing;

  /// No description provided for @urgeSurfingDesc.
  ///
  /// In en, this message translates to:
  /// **'Ride the wave. Urges pass like a wave — they peak and fall. Stay with the breath; the urge will lose its grip.'**
  String get urgeSurfingDesc;

  /// No description provided for @breatheAgain.
  ///
  /// In en, this message translates to:
  /// **'Breathe Again'**
  String get breatheAgain;

  /// No description provided for @stillStrugglingMitr.
  ///
  /// In en, this message translates to:
  /// **'Still struggling? Talk to Mitr'**
  String get stillStrugglingMitr;

  /// No description provided for @riskFactors.
  ///
  /// In en, this message translates to:
  /// **'Risk Factors'**
  String get riskFactors;

  /// No description provided for @riskScoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Risk Score: {percent}%'**
  String riskScoreLabel(int percent);

  /// No description provided for @riskLowTitle.
  ///
  /// In en, this message translates to:
  /// **'Your risk is low'**
  String get riskLowTitle;

  /// No description provided for @riskLowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep up the great work! Continue your daily check-ins and healthy habits.'**
  String get riskLowSubtitle;

  /// No description provided for @tapForDetails.
  ///
  /// In en, this message translates to:
  /// **'Tap to learn more about this risk factor'**
  String get tapForDetails;

  /// No description provided for @breathingShort.
  ///
  /// In en, this message translates to:
  /// **'Breathing'**
  String get breathingShort;

  /// No description provided for @assessmentShort.
  ///
  /// In en, this message translates to:
  /// **'Assessment'**
  String get assessmentShort;

  /// No description provided for @unableToLoadRisk.
  ///
  /// In en, this message translates to:
  /// **'Unable to load risk assessment'**
  String get unableToLoadRisk;

  /// No description provided for @quoteOfDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Quote of the Day'**
  String get quoteOfDayTitle;

  /// No description provided for @cravingTrendTitle.
  ///
  /// In en, this message translates to:
  /// **'Craving Trend'**
  String get cravingTrendTitle;

  /// No description provided for @cravingTrendSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Average intensity · last 7 days'**
  String get cravingTrendSubtitle;

  /// No description provided for @cravingTrendEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Log a craving above to see your 7-day trend.'**
  String get cravingTrendEmptyHint;

  /// No description provided for @cravingEntriesWeek.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No logs this week} =1{1 log this week} other{{count} logs this week}}'**
  String cravingEntriesWeek(int count);

  /// No description provided for @intakeStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String intakeStepOf(int current, int total);

  /// No description provided for @intakeAcceptChallengeContinue.
  ///
  /// In en, this message translates to:
  /// **'Accept Challenge & Continue 💪'**
  String get intakeAcceptChallengeContinue;

  /// No description provided for @intakeAddictionQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which habits do you want to conquer?'**
  String get intakeAddictionQuestion;

  /// No description provided for @intakeDurationQuestion.
  ///
  /// In en, this message translates to:
  /// **'How long have you been dealing with this?'**
  String get intakeDurationQuestion;

  /// No description provided for @intakeDurationHint.
  ///
  /// In en, this message translates to:
  /// **'Understanding your timeline helps us tune relapse risk nudges.'**
  String get intakeDurationHint;

  /// No description provided for @intakeHobbyQuestion.
  ///
  /// In en, this message translates to:
  /// **'What healthy hobbies or habits do you like?'**
  String get intakeHobbyQuestion;

  /// No description provided for @intakeChallengeTitle.
  ///
  /// In en, this message translates to:
  /// **'10 Push-ups Craving Crusher Challenge 💪'**
  String get intakeChallengeTitle;

  /// No description provided for @intakeChallengeBody.
  ///
  /// In en, this message translates to:
  /// **'Whenever a craving strikes, drop and do 10 push-ups instead. Physical exertion floods your nervous system with natural endorphins, killing urges in under 60 seconds.'**
  String get intakeChallengeBody;

  /// No description provided for @intakeChallengeAccept.
  ///
  /// In en, this message translates to:
  /// **'I accept the 10 Push-ups Craving Crusher Challenge!'**
  String get intakeChallengeAccept;

  /// No description provided for @intakeAddictionSmoking.
  ///
  /// In en, this message translates to:
  /// **'Smoking / Cigarettes'**
  String get intakeAddictionSmoking;

  /// No description provided for @intakeAddictionVaping.
  ///
  /// In en, this message translates to:
  /// **'Vaping / E-Cigarettes'**
  String get intakeAddictionVaping;

  /// No description provided for @intakeAddictionAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol / Drinking'**
  String get intakeAddictionAlcohol;

  /// No description provided for @intakeAddictionPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone / Screen Addiction'**
  String get intakeAddictionPhone;

  /// No description provided for @intakeAddictionGambling.
  ///
  /// In en, this message translates to:
  /// **'Gambling / Betting'**
  String get intakeAddictionGambling;

  /// No description provided for @intakeAddictionOther.
  ///
  /// In en, this message translates to:
  /// **'Other Substance'**
  String get intakeAddictionOther;

  /// No description provided for @intakeDurationRecent.
  ///
  /// In en, this message translates to:
  /// **'Less than 6 months'**
  String get intakeDurationRecent;

  /// No description provided for @intakeDurationRecentSub.
  ///
  /// In en, this message translates to:
  /// **'Recent habit'**
  String get intakeDurationRecentSub;

  /// No description provided for @intakeDurationUnderYear.
  ///
  /// In en, this message translates to:
  /// **'6 - 12 months'**
  String get intakeDurationUnderYear;

  /// No description provided for @intakeDurationUnderYearSub.
  ///
  /// In en, this message translates to:
  /// **'Under a year'**
  String get intakeDurationUnderYearSub;

  /// No description provided for @intakeDurationDeveloping.
  ///
  /// In en, this message translates to:
  /// **'1 - 3 years'**
  String get intakeDurationDeveloping;

  /// No description provided for @intakeDurationDevelopingSub.
  ///
  /// In en, this message translates to:
  /// **'Developing habit'**
  String get intakeDurationDevelopingSub;

  /// No description provided for @intakeDurationLongTerm.
  ///
  /// In en, this message translates to:
  /// **'More than 3 years'**
  String get intakeDurationLongTerm;

  /// No description provided for @intakeDurationLongTermSub.
  ///
  /// In en, this message translates to:
  /// **'Long-term pattern'**
  String get intakeDurationLongTermSub;

  /// No description provided for @intakeHobbyPushups.
  ///
  /// In en, this message translates to:
  /// **'Push-ups & Fitness'**
  String get intakeHobbyPushups;

  /// No description provided for @intakeHobbyReading.
  ///
  /// In en, this message translates to:
  /// **'Reading & Learning'**
  String get intakeHobbyReading;

  /// No description provided for @intakeHobbyMusic.
  ///
  /// In en, this message translates to:
  /// **'Music & Creative Arts'**
  String get intakeHobbyMusic;

  /// No description provided for @intakeHobbyMeditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation & Breathing'**
  String get intakeHobbyMeditation;

  /// No description provided for @intakeHobbySports.
  ///
  /// In en, this message translates to:
  /// **'Outdoor Sports'**
  String get intakeHobbySports;

  /// No description provided for @intakeAddictionHint.
  ///
  /// In en, this message translates to:
  /// **'Select one or more habits or add your own.'**
  String get intakeAddictionHint;

  /// No description provided for @intakeHobbyHint.
  ///
  /// In en, this message translates to:
  /// **'Pick or add hobbies you enjoy instead.'**
  String get intakeHobbyHint;

  /// No description provided for @intakeAddCustomAddiction.
  ///
  /// In en, this message translates to:
  /// **'Add another habit...'**
  String get intakeAddCustomAddiction;

  /// No description provided for @intakeAddCustomHobby.
  ///
  /// In en, this message translates to:
  /// **'Add a hobby...'**
  String get intakeAddCustomHobby;

  /// No description provided for @intakeAddButton.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get intakeAddButton;

  /// No description provided for @intakeSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{None selected} =1{1 selected} other{{count} selected}}'**
  String intakeSelectedCount(int count);

  /// No description provided for @actionPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Action Plan'**
  String get actionPlanTitle;

  /// No description provided for @actionPlanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Small, specific steps for today — and a plan for the moments that trip you up.'**
  String get actionPlanSubtitle;

  /// No description provided for @actionPlanGoals.
  ///
  /// In en, this message translates to:
  /// **'Today\'s goals'**
  String get actionPlanGoals;

  /// No description provided for @actionPlanRules.
  ///
  /// In en, this message translates to:
  /// **'If–then rules'**
  String get actionPlanRules;

  /// No description provided for @actionPlanClinician.
  ///
  /// In en, this message translates to:
  /// **'Clinician-supported plan'**
  String get actionPlanClinician;

  /// No description provided for @actionPlanMilestones.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get actionPlanMilestones;

  /// No description provided for @actionPlanEmptyGoals.
  ///
  /// In en, this message translates to:
  /// **'No goals yet. Add one small step you can finish today.'**
  String get actionPlanEmptyGoals;

  /// No description provided for @actionPlanEmptyRules.
  ///
  /// In en, this message translates to:
  /// **'An if–then rule decides ahead of time what you will do when a trigger shows up.'**
  String get actionPlanEmptyRules;

  /// No description provided for @actionPlanEmptyClinician.
  ///
  /// In en, this message translates to:
  /// **'Nothing from a clinician yet. Add their instructions here so they stay in one place.'**
  String get actionPlanEmptyClinician;

  /// No description provided for @actionPlanEmptyMilestones.
  ///
  /// In en, this message translates to:
  /// **'No milestones yet.'**
  String get actionPlanEmptyMilestones;

  /// No description provided for @actionPlanAddGoal.
  ///
  /// In en, this message translates to:
  /// **'Add a goal'**
  String get actionPlanAddGoal;

  /// No description provided for @actionPlanAddRule.
  ///
  /// In en, this message translates to:
  /// **'Add a rule'**
  String get actionPlanAddRule;

  /// No description provided for @actionPlanAddClinicianItem.
  ///
  /// In en, this message translates to:
  /// **'Add plan item'**
  String get actionPlanAddClinicianItem;

  /// No description provided for @actionPlanItemLabel.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get actionPlanItemLabel;

  /// No description provided for @planKindGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get planKindGoal;

  /// No description provided for @planKindMedication.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get planKindMedication;

  /// No description provided for @planKindSession.
  ///
  /// In en, this message translates to:
  /// **'Appointment'**
  String get planKindSession;

  /// No description provided for @planKindFollowUp.
  ///
  /// In en, this message translates to:
  /// **'Follow-up'**
  String get planKindFollowUp;

  /// No description provided for @actionPlanGoalHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Walk for 10 minutes after dinner'**
  String get actionPlanGoalHint;

  /// No description provided for @actionPlanTriggerLabel.
  ///
  /// In en, this message translates to:
  /// **'If…'**
  String get actionPlanTriggerLabel;

  /// No description provided for @actionPlanTriggerHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. I get bored after work'**
  String get actionPlanTriggerHint;

  /// No description provided for @actionPlanResponseLabel.
  ///
  /// In en, this message translates to:
  /// **'…then I will'**
  String get actionPlanResponseLabel;

  /// No description provided for @actionPlanResponseHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Call a friend and step outside'**
  String get actionPlanResponseHint;

  /// No description provided for @actionPlanClinicianName.
  ///
  /// In en, this message translates to:
  /// **'Clinician or centre (optional)'**
  String get actionPlanClinicianName;

  /// No description provided for @actionPlanDetailHint.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get actionPlanDetailHint;

  /// No description provided for @actionPlanSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionPlanSave;

  /// No description provided for @actionPlanProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String actionPlanProgress(int done, int total);

  /// No description provided for @actionPlanMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark done'**
  String get actionPlanMarkDone;

  /// No description provided for @actionPlanMarkUndone.
  ///
  /// In en, this message translates to:
  /// **'Move back to open'**
  String get actionPlanMarkUndone;

  /// No description provided for @actionPlanDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionPlanDelete;

  /// No description provided for @actionPlanLinkedPledge.
  ///
  /// In en, this message translates to:
  /// **'Your pledge'**
  String get actionPlanLinkedPledge;

  /// No description provided for @actionPlanNoPledge.
  ///
  /// In en, this message translates to:
  /// **'Take the pledge to link it here.'**
  String get actionPlanNoPledge;

  /// No description provided for @actionPlanPledgeDate.
  ///
  /// In en, this message translates to:
  /// **'Taken on {date}'**
  String actionPlanPledgeDate(String date);

  /// No description provided for @actionPlanNonClinical.
  ///
  /// In en, this message translates to:
  /// **'This plan records your own decisions. Your clinician\'s instructions always take priority, and this app does not give medical advice.'**
  String get actionPlanNonClinical;

  /// No description provided for @actionPlanAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to your action plan'**
  String get actionPlanAdded;

  /// No description provided for @actionPlanDeleted.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get actionPlanDeleted;

  /// No description provided for @actionPlanTodayCount.
  ///
  /// In en, this message translates to:
  /// **'{count} open'**
  String actionPlanTodayCount(int count);

  /// No description provided for @journalTitle.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get journalTitle;

  /// No description provided for @journalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Mood check-ins and notes, stored on this phone only.'**
  String get journalSubtitle;

  /// No description provided for @journalNewEntry.
  ///
  /// In en, this message translates to:
  /// **'New entry'**
  String get journalNewEntry;

  /// No description provided for @journalMoodToday.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling today?'**
  String get journalMoodToday;

  /// No description provided for @journalTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Title (optional)'**
  String get journalTitleHint;

  /// No description provided for @journalBodyHint.
  ///
  /// In en, this message translates to:
  /// **'What happened? What helped?'**
  String get journalBodyHint;

  /// No description provided for @journalTagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get journalTagsLabel;

  /// No description provided for @journalSave.
  ///
  /// In en, this message translates to:
  /// **'Save entry'**
  String get journalSave;

  /// No description provided for @journalSaved.
  ///
  /// In en, this message translates to:
  /// **'Entry saved'**
  String get journalSaved;

  /// No description provided for @journalDeleted.
  ///
  /// In en, this message translates to:
  /// **'Entry deleted'**
  String get journalDeleted;

  /// No description provided for @journalEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing written yet'**
  String get journalEmptyTitle;

  /// No description provided for @journalEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'One line a day is enough. Entries never leave this phone.'**
  String get journalEmptyBody;

  /// No description provided for @journalDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get journalDeleteConfirm;

  /// No description provided for @journalTodayMood.
  ///
  /// In en, this message translates to:
  /// **'Today\'s mood'**
  String get journalTodayMood;

  /// No description provided for @journalCheckInCta.
  ///
  /// In en, this message translates to:
  /// **'Log today\'s mood'**
  String get journalCheckInCta;

  /// No description provided for @journalStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No check-ins yet} =1{1 day in a row} other{{count} days in a row}}'**
  String journalStreak(int count);

  /// No description provided for @journalRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent entries'**
  String get journalRecent;

  /// No description provided for @journalNoMoodYet.
  ///
  /// In en, this message translates to:
  /// **'Not logged today'**
  String get journalNoMoodYet;

  /// No description provided for @moodTrendTitle.
  ///
  /// In en, this message translates to:
  /// **'Mood trend'**
  String get moodTrendTitle;

  /// No description provided for @moodTrendSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get moodTrendSubtitle;

  /// No description provided for @insightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly insight'**
  String get insightsTitle;

  /// No description provided for @insightsMoodAvg.
  ///
  /// In en, this message translates to:
  /// **'Your mood averaged {score} out of 5 across {count} check-ins.'**
  String insightsMoodAvg(String score, int count);

  /// No description provided for @insightsMoodNone.
  ///
  /// In en, this message translates to:
  /// **'No mood check-ins this week — even one starts a trend.'**
  String get insightsMoodNone;

  /// No description provided for @insightsCravings.
  ///
  /// In en, this message translates to:
  /// **'You logged {count} cravings this week.'**
  String insightsCravings(int count);

  /// No description provided for @insightsCravingsNone.
  ///
  /// In en, this message translates to:
  /// **'No cravings logged this week.'**
  String get insightsCravingsNone;

  /// No description provided for @insightsCoping.
  ///
  /// In en, this message translates to:
  /// **'You completed {count} coping sessions.'**
  String insightsCoping(int count);

  /// No description provided for @insightsJournalDays.
  ///
  /// In en, this message translates to:
  /// **'You checked in on {count} of the last 7 days.'**
  String insightsJournalDays(int count);

  /// No description provided for @insightsSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady weeks like this are how recovery gets boring — in the best way.'**
  String get insightsSteady;

  /// No description provided for @insightsRough.
  ///
  /// In en, this message translates to:
  /// **'A harder week is information, not failure. Pick one small action for tomorrow.'**
  String get insightsRough;

  /// No description provided for @insightsWeekOf.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get insightsWeekOf;

  /// No description provided for @insightsCompareUp.
  ///
  /// In en, this message translates to:
  /// **'Up from {score} last week.'**
  String insightsCompareUp(String score);

  /// No description provided for @insightsCompareDown.
  ///
  /// In en, this message translates to:
  /// **'Down from {score} last week.'**
  String insightsCompareDown(String score);

  /// No description provided for @insightsCompareSame.
  ///
  /// In en, this message translates to:
  /// **'About the same as last week.'**
  String get insightsCompareSame;

  /// No description provided for @chartDays7.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get chartDays7;

  /// No description provided for @chartDays30.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get chartDays30;

  /// No description provided for @chartUnitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Units avoided'**
  String get chartUnitsTitle;

  /// No description provided for @chartMoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get chartMoodTitle;

  /// No description provided for @homeForYou.
  ///
  /// In en, this message translates to:
  /// **'For you today'**
  String get homeForYou;

  /// No description provided for @recRiskHighTitle.
  ///
  /// In en, this message translates to:
  /// **'Your signals are elevated'**
  String get recRiskHighTitle;

  /// No description provided for @recRiskHighBody.
  ///
  /// In en, this message translates to:
  /// **'Two minutes of slow breathing now does more than a perfect plan later.'**
  String get recRiskHighBody;

  /// No description provided for @recRiskElevatedTitle.
  ///
  /// In en, this message translates to:
  /// **'A rougher patch'**
  String get recRiskElevatedTitle;

  /// No description provided for @recRiskElevatedBody.
  ///
  /// In en, this message translates to:
  /// **'One small action from your plan is enough to change the next hour.'**
  String get recRiskElevatedBody;

  /// No description provided for @recTriggerTitle.
  ///
  /// In en, this message translates to:
  /// **'Your trigger: {trigger}'**
  String recTriggerTitle(String trigger);

  /// No description provided for @recTriggerBody.
  ///
  /// In en, this message translates to:
  /// **'You have logged this most often lately. Decide now what you will do when it shows up.'**
  String get recTriggerBody;

  /// No description provided for @recAwarenessTitle.
  ///
  /// In en, this message translates to:
  /// **'Ten minutes of reading'**
  String get recAwarenessTitle;

  /// No description provided for @recAwarenessBody.
  ///
  /// In en, this message translates to:
  /// **'Understanding how cravings work makes them easier to spot before they land.'**
  String get recAwarenessBody;

  /// No description provided for @recSupporterTitle.
  ///
  /// In en, this message translates to:
  /// **'Supporting someone'**
  String get recSupporterTitle;

  /// No description provided for @recSupporterBody.
  ///
  /// In en, this message translates to:
  /// **'A short script helps: what to say, what to avoid, and when to bring in a professional.'**
  String get recSupporterBody;

  /// No description provided for @recRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'One choice at a time'**
  String get recRecoveryTitle;

  /// No description provided for @recRecoveryBody.
  ///
  /// In en, this message translates to:
  /// **'Day {days} is built the same way as day one: one decision in front of you.'**
  String recRecoveryBody(int days);

  /// No description provided for @recBreathe.
  ///
  /// In en, this message translates to:
  /// **'Breathe for a minute'**
  String get recBreathe;

  /// No description provided for @recOpenPlan.
  ///
  /// In en, this message translates to:
  /// **'Open my action plan'**
  String get recOpenPlan;

  /// No description provided for @recRead.
  ///
  /// In en, this message translates to:
  /// **'Read something short'**
  String get recRead;

  /// No description provided for @recJournal.
  ///
  /// In en, this message translates to:
  /// **'Check in with my mood'**
  String get recJournal;

  /// No description provided for @recLogCraving.
  ///
  /// In en, this message translates to:
  /// **'Log a craving'**
  String get recLogCraving;

  /// No description provided for @recCentres.
  ///
  /// In en, this message translates to:
  /// **'Find a centre'**
  String get recCentres;

  /// No description provided for @crisisFindSupport.
  ///
  /// In en, this message translates to:
  /// **'Find professional support'**
  String get crisisFindSupport;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support close by'**
  String get supportTitle;

  /// No description provided for @supportBody.
  ///
  /// In en, this message translates to:
  /// **'Saved contacts and de-addiction centres, reachable even offline.'**
  String get supportBody;

  /// No description provided for @communityForYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get communityForYou;

  /// No description provided for @communityEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get communityEveryone;

  /// No description provided for @readerTab.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get readerTab;

  /// No description provided for @readerSmaller.
  ///
  /// In en, this message translates to:
  /// **'Smaller text'**
  String get readerSmaller;

  /// No description provided for @readerLarger.
  ///
  /// In en, this message translates to:
  /// **'Larger text'**
  String get readerLarger;

  /// No description provided for @readerSummary.
  ///
  /// In en, this message translates to:
  /// **'In short'**
  String get readerSummary;

  /// No description provided for @readerPractice.
  ///
  /// In en, this message translates to:
  /// **'Try this now'**
  String get readerPractice;

  /// No description provided for @readerOfflineNote.
  ///
  /// In en, this message translates to:
  /// **'Bundled with the app — readable with no network.'**
  String get readerOfflineNote;

  /// No description provided for @guidedSession.
  ///
  /// In en, this message translates to:
  /// **'Guided session'**
  String get guidedSession;

  /// No description provided for @guidedStart.
  ///
  /// In en, this message translates to:
  /// **'Start session'**
  String get guidedStart;

  /// No description provided for @guidedPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get guidedPause;

  /// No description provided for @guidedResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get guidedResume;

  /// No description provided for @guidedRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get guidedRestart;

  /// No description provided for @guidedComplete.
  ///
  /// In en, this message translates to:
  /// **'Session complete'**
  String get guidedComplete;

  /// No description provided for @guidedOfflineNote.
  ///
  /// In en, this message translates to:
  /// **'On-screen guidance, no download needed.'**
  String get guidedOfflineNote;

  /// No description provided for @guidedMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String guidedMinutes(int count);

  /// No description provided for @locatorSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search state, city or centre'**
  String get locatorSearchHint;

  /// No description provided for @locatorTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Facility type'**
  String get locatorTypeLabel;

  /// No description provided for @locatorTypeGovernment.
  ///
  /// In en, this message translates to:
  /// **'Government'**
  String get locatorTypeGovernment;

  /// No description provided for @locatorTypePrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get locatorTypePrivate;

  /// No description provided for @locatorTypeNgo.
  ///
  /// In en, this message translates to:
  /// **'NGO'**
  String get locatorTypeNgo;

  /// No description provided for @locatorTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get locatorTypeOther;

  /// No description provided for @locatorTypeAll.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get locatorTypeAll;

  /// No description provided for @locatorNoMaps.
  ///
  /// In en, this message translates to:
  /// **'No maps app found. Address: {address}'**
  String locatorNoMaps(String address);

  /// No description provided for @locatorVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get locatorVerified;

  /// No description provided for @locatorDirectory.
  ///
  /// In en, this message translates to:
  /// **'Bundled listing'**
  String get locatorDirectory;

  /// No description provided for @locatorNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No centres match that search'**
  String get locatorNoMatch;

  /// No description provided for @locatorNote.
  ///
  /// In en, this message translates to:
  /// **'Listings ship inside the app. Call ahead to confirm timings and availability.'**
  String get locatorNote;

  /// No description provided for @locatorResults.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No centres} =1{1 centre} other{{count} centres}}'**
  String locatorResults(int count);

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy & lock'**
  String get settingsPrivacy;

  /// No description provided for @settingsPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'Everything is stored on this phone. A PIN keeps the app closed if someone else picks it up.'**
  String get settingsPrivacyBody;

  /// No description provided for @settingsLockEnable.
  ///
  /// In en, this message translates to:
  /// **'Require a PIN to open Soberly'**
  String get settingsLockEnable;

  /// No description provided for @settingsLockSetPin.
  ///
  /// In en, this message translates to:
  /// **'Set a 4-digit PIN'**
  String get settingsLockSetPin;

  /// No description provided for @settingsLockChangePin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get settingsLockChangePin;

  /// No description provided for @settingsLockPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a 4-digit PIN'**
  String get settingsLockPinTitle;

  /// No description provided for @settingsLockPinConfirm.
  ///
  /// In en, this message translates to:
  /// **'Enter it again'**
  String get settingsLockPinConfirm;

  /// No description provided for @settingsLockPinMismatch.
  ///
  /// In en, this message translates to:
  /// **'The two PINs do not match'**
  String get settingsLockPinMismatch;

  /// No description provided for @settingsLockPinInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use exactly 4 digits'**
  String get settingsLockPinInvalid;

  /// No description provided for @settingsLockPinSaved.
  ///
  /// In en, this message translates to:
  /// **'PIN saved'**
  String get settingsLockPinSaved;

  /// No description provided for @settingsLockOff.
  ///
  /// In en, this message translates to:
  /// **'App lock turned off'**
  String get settingsLockOff;

  /// No description provided for @settingsLockUnlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Soberly is locked'**
  String get settingsLockUnlockTitle;

  /// No description provided for @settingsLockUnlockBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN to continue.'**
  String get settingsLockUnlockBody;

  /// No description provided for @settingsLockWrongPin.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN. Try again.'**
  String get settingsLockWrongPin;

  /// No description provided for @settingsLockUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get settingsLockUnlock;

  /// No description provided for @settingsLockPinHint.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get settingsLockPinHint;

  /// No description provided for @settingsReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get settingsReminders;

  /// No description provided for @settingsRemindersBody.
  ///
  /// In en, this message translates to:
  /// **'Scheduled by this device. Nothing is sent to a server, and you can switch them off any time.'**
  String get settingsRemindersBody;

  /// No description provided for @settingsReminderMood.
  ///
  /// In en, this message translates to:
  /// **'Daily mood check-in'**
  String get settingsReminderMood;

  /// No description provided for @settingsReminderJournal.
  ///
  /// In en, this message translates to:
  /// **'Evening journal nudge'**
  String get settingsReminderJournal;

  /// No description provided for @settingsReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get settingsReminderTime;

  /// No description provided for @settingsReminderDenied.
  ///
  /// In en, this message translates to:
  /// **'Android blocked notifications — allow them in system settings.'**
  String get settingsReminderDenied;

  /// No description provided for @settingsReminderSaved.
  ///
  /// In en, this message translates to:
  /// **'Reminder updated'**
  String get settingsReminderSaved;

  /// No description provided for @settingsWipeIncludes.
  ///
  /// In en, this message translates to:
  /// **'Deleting removes journal entries, action plans, craving and tracker logs, saved content and trusted contacts from this phone.'**
  String get settingsWipeIncludes;

  /// No description provided for @copingHubTitle.
  ///
  /// In en, this message translates to:
  /// **'Guided coping'**
  String get copingHubTitle;

  /// No description provided for @copingHubSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick one. Each takes about a minute and works offline.'**
  String get copingHubSubtitle;

  /// No description provided for @copingBreathingTitle.
  ///
  /// In en, this message translates to:
  /// **'Slow breathing'**
  String get copingBreathingTitle;

  /// No description provided for @copingBreathingDesc.
  ///
  /// In en, this message translates to:
  /// **'Even breathing settles the body first; the mind usually follows.'**
  String get copingBreathingDesc;

  /// No description provided for @copingGroundingTitle.
  ///
  /// In en, this message translates to:
  /// **'5-4-3-2-1 grounding'**
  String get copingGroundingTitle;

  /// No description provided for @copingGroundingDesc.
  ///
  /// In en, this message translates to:
  /// **'Name what you can see, touch and hear to step out of the urge.'**
  String get copingGroundingDesc;

  /// No description provided for @copingDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Done today'**
  String get copingDoneToday;

  /// No description provided for @copingTimesToday.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Not yet today} =1{Once today} other{{count} times today}}'**
  String copingTimesToday(int count);

  /// No description provided for @copingStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get copingStart;

  /// No description provided for @groundingStep1.
  ///
  /// In en, this message translates to:
  /// **'Name 5 things you can see'**
  String get groundingStep1;

  /// No description provided for @groundingStep2.
  ///
  /// In en, this message translates to:
  /// **'Name 4 things you can touch'**
  String get groundingStep2;

  /// No description provided for @groundingStep3.
  ///
  /// In en, this message translates to:
  /// **'Name 3 things you can hear'**
  String get groundingStep3;

  /// No description provided for @groundingStep4.
  ///
  /// In en, this message translates to:
  /// **'Name 2 things you can smell'**
  String get groundingStep4;

  /// No description provided for @groundingStep5.
  ///
  /// In en, this message translates to:
  /// **'Name 1 thing you can taste'**
  String get groundingStep5;

  /// No description provided for @groundingDone.
  ///
  /// In en, this message translates to:
  /// **'You are back in the room'**
  String get groundingDone;

  /// No description provided for @groundingDoneBody.
  ///
  /// In en, this message translates to:
  /// **'The urge may still be there — it is smaller than it was a minute ago.'**
  String get groundingDoneBody;

  /// No description provided for @groundingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get groundingNext;

  /// No description provided for @urgeSurfingTitle.
  ///
  /// In en, this message translates to:
  /// **'Urge surfing'**
  String get urgeSurfingTitle;

  /// No description provided for @urgeSurfingIntro.
  ///
  /// In en, this message translates to:
  /// **'Ride the wave instead of fighting it. Cravings rise, peak and fall.'**
  String get urgeSurfingIntro;

  /// No description provided for @tabJournal.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get tabJournal;

  /// No description provided for @pledgeAddedToPlan.
  ///
  /// In en, this message translates to:
  /// **'Pledge saved and added to your action plan'**
  String get pledgeAddedToPlan;

  /// No description provided for @menuLabel.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menuLabel;

  /// No description provided for @drawerSectionReflect.
  ///
  /// In en, this message translates to:
  /// **'Reflect & Plan'**
  String get drawerSectionReflect;

  /// No description provided for @drawerSectionSupport.
  ///
  /// In en, this message translates to:
  /// **'Support & Tools'**
  String get drawerSectionSupport;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Personal goals, reminders & privacy on this phone.'**
  String get profileSubtitle;

  /// No description provided for @profileGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal goal'**
  String get profileGoalTitle;

  /// No description provided for @profileGoalHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Stay smoke-free for my family and health'**
  String get profileGoalHint;

  /// No description provided for @profileTargetDays.
  ///
  /// In en, this message translates to:
  /// **'Target days'**
  String get profileTargetDays;

  /// No description provided for @profileGoalSaved.
  ///
  /// In en, this message translates to:
  /// **'Goal saved'**
  String get profileGoalSaved;

  /// No description provided for @profileFocusHabits.
  ///
  /// In en, this message translates to:
  /// **'Habits in focus'**
  String get profileFocusHabits;

  /// No description provided for @profileHealthyHobbies.
  ///
  /// In en, this message translates to:
  /// **'Healthy hobbies'**
  String get profileHealthyHobbies;

  /// No description provided for @profileNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notification preferences'**
  String get profileNotifications;

  /// No description provided for @profilePrivacySecurity.
  ///
  /// In en, this message translates to:
  /// **'Privacy & security'**
  String get profilePrivacySecurity;

  /// No description provided for @profileOfflineOnly.
  ///
  /// In en, this message translates to:
  /// **'All your records stay strictly on this phone.'**
  String get profileOfflineOnly;

  /// No description provided for @profilePinActive.
  ///
  /// In en, this message translates to:
  /// **'App lock PIN active'**
  String get profilePinActive;

  /// No description provided for @profilePinOff.
  ///
  /// In en, this message translates to:
  /// **'App lock off'**
  String get profilePinOff;

  /// No description provided for @profileDataManagement.
  ///
  /// In en, this message translates to:
  /// **'Account & data management'**
  String get profileDataManagement;

  /// No description provided for @profileManageInSettings.
  ///
  /// In en, this message translates to:
  /// **'Manage in Settings'**
  String get profileManageInSettings;

  /// No description provided for @costBenefitTitle.
  ///
  /// In en, this message translates to:
  /// **'Cost-Benefit Analysis'**
  String get costBenefitTitle;

  /// No description provided for @costBenefitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Weigh what staying clean gives you against what slipping costs.'**
  String get costBenefitSubtitle;

  /// No description provided for @cbBenefitsClean.
  ///
  /// In en, this message translates to:
  /// **'Benefits of staying clean'**
  String get cbBenefitsClean;

  /// No description provided for @cbCostsUsing.
  ///
  /// In en, this message translates to:
  /// **'Costs of using or slipping'**
  String get cbCostsUsing;

  /// No description provided for @cbWhatTempts.
  ///
  /// In en, this message translates to:
  /// **'What pulls me back'**
  String get cbWhatTempts;

  /// No description provided for @cbHealthySwaps.
  ///
  /// In en, this message translates to:
  /// **'Healthy swaps that work'**
  String get cbHealthySwaps;

  /// No description provided for @cbAddPrompt.
  ///
  /// In en, this message translates to:
  /// **'Add a point...'**
  String get cbAddPrompt;

  /// No description provided for @progressSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressSectionTitle;

  /// No description provided for @progressBestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get progressBestStreak;

  /// No description provided for @progressTotalDays.
  ///
  /// In en, this message translates to:
  /// **'Total recovery days'**
  String get progressTotalDays;

  /// No description provided for @progressNextMilestone.
  ///
  /// In en, this message translates to:
  /// **'Next milestone: {days} days'**
  String progressNextMilestone(int days);

  /// No description provided for @progressTimeSaved.
  ///
  /// In en, this message translates to:
  /// **'Time / life saved'**
  String get progressTimeSaved;

  /// No description provided for @progressHoursValue.
  ///
  /// In en, this message translates to:
  /// **'{hours} hrs'**
  String progressHoursValue(String hours);

  /// No description provided for @progressTopTriggers.
  ///
  /// In en, this message translates to:
  /// **'Trigger history (7 days)'**
  String get progressTopTriggers;

  /// No description provided for @progressNoTriggers.
  ///
  /// In en, this message translates to:
  /// **'No triggers logged in the last 7 days'**
  String get progressNoTriggers;

  /// No description provided for @progressRecoveryToolkit.
  ///
  /// In en, this message translates to:
  /// **'Recovery toolkit'**
  String get progressRecoveryToolkit;

  /// No description provided for @todayUrgesBadge.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 urges today} =1{1 urge logged today} other{{count} urges logged today}}'**
  String todayUrgesBadge(int count);

  /// No description provided for @mascotStageCub.
  ///
  /// In en, this message translates to:
  /// **'Bear cub'**
  String get mascotStageCub;

  /// No description provided for @mascotStageYoung.
  ///
  /// In en, this message translates to:
  /// **'Growing bear'**
  String get mascotStageYoung;

  /// No description provided for @mascotStageStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong bear'**
  String get mascotStageStrong;

  /// No description provided for @mascotGrowthTitle.
  ///
  /// In en, this message translates to:
  /// **'Bear Growth Stages (Day 1 → Day 60)'**
  String get mascotGrowthTitle;

  /// No description provided for @mascotGrowthSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How the bear grows stronger as the addiction stays under control'**
  String get mascotGrowthSubtitle;

  /// No description provided for @mascotDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String mascotDayLabel(int day);

  /// No description provided for @mascotMilestoneBaby.
  ///
  /// In en, this message translates to:
  /// **'Baby Bear'**
  String get mascotMilestoneBaby;

  /// No description provided for @mascotMilestoneTeen.
  ///
  /// In en, this message translates to:
  /// **'Teen Bear'**
  String get mascotMilestoneTeen;

  /// No description provided for @mascotMilestoneYoung.
  ///
  /// In en, this message translates to:
  /// **'Young Bear'**
  String get mascotMilestoneYoung;

  /// No description provided for @mascotMilestoneGrown.
  ///
  /// In en, this message translates to:
  /// **'Grown Bear'**
  String get mascotMilestoneGrown;

  /// No description provided for @mascotMilestoneFighting.
  ///
  /// In en, this message translates to:
  /// **'Fighting Bear'**
  String get mascotMilestoneFighting;

  /// No description provided for @mascotSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Soberly bear companion ({stage}), {days, plural, =1{1 day clean} other{{days} days clean}}'**
  String mascotSemanticLabel(String stage, int days);

  /// No description provided for @filterArticles.
  ///
  /// In en, this message translates to:
  /// **'Articles'**
  String get filterArticles;

  /// No description provided for @readArticleLink.
  ///
  /// In en, this message translates to:
  /// **'Read Full Article'**
  String get readArticleLink;

  /// No description provided for @listenAudioLink.
  ///
  /// In en, this message translates to:
  /// **'Listen Guided Audio'**
  String get listenAudioLink;

  /// No description provided for @watchVideoLink.
  ///
  /// In en, this message translates to:
  /// **'Watch Video'**
  String get watchVideoLink;

  /// No description provided for @openExternalNote.
  ///
  /// In en, this message translates to:
  /// **'Opens verified health or educational resource in browser / player.'**
  String get openExternalNote;

  /// No description provided for @couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open link right now. You can still use the offline summary below.'**
  String get couldNotOpenLink;

  /// No description provided for @mitrIntentCraving.
  ///
  /// In en, this message translates to:
  /// **'Craving'**
  String get mitrIntentCraving;

  /// No description provided for @mitrIntentRelapse.
  ///
  /// In en, this message translates to:
  /// **'Relapse / guilt'**
  String get mitrIntentRelapse;

  /// No description provided for @mitrIntentBoredom.
  ///
  /// In en, this message translates to:
  /// **'Boredom'**
  String get mitrIntentBoredom;

  /// No description provided for @mitrIntentStress.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get mitrIntentStress;

  /// No description provided for @mitrIntentMotivation.
  ///
  /// In en, this message translates to:
  /// **'Motivation'**
  String get mitrIntentMotivation;

  /// No description provided for @mitrIntentCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get mitrIntentCheckIn;

  /// No description provided for @mitrIntentSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get mitrIntentSleep;

  /// No description provided for @mitrIntentLoneliness.
  ///
  /// In en, this message translates to:
  /// **'Loneliness'**
  String get mitrIntentLoneliness;

  /// No description provided for @mitrIntentAnger.
  ///
  /// In en, this message translates to:
  /// **'Anger'**
  String get mitrIntentAnger;

  /// No description provided for @mitrIntentFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get mitrIntentFamily;

  /// No description provided for @mitrIntentGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get mitrIntentGeneral;

  /// No description provided for @settingsMitr.
  ///
  /// In en, this message translates to:
  /// **'Mitr AI'**
  String get settingsMitr;

  /// No description provided for @settingsMitrBody.
  ///
  /// In en, this message translates to:
  /// **'Mitr answers offline by default. You can add your own AI key for longer, free-form conversations. When online answers are on, the messages in this chat are sent to that provider; nothing else on this phone is.'**
  String get settingsMitrBody;

  /// No description provided for @settingsMitrEnable.
  ///
  /// In en, this message translates to:
  /// **'Online answers'**
  String get settingsMitrEnable;

  /// No description provided for @settingsMitrKeyMissing.
  ///
  /// In en, this message translates to:
  /// **'No key added — Mitr stays offline.'**
  String get settingsMitrKeyMissing;

  /// No description provided for @settingsMitrKeyPresent.
  ///
  /// In en, this message translates to:
  /// **'Key saved on this phone.'**
  String get settingsMitrKeyPresent;

  /// No description provided for @settingsMitrAddKey.
  ///
  /// In en, this message translates to:
  /// **'Add key'**
  String get settingsMitrAddKey;

  /// No description provided for @settingsMitrChangeKey.
  ///
  /// In en, this message translates to:
  /// **'Change key'**
  String get settingsMitrChangeKey;

  /// No description provided for @settingsMitrRemoveKey.
  ///
  /// In en, this message translates to:
  /// **'Remove key'**
  String get settingsMitrRemoveKey;

  /// No description provided for @settingsMitrKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'AI provider key'**
  String get settingsMitrKeyTitle;

  /// No description provided for @settingsMitrKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get settingsMitrKeyLabel;

  /// No description provided for @settingsMitrKeyHint.
  ///
  /// In en, this message translates to:
  /// **'gsk_... or xai-...'**
  String get settingsMitrKeyHint;

  /// No description provided for @settingsMitrKeyHelp.
  ///
  /// In en, this message translates to:
  /// **'Paste a Groq (gsk_) or xAI (xai-) key. It is kept in this phone\'s secure storage and only used for requests to that provider.'**
  String get settingsMitrKeyHelp;

  /// No description provided for @settingsMitrSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get settingsMitrSave;

  /// No description provided for @settingsMitrSaved.
  ///
  /// In en, this message translates to:
  /// **'Key saved. Online answers are ready.'**
  String get settingsMitrSaved;

  /// No description provided for @settingsMitrRemoved.
  ///
  /// In en, this message translates to:
  /// **'Key removed. Mitr is offline again.'**
  String get settingsMitrRemoved;

  /// No description provided for @settingsMitrEnableHint.
  ///
  /// In en, this message translates to:
  /// **'Add a key first.'**
  String get settingsMitrEnableHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'gu', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
