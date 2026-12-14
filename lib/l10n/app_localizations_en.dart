// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Heplink';

  @override
  String get appTagline => 'Make every story link instantly reachable.';

  @override
  String get actionContinue => 'Continue';

  @override
  String get actionSkip => 'Skip';

  @override
  String get actionDone => 'Done';

  @override
  String get actionBack => 'Back';

  @override
  String get actionLanguage => 'Language';

  @override
  String get actionTheme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageSpanish => 'Español';

  @override
  String get onboardingHeroTitle => 'Links should never stay stuck in stories';

  @override
  String get onboardingHeroSubtitle =>
      'Capture screenshots, surface every URL, and navigate without friction.';

  @override
  String get onboardingStepCapture => 'Capture or import instantly';

  @override
  String get onboardingStepDetect => 'Detect every link';

  @override
  String get onboardingStepManage => 'Manage and share smartly';

  @override
  String get onboardingPrimaryCta => 'Let’s explore';

  @override
  String get shellHome => 'Discover';

  @override
  String get shellScan => 'Scan';

  @override
  String get shellHistory => 'History';

  @override
  String get shellCreator => 'Creator';

  @override
  String get shellProfile => 'Profile';

  @override
  String get placeholderUnderConstruction =>
      'This screen is being crafted with Liquid Glass magic.';

  @override
  String get placeholderComingSoon => 'Stay tuned!';

  @override
  String get settingsTitle => 'Preferences';

  @override
  String get settingsLocale => 'App language';

  @override
  String get settingsTheme => 'Appearance';

  @override
  String get linkWatchAd => 'Watch ad to open';

  @override
  String get linkAdPlaceholder => 'Advertisement placeholder';

  @override
  String linkOpeningAfterAd(Object url) {
    return 'Opening $url after the ad…';
  }

  @override
  String get drawerCreatorHub => 'Creator hub';

  @override
  String get drawerNotifications => 'Notifications';

  @override
  String get drawerContentManager => 'Content management';

  @override
  String get drawerMembership => 'Membership plans';

  @override
  String get membershipCreatorInfo =>
      'Creator Pro unlocks analytics, tracking and premium perks.';

  @override
  String get linkStatusPaused => 'Paused';

  @override
  String get drawerSectionApp => 'Application';

  @override
  String get drawerProfile => 'Profile';

  @override
  String get linkOpenDirect => 'Open link';

  @override
  String get drawerKvkk => 'Privacy & KVKK';

  @override
  String get drawerAbout => 'About';

  @override
  String get drawerSettings => 'Settings';

  @override
  String linkFollowSuccess(Object name) {
    return 'Now following $name';
  }

  @override
  String get drawerSectionSupport => 'Support';

  @override
  String get linkDetailsTitle => 'Link details';

  @override
  String get membershipUpgradePrompt => 'Explore creator packages';

  @override
  String get membershipRequiresCreator =>
      'Become a creator to access these menus.';

  @override
  String get membershipFollowerPackagesTitle => 'Follower packages';

  @override
  String get followCreatorCta => 'Follow creator';

  @override
  String linkOpeningDirect(Object url) {
    return 'Opening $url…';
  }

  @override
  String get drawerSectionLegal => 'Legal';

  @override
  String get membershipLockedMessage =>
      'This section is available after you become a creator.';

  @override
  String get navMenu => 'Menu';

  @override
  String get membershipCreatorPackagesTitle => 'Creator packages';

  @override
  String get membershipFollowerInfo =>
      'Premium followers remove ads and unlock link history.';

  @override
  String get drawerTerms => 'Terms of use';

  @override
  String get linkViewDetails => 'View details';

  @override
  String followCreatorSuccess(Object name) {
    return 'Now following $name';
  }

  @override
  String get drawerAnnouncements => 'Announcements';

  @override
  String get drawerFaq => 'FAQ';

  @override
  String get drawerSectionAccount => 'Account';

  @override
  String get drawerContact => 'Contact';

  @override
  String get subscriptionCreatorPro => 'Creator • Pro';

  @override
  String get subscriptionFollowerFree => 'Follower • Free';

  @override
  String get userTypeFollower => 'Follower';

  @override
  String get subscriptionFollowerPremium => 'Follower • Premium';

  @override
  String get userTypeCreator => 'Creator';

  @override
  String get subscriptionCreatorStandard => 'Creator • Standard';
}
