import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('tr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Heplink'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Make every story link instantly reachable.'**
  String get appTagline;

  /// No description provided for @actionContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get actionContinue;

  /// No description provided for @actionSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get actionSkip;

  /// No description provided for @actionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actionDone;

  /// No description provided for @actionBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get actionBack;

  /// No description provided for @actionLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get actionLanguage;

  /// No description provided for @actionTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get actionTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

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

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageTurkish.
  ///
  /// In en, this message translates to:
  /// **'Türkçe'**
  String get languageTurkish;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @onboardingHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Links should never stay stuck in stories'**
  String get onboardingHeroTitle;

  /// No description provided for @onboardingHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Capture screenshots, surface every URL, and navigate without friction.'**
  String get onboardingHeroSubtitle;

  /// No description provided for @onboardingStepCapture.
  ///
  /// In en, this message translates to:
  /// **'Capture or import instantly'**
  String get onboardingStepCapture;

  /// No description provided for @onboardingStepDetect.
  ///
  /// In en, this message translates to:
  /// **'Detect every link'**
  String get onboardingStepDetect;

  /// No description provided for @onboardingStepManage.
  ///
  /// In en, this message translates to:
  /// **'Manage and share smartly'**
  String get onboardingStepManage;

  /// No description provided for @onboardingPrimaryCta.
  ///
  /// In en, this message translates to:
  /// **'Let’s explore'**
  String get onboardingPrimaryCta;

  /// No description provided for @shellHome.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get shellHome;

  /// No description provided for @shellScan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get shellScan;

  /// No description provided for @shellHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get shellHistory;

  /// No description provided for @shellCreator.
  ///
  /// In en, this message translates to:
  /// **'Creator'**
  String get shellCreator;

  /// No description provided for @shellProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get shellProfile;

  /// No description provided for @placeholderUnderConstruction.
  ///
  /// In en, this message translates to:
  /// **'This screen is being crafted with Liquid Glass magic.'**
  String get placeholderUnderConstruction;

  /// No description provided for @placeholderComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Stay tuned!'**
  String get placeholderComingSoon;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get settingsTitle;

  /// No description provided for @settingsLocale.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get settingsLocale;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsTheme;

  /// No description provided for @linkWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch ad to open'**
  String get linkWatchAd;

  /// No description provided for @linkAdPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Advertisement placeholder'**
  String get linkAdPlaceholder;

  /// No description provided for @linkOpeningAfterAd.
  ///
  /// In en, this message translates to:
  /// **'Opening {url} after the ad…'**
  String linkOpeningAfterAd(Object url);

  /// No description provided for @drawerCreatorHub.
  ///
  /// In en, this message translates to:
  /// **'Creator hub'**
  String get drawerCreatorHub;

  /// No description provided for @drawerNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get drawerNotifications;

  /// No description provided for @drawerContentManager.
  ///
  /// In en, this message translates to:
  /// **'Content management'**
  String get drawerContentManager;

  /// No description provided for @drawerMembership.
  ///
  /// In en, this message translates to:
  /// **'Membership plans'**
  String get drawerMembership;

  /// No description provided for @membershipCreatorInfo.
  ///
  /// In en, this message translates to:
  /// **'Creator Pro unlocks analytics, tracking and premium perks.'**
  String get membershipCreatorInfo;

  /// No description provided for @linkStatusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get linkStatusPaused;

  /// No description provided for @drawerSectionApp.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get drawerSectionApp;

  /// No description provided for @drawerProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get drawerProfile;

  /// No description provided for @linkOpenDirect.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get linkOpenDirect;

  /// No description provided for @drawerKvkk.
  ///
  /// In en, this message translates to:
  /// **'Privacy & KVKK'**
  String get drawerKvkk;

  /// No description provided for @drawerAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get drawerAbout;

  /// No description provided for @drawerSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get drawerSettings;

  /// No description provided for @linkFollowSuccess.
  ///
  /// In en, this message translates to:
  /// **'Now following {name}'**
  String linkFollowSuccess(Object name);

  /// No description provided for @drawerSectionSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get drawerSectionSupport;

  /// No description provided for @linkDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Link details'**
  String get linkDetailsTitle;

  /// No description provided for @membershipUpgradePrompt.
  ///
  /// In en, this message translates to:
  /// **'Explore creator packages'**
  String get membershipUpgradePrompt;

  /// No description provided for @membershipRequiresCreator.
  ///
  /// In en, this message translates to:
  /// **'Become a creator to access these menus.'**
  String get membershipRequiresCreator;

  /// No description provided for @membershipFollowerPackagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Follower packages'**
  String get membershipFollowerPackagesTitle;

  /// No description provided for @followCreatorCta.
  ///
  /// In en, this message translates to:
  /// **'Follow creator'**
  String get followCreatorCta;

  /// No description provided for @linkOpeningDirect.
  ///
  /// In en, this message translates to:
  /// **'Opening {url}…'**
  String linkOpeningDirect(Object url);

  /// No description provided for @drawerSectionLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get drawerSectionLegal;

  /// No description provided for @membershipLockedMessage.
  ///
  /// In en, this message translates to:
  /// **'This section is available after you become a creator.'**
  String get membershipLockedMessage;

  /// No description provided for @navMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get navMenu;

  /// No description provided for @membershipCreatorPackagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Creator packages'**
  String get membershipCreatorPackagesTitle;

  /// No description provided for @membershipFollowerInfo.
  ///
  /// In en, this message translates to:
  /// **'Premium followers remove ads and unlock link history.'**
  String get membershipFollowerInfo;

  /// No description provided for @drawerTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get drawerTerms;

  /// No description provided for @linkViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get linkViewDetails;

  /// No description provided for @followCreatorSuccess.
  ///
  /// In en, this message translates to:
  /// **'Now following {name}'**
  String followCreatorSuccess(Object name);

  /// No description provided for @drawerAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get drawerAnnouncements;

  /// No description provided for @drawerFaq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get drawerFaq;

  /// No description provided for @drawerSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get drawerSectionAccount;

  /// No description provided for @drawerContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get drawerContact;

  /// No description provided for @subscriptionCreatorPro.
  ///
  /// In en, this message translates to:
  /// **'Creator • Pro'**
  String get subscriptionCreatorPro;

  /// No description provided for @subscriptionFollowerFree.
  ///
  /// In en, this message translates to:
  /// **'Follower • Free'**
  String get subscriptionFollowerFree;

  /// No description provided for @userTypeFollower.
  ///
  /// In en, this message translates to:
  /// **'Follower'**
  String get userTypeFollower;

  /// No description provided for @subscriptionFollowerPremium.
  ///
  /// In en, this message translates to:
  /// **'Follower • Premium'**
  String get subscriptionFollowerPremium;

  /// No description provided for @userTypeCreator.
  ///
  /// In en, this message translates to:
  /// **'Creator'**
  String get userTypeCreator;

  /// No description provided for @subscriptionCreatorStandard.
  ///
  /// In en, this message translates to:
  /// **'Creator • Standard'**
  String get subscriptionCreatorStandard;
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
      <String>['en', 'es', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
