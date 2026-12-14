// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Heplink';

  @override
  String get appTagline =>
      'Haz que cada enlace de las historias sea accesible al instante.';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionSkip => 'Omitir';

  @override
  String get actionDone => 'Listo';

  @override
  String get actionBack => 'Atrás';

  @override
  String get actionLanguage => 'Idioma';

  @override
  String get actionTheme => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageSpanish => 'Español';

  @override
  String get onboardingHeroTitle =>
      'Los enlaces no deben quedarse atrapados en las historias';

  @override
  String get onboardingHeroSubtitle =>
      'Captura pantallas, revela cada URL y navega sin fricción.';

  @override
  String get onboardingStepCapture => 'Captura o importa al instante';

  @override
  String get onboardingStepDetect => 'Detecta cada enlace';

  @override
  String get onboardingStepManage => 'Gestiona y comparte con inteligencia';

  @override
  String get onboardingPrimaryCta => 'Explorar';

  @override
  String get shellHome => 'Descubrir';

  @override
  String get shellScan => 'Escanear';

  @override
  String get shellHistory => 'Historial';

  @override
  String get shellCreator => 'Creador';

  @override
  String get shellProfile => 'Perfil';

  @override
  String get placeholderUnderConstruction =>
      'Esta pantalla se está creando con magia Liquid Glass.';

  @override
  String get placeholderComingSoon => 'Muy pronto';

  @override
  String get settingsTitle => 'Preferencias';

  @override
  String get settingsLocale => 'Idioma de la app';

  @override
  String get settingsTheme => 'Apariencia';

  @override
  String get linkWatchAd => 'Ver anuncio para abrir';

  @override
  String get linkAdPlaceholder => 'Espacio publicitario';

  @override
  String linkOpeningAfterAd(Object url) {
    return 'Abriendo $url tras el anuncio…';
  }

  @override
  String get drawerCreatorHub => 'Centro de creadores';

  @override
  String get drawerNotifications => 'Notificaciones';

  @override
  String get drawerContentManager => 'Gestión de contenido';

  @override
  String get drawerMembership => 'Planes de membresía';

  @override
  String get membershipCreatorInfo =>
      'Creator Pro desbloquea analíticas, seguimiento y ventajas premium.';

  @override
  String get linkStatusPaused => 'Pausado';

  @override
  String get drawerSectionApp => 'Aplicación';

  @override
  String get drawerProfile => 'Perfil';

  @override
  String get linkOpenDirect => 'Abrir enlace';

  @override
  String get drawerKvkk => 'Privacidad y protección de datos';

  @override
  String get drawerAbout => 'Acerca de';

  @override
  String get drawerSettings => 'Ajustes';

  @override
  String linkFollowSuccess(Object name) {
    return 'Ahora sigues a $name';
  }

  @override
  String get drawerSectionSupport => 'Soporte';

  @override
  String get linkDetailsTitle => 'Detalles del enlace';

  @override
  String get membershipUpgradePrompt => 'Explora paquetes para creadores';

  @override
  String get membershipRequiresCreator =>
      'Hazte creador para acceder a estos menús.';

  @override
  String get membershipFollowerPackagesTitle => 'Paquetes para seguidores';

  @override
  String get followCreatorCta => 'Seguir creador';

  @override
  String linkOpeningDirect(Object url) {
    return 'Abriendo $url…';
  }

  @override
  String get drawerSectionLegal => 'Legal';

  @override
  String get membershipLockedMessage =>
      'Esta sección estará disponible cuando seas creador.';

  @override
  String get navMenu => 'Menú';

  @override
  String get membershipCreatorPackagesTitle => 'Paquetes para creadores';

  @override
  String get membershipFollowerInfo =>
      'Los seguidores Premium eliminan anuncios y desbloquean el historial de enlaces.';

  @override
  String get drawerTerms => 'Términos de uso';

  @override
  String get linkViewDetails => 'Ver detalles';

  @override
  String followCreatorSuccess(Object name) {
    return 'Ahora sigues a $name';
  }

  @override
  String get drawerAnnouncements => 'Anuncios';

  @override
  String get drawerFaq => 'Preguntas frecuentes';

  @override
  String get drawerSectionAccount => 'Cuenta';

  @override
  String get drawerContact => 'Contacto';

  @override
  String get subscriptionCreatorPro => 'Creador • Pro';

  @override
  String get subscriptionFollowerFree => 'Seguidor • Gratis';

  @override
  String get userTypeFollower => 'Seguidor';

  @override
  String get subscriptionFollowerPremium => 'Seguidor • Premium';

  @override
  String get userTypeCreator => 'Creador';

  @override
  String get subscriptionCreatorStandard => 'Creador • Estándar';
}
