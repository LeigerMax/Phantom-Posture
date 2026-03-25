import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen_l10n/app_localizations.dart';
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
    Locale('fr'),
  ];

  /// Le titre de l'application
  ///
  /// In fr, this message translates to:
  /// **'Phantom Posture'**
  String get appTitle;

  /// Salutation
  ///
  /// In fr, this message translates to:
  /// **'Bonjour !'**
  String get hello;

  /// Question d'accueil du dashboard
  ///
  /// In fr, this message translates to:
  /// **'Comment va ta posture ?'**
  String get howIsYourPosture;

  /// Titre de la page paramètres
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settings;

  /// Bouton pour passer l'onboarding
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get skip;

  /// Bouton suivant
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get next;

  /// Bouton pour démarrer
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get start;

  /// Titre étape 1 onboarding
  ///
  /// In fr, this message translates to:
  /// **'Ta posture compte'**
  String get onboardingTitle1;

  /// Description étape 1 onboarding
  ///
  /// In fr, this message translates to:
  /// **'Rester assis longtemps peut provoquer douleurs et fatigue.'**
  String get onboardingDesc1;

  /// Titre étape 2 onboarding
  ///
  /// In fr, this message translates to:
  /// **'Rappels intelligents'**
  String get onboardingTitle2;

  /// Description étape 2 onboarding
  ///
  /// In fr, this message translates to:
  /// **'Des notifications légères pour t\'aider à te redresser.'**
  String get onboardingDesc2;

  /// Titre étape 3 onboarding
  ///
  /// In fr, this message translates to:
  /// **'Moins avec le temps'**
  String get onboardingTitle3;

  /// Description étape 3 onboarding
  ///
  /// In fr, this message translates to:
  /// **'Plus tu progresses, moins tu reçois de rappels.'**
  String get onboardingDesc3;

  /// Titre étape 4 onboarding
  ///
  /// In fr, this message translates to:
  /// **'Tu gardes le contrôle'**
  String get onboardingTitle4;

  /// Description étape 4 onboarding
  ///
  /// In fr, this message translates to:
  /// **'Tu peux ajuster ou arrêter les rappels à tout moment.'**
  String get onboardingDesc4;

  /// Titre de la page de sélection du rythme
  ///
  /// In fr, this message translates to:
  /// **'Choisis ton rythme'**
  String get chooseYourRhythm;

  /// Description de la page de sélection du rythme
  ///
  /// In fr, this message translates to:
  /// **'Tu pourras toujours le changer dans les paramètres.'**
  String get chooseRhythmDescription;

  /// Rythme doux
  ///
  /// In fr, this message translates to:
  /// **'Soft'**
  String get rhythmSoft;

  /// Rythme normal
  ///
  /// In fr, this message translates to:
  /// **'Normal'**
  String get rhythmNormal;

  /// Rythme intensif
  ///
  /// In fr, this message translates to:
  /// **'Intensif'**
  String get rhythmIntensive;

  /// Rythme personnalisé
  ///
  /// In fr, this message translates to:
  /// **'Personnalisé'**
  String get rhythmCustom;

  /// Nombre de rappels par jour
  ///
  /// In fr, this message translates to:
  /// **'{count} rappels par jour'**
  String remindersPerDay(int count);

  /// Description du rythme personnalisé
  ///
  /// In fr, this message translates to:
  /// **'Nombre personnalisé'**
  String get customRemindersPerDay;

  /// Label pour le nombre de jours
  ///
  /// In fr, this message translates to:
  /// **'Jours depuis le début'**
  String get daysSinceStart;

  /// Label pour les rappels du jour
  ///
  /// In fr, this message translates to:
  /// **'Rappels aujourd\'hui'**
  String get todayReminders;

  /// Label pour le rythme actuel
  ///
  /// In fr, this message translates to:
  /// **'Rythme actuel'**
  String get currentRhythm;

  /// Section notifications
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// Label du rythme actuel
  ///
  /// In fr, this message translates to:
  /// **'Rythme actuel'**
  String get currentRhythmLabel;

  /// Action de changer le rythme
  ///
  /// In fr, this message translates to:
  /// **'Changer le rythme'**
  String get changeRhythm;

  /// Son des notifications activé
  ///
  /// In fr, this message translates to:
  /// **'Son activé'**
  String get soundEnabled;

  /// Vibration des notifications activée
  ///
  /// In fr, this message translates to:
  /// **'Vibration activée'**
  String get vibrationEnabled;

  /// Mode silencieux
  ///
  /// In fr, this message translates to:
  /// **'Mode silencieux'**
  String get silentMode;

  /// Description du mode silencieux
  ///
  /// In fr, this message translates to:
  /// **'Pas de notifications pendant ces heures'**
  String get silentModeDescription;

  /// Message de confirmation changement de rythme
  ///
  /// In fr, this message translates to:
  /// **'Rythme changé : {rhythm}'**
  String rhythmChanged(String rhythm);

  /// Horaires du mode silencieux
  ///
  /// In fr, this message translates to:
  /// **'Mode silencieux : {start}h - {end}h'**
  String silentModeSchedule(int start, int end);

  /// Titre de la sélection du rythme
  ///
  /// In fr, this message translates to:
  /// **'Sélectionne un rythme'**
  String get selectRhythm;

  /// Bouton de confirmation
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirm;

  /// Bouton d'annulation
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// Titre du dialogue personnalisé
  ///
  /// In fr, this message translates to:
  /// **'Nombre de rappels par jour'**
  String get customCountDialogTitle;

  /// Description du dialogue personnalisé
  ///
  /// In fr, this message translates to:
  /// **'Combien de fois veux-tu être rappelé ?'**
  String get customCountDialogDescription;

  /// Action de configurer le mode silencieux
  ///
  /// In fr, this message translates to:
  /// **'Configurer mode silencieux'**
  String get configureSilentMode;

  /// Heure de début du mode silencieux
  ///
  /// In fr, this message translates to:
  /// **'Début du mode silencieux'**
  String get silentModeStart;

  /// Heure de fin du mode silencieux
  ///
  /// In fr, this message translates to:
  /// **'Fin du mode silencieux'**
  String get silentModeEnd;

  /// Label jours
  ///
  /// In fr, this message translates to:
  /// **'Jours'**
  String get days;

  /// Label rythme
  ///
  /// In fr, this message translates to:
  /// **'Rythme'**
  String get rhythm;

  /// Titre section info
  ///
  /// In fr, this message translates to:
  /// **'Le saviez-vous ?'**
  String get didYouKnow;

  /// Information sur la posture
  ///
  /// In fr, this message translates to:
  /// **'Une bonne posture améliore la respiration et réduit la fatigue.'**
  String get postureInfo;

  /// Description du rythme doux
  ///
  /// In fr, this message translates to:
  /// **'Équilibré, recommandé'**
  String get rhythmSoftDescription;

  /// Description du rythme normal
  ///
  /// In fr, this message translates to:
  /// **'Peu de rappels, très discret'**
  String get rhythmNormalDescription;

  /// Description du rythme intensif
  ///
  /// In fr, this message translates to:
  /// **'Apprentissage rapide'**
  String get rhythmIntensiveDescription;

  /// Description du rythme personnalisé
  ///
  /// In fr, this message translates to:
  /// **'Définis ton propre rythme'**
  String get rhythmCustomDescription;

  /// Texte à configurer
  ///
  /// In fr, this message translates to:
  /// **'À configurer'**
  String get toBeConfigured;

  /// Bouton continuer
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get continueButton;

  /// Son des notifications
  ///
  /// In fr, this message translates to:
  /// **'Son des notifications'**
  String get notificationSound;

  /// Son activé
  ///
  /// In fr, this message translates to:
  /// **'Activé'**
  String get notificationSoundActive;

  /// Vibration
  ///
  /// In fr, this message translates to:
  /// **'Vibration'**
  String get vibration;

  /// Vibration activée
  ///
  /// In fr, this message translates to:
  /// **'Activée'**
  String get vibrationActive;

  /// Section langue
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get language;

  /// Langue de l'application
  ///
  /// In fr, this message translates to:
  /// **'Langue de l\'application'**
  String get appLanguage;

  /// Langue système
  ///
  /// In fr, this message translates to:
  /// **'Système'**
  String get languageSystem;

  /// Français
  ///
  /// In fr, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// Anglais
  ///
  /// In fr, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Section informations
  ///
  /// In fr, this message translates to:
  /// **'Informations'**
  String get information;

  /// À propos
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get about;

  /// Numéro de version
  ///
  /// In fr, this message translates to:
  /// **'Version {version}'**
  String version(String version);

  /// Titre sélecteur de langue
  ///
  /// In fr, this message translates to:
  /// **'Choisir la langue'**
  String get chooseLanguage;

  /// Option langue système
  ///
  /// In fr, this message translates to:
  /// **'Langue du système'**
  String get systemLanguage;

  /// Description option langue système
  ///
  /// In fr, this message translates to:
  /// **'Utiliser la langue de votre appareil'**
  String get useDeviceLanguage;

  /// Description option thème système
  ///
  /// In fr, this message translates to:
  /// **'Utiliser l\'apparence de votre appareil'**
  String get useDeviceTheme;

  /// Message succès changement langue
  ///
  /// In fr, this message translates to:
  /// **'Langue changée avec succès'**
  String get languageChanged;

  /// Badge recommandé
  ///
  /// In fr, this message translates to:
  /// **'Recommandé'**
  String get recommended;

  /// Texte rappels planifiés
  ///
  /// In fr, this message translates to:
  /// **'rappels planifiés'**
  String get plannedReminders;

  /// Aujourd'hui
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get today;

  /// Titre statistiques
  ///
  /// In fr, this message translates to:
  /// **'Tes statistiques'**
  String get yourStats;

  /// Rythme des rappels
  ///
  /// In fr, this message translates to:
  /// **'Rythme des rappels'**
  String get notificationRhythm;

  /// Bouton pour réinitialiser la progression (jour 1)
  ///
  /// In fr, this message translates to:
  /// **'Remettre le compteur à zéro'**
  String get resetProgress;

  /// Titre du dialogue de confirmation de réinitialisation
  ///
  /// In fr, this message translates to:
  /// **'Remettre à zéro ?'**
  String get resetProgressConfirmTitle;

  /// Description du dialogue de confirmation
  ///
  /// In fr, this message translates to:
  /// **'Ton parcours recommencera au jour 1. Ton rythme actuel sera conservé.'**
  String get resetProgressConfirmDescription;

  /// Message de succès lors de la réinitialisation
  ///
  /// In fr, this message translates to:
  /// **'Compteur remis à zéro'**
  String get progressResetSuccess;

  /// Titre de la section thème
  ///
  /// In fr, this message translates to:
  /// **'Thème'**
  String get theme;

  /// Sélecteur de mode d'affichage
  ///
  /// In fr, this message translates to:
  /// **'Mode d\'affichage'**
  String get themeMode;

  /// Thème système
  ///
  /// In fr, this message translates to:
  /// **'Système'**
  String get themeSystem;

  /// Thème clair
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get themeLight;

  /// Thème sombre
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get themeDark;

  /// Titre du bouton pour tester une notification
  ///
  /// In fr, this message translates to:
  /// **'Tester les notifications'**
  String get testNotificationTitle;

  /// Description du bouton pour tester une notification
  ///
  /// In fr, this message translates to:
  /// **'Envoie une notification immédiate'**
  String get testNotificationDescription;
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
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
