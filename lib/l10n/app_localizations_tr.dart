// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Heplink';

  @override
  String get appTagline => 'Hikâyedeki her linke anında ulaş.';

  @override
  String get actionContinue => 'Devam et';

  @override
  String get actionSkip => 'Geç';

  @override
  String get actionDone => 'Tamam';

  @override
  String get actionBack => 'Geri';

  @override
  String get actionLanguage => 'Dil';

  @override
  String get actionTheme => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Aydınlık';

  @override
  String get themeDark => 'Karanlık';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageSpanish => 'Español';

  @override
  String get onboardingHeroTitle => 'Linkler hikâyede kalmasın';

  @override
  String get onboardingHeroSubtitle =>
      'Ekran görüntüsünü yakala, tüm URL\'leri ortaya çıkar ve zahmetsizce gez.';

  @override
  String get onboardingStepCapture => 'Anında yakala veya içe aktar';

  @override
  String get onboardingStepDetect => 'Her linki tespit et';

  @override
  String get onboardingStepManage => 'Akıllıca yönet ve paylaş';

  @override
  String get onboardingPrimaryCta => 'Haydi keşfedelim';

  @override
  String get shellHome => 'Keşfet';

  @override
  String get shellScan => 'Tara';

  @override
  String get shellHistory => 'Geçmiş';

  @override
  String get shellCreator => 'Fenomen';

  @override
  String get shellProfile => 'Profil';

  @override
  String get placeholderUnderConstruction =>
      'Bu ekran Liquid Glass dokunuşuyla hazırlanıyor.';

  @override
  String get placeholderComingSoon => 'Çok yakında!';

  @override
  String get settingsTitle => 'Tercihler';

  @override
  String get settingsLocale => 'Uygulama dili';

  @override
  String get settingsTheme => 'Görünüm';

  @override
  String get linkWatchAd => 'Reklam izle ve aç';

  @override
  String get linkAdPlaceholder => 'Reklam alanı';

  @override
  String linkOpeningAfterAd(Object url) {
    return 'Reklamdan sonra $url açılıyor…';
  }

  @override
  String get drawerCreatorHub => 'Fenomen merkezi';

  @override
  String get drawerNotifications => 'Bildirimler';

  @override
  String get drawerContentManager => 'İçerik yönetimi';

  @override
  String get drawerMembership => 'Üyelik paketleri';

  @override
  String get membershipCreatorInfo =>
      'Creator Pro analitik, takip ve premium ayrıcalıklar sunar.';

  @override
  String get linkStatusPaused => 'Pasif';

  @override
  String get drawerSectionApp => 'Uygulama';

  @override
  String get drawerProfile => 'Profil';

  @override
  String get linkOpenDirect => 'Bağlantıyı aç';

  @override
  String get drawerKvkk => 'Gizlilik & KVKK';

  @override
  String get drawerAbout => 'Hakkında';

  @override
  String get drawerSettings => 'Ayarlar';

  @override
  String linkFollowSuccess(Object name) {
    return '$name fenomenini takip etmeye başladın';
  }

  @override
  String get drawerSectionSupport => 'Destek';

  @override
  String get linkDetailsTitle => 'Bağlantı detayları';

  @override
  String get membershipUpgradePrompt => 'Creator paketlerini keşfet';

  @override
  String get membershipRequiresCreator =>
      'Bu menülere erişmek için içerik üreticisi olmalısın.';

  @override
  String get membershipFollowerPackagesTitle => 'Takipçi paketleri';

  @override
  String get followCreatorCta => 'Fenomeni takip et';

  @override
  String linkOpeningDirect(Object url) {
    return '$url açılıyor…';
  }

  @override
  String get drawerSectionLegal => 'Yasal';

  @override
  String get membershipLockedMessage =>
      'Bu alan içerik üreticisi olduktan sonra açılır.';

  @override
  String get navMenu => 'Menü';

  @override
  String get membershipCreatorPackagesTitle => 'İçerik üreticisi paketleri';

  @override
  String get membershipFollowerInfo =>
      'Premium takipçiler reklamsız deneyim ve link geçmişi erişimi kazanır.';

  @override
  String get drawerTerms => 'Kullanım koşulları';

  @override
  String get linkViewDetails => 'Detayları gör';

  @override
  String followCreatorSuccess(Object name) {
    return '$name fenomenini takip etmeye başladın';
  }

  @override
  String get drawerAnnouncements => 'Duyurular';

  @override
  String get drawerFaq => 'SSS';

  @override
  String get drawerSectionAccount => 'Hesap';

  @override
  String get drawerContact => 'İletişim';

  @override
  String get subscriptionCreatorPro => 'Üretici • Pro';

  @override
  String get subscriptionFollowerFree => 'Takipçi • Ücretsiz';

  @override
  String get userTypeFollower => 'Takipçi';

  @override
  String get subscriptionFollowerPremium => 'Takipçi • Premium';

  @override
  String get userTypeCreator => 'İçerik üreticisi';

  @override
  String get subscriptionCreatorStandard => 'Üretici • Standart';
}
