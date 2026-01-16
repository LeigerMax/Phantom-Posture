import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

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
/// To configure the locales supported by your app, you'll need to edit this
/// file.
///
/// First, open your project's ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project's Runner folder.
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

  /// No description provided for @appTitle.
  ///
  /// In fr, this message translates to:
  /// **'Phantom Posture'**
  String get appTitle;

  /// No description provided for @hello.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour !'**
  String get hello;

  /// No description provided for @howIsYourPosture.
  ///
  /// In fr, this message translates to:
  /// **'Comment va ta posture ?'**
  String get howIsYourPosture;

  /// No description provided for @settings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settings;

  /// No description provided for @skip.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get next;

  /// No description provided for @start.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get start;

  /// No description provided for @onboardingTitle1.
  ///
  /// In fr, this message translates to:
  /// **'Ta posture compte'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In fr, this message translates to:
  /// **'Rester assis longtemps peut provoquer douleurs et fatigue.'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In fr, this message translates to:
  /// **'Rappels intelligents'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In fr, this message translates to:
  /// **'Des notifications légères pour t'aider à te redresser.'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In fr, this message translates to:
  /// **'Moins avec le temps'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In fr, this message translates to:
  /// **'Plus tu progresses, moins tu reçois de rappels.'**
  String get onboardingDesc3;

  /// No description provided for @onboardingTitle4.
  ///
  /// In fr, this message translates to:
  /// **'Tu gardes le contrôle'**
  String get onboardingTitle4;

  /// No description provided for @onboardingDesc4.
  ///
  /// In fr, this message translates to:
  /// **'Tu peux ajuster ou arrêter les rappels à tout moment.'**
  String get onboardingDesc4;

  /// No description provided for @chooseYourRhythm.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ton rythme'**
  String get chooseYourRhythm;

  /// No description provided for @chooseRhythmDescription.
  ///
  /// In fr, this message translates to:
  /// **'Tu pourras toujours le changer dans les paramètres.'**
  String get chooseRhythmDescription;

  /// No description provided for @rhythmSoft.
  ///
  /// In fr, this message translates to:
  /// **'Soft'**
  String get rhythmSoft;

  /// No description provided for @rhythmNormal.
  ///
  /// In fr, this message translates to:
  /// **'Normal'**
  String get rhythmNormal;

  /// No description provided for @rhythmIntensive.
  ///
  /// In fr, this message translates to:
  /// **'Intensif'**
  String get rhythmIntensive;

  /// No description provided for @rhythmCustom.
  ///
  /// In fr, this message translates to:
  /// **'Personnalisé'**
  String get rhythmCustom;

  /// No description provided for @remindersPerDay.
  ///
  /// In fr, this message translates to:
  /// **'{count} rappels par jour'**
  String remindersPerDay(int count);

  /// No description provided for @customRemindersPerDay.
  ///
  /// In fr, this message translates to:
  /// **'Nombre personnalisé'**
  String get customRemindersPerDay;

  /// No description provided for @daysSinceStart.
  ///
  /// In fr, this message translates to:
  /// **'Jours depuis le début'**
  String get daysSinceStart;

  /// No description provided for @todayReminders.
  ///
  /// In fr, this message translates to:
  /// **'Rappels aujourd'hui'**
  String get todayReminders;

  /// No description provided for @currentRhythm.
  ///
  /// In fr, this message translates to:
  /// **'Rythme actuel'**
  String get currentRhythm;

  /// No description provided for @notifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @currentRhythmLabel.
  ///
  /// In fr, this message translates to:
  /// **'Rythme actuel'**
  String get currentRhythmLabel;

  /// No description provided for @changeRhythm.
  ///
  /// In fr, this message translates to:
  /// **'Changer le rythme'**
  String get changeRhythm;

  /// No description provided for @soundEnabled.
  ///
  /// In fr, this message translates to:
  /// **'Son activé'**
  String get soundEnabled;

  /// No description provided for @vibrationEnabled.
  ///
  /// In fr, this message translates to:
  /// **'Vibration activée'**
  String get vibrationEnabled;

  /// No description provided for @silentMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode silencieux'**
  String get silentMode;

  /// No description provided for @silentModeDescription.
  ///
  /// In fr, this message translates to:
  /// **'Pas de notifications pendant ces heures'**
  String get silentModeDescription;

  /// No description provided for @rhythmChanged.
  ///
  /// In fr, this message translates to:
  /// **'Rythme changé : {rhythm}'**
  String rhythmChanged(String rhythm);

  /// No description provided for @silentModeSchedule.
  ///
  /// In fr, this message translates to:
  /// **'Mode silencieux : {start}h - {end}h'**
  String silentModeSchedule(int start, int end);

  /// No description provided for @selectRhythm.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionne un rythme'**
  String get selectRhythm;

  /// No description provided for @confirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @customCountDialogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de rappels par jour'**
  String get customCountDialogTitle;

  /// No description provided for @customCountDialogDescription.
  ///
  /// In fr, this message translates to:
  /// **'Combien de fois veux-tu être rappelé ?'**
  String get customCountDialogDescription;

  /// No description provided for @configureSilentMode.
  ///
  /// In fr, this message translates to:
  /// **'Configurer mode silencieux'**
  String get configureSilentMode;

  /// No description provided for @silentModeStart.
  ///
  /// In fr, this message translates to:
  /// **'Début du mode silencieux'**
  String get silentModeStart;

  /// No description provided for @silentModeEnd.
  ///
  /// In fr, this message translates to:
  /// **'Fin du mode silencieux'**
  String get silentModeEnd;

  /// No description provided for @days.
  ///
  /// In fr, this message translates to:
  /// **'Jours'**
  String get days;

  /// No description provided for @rhythm.
  ///
  /// In fr, this message translates to:
  /// **'Rythme'**
  String get rhythm;

  /// No description provided for @didYouKnow.
  ///
  /// In fr, this message translates to:
  /// **'Le saviez-vous ?'**
  String get didYouKnow;

  /// No description provided for @postureInfo.
  ///
  /// In fr, this message translates to:
  /// **'Une bonne posture améliore la respiration et réduit la fatigue.'**
  String get postureInfo;

  /// No description provided for @rhythmSoftDescription.
  ///
  /// In fr, this message translates to:
  /// **'Équilibré, recommandé'**
  String get rhythmSoftDescription;

  /// No description provided for @rhythmNormalDescription.
  ///
  /// In fr, this message translates to:
  /// **'Peu de rappels, très discret'**
  String get rhythmNormalDescription;

  /// No description provided for @rhythmIntensiveDescription.
  ///
  /// In fr, this message translates to:
  /// **'Apprentissage rapide'**
  String get rhythmIntensiveDescription;

  /// No description provided for @rhythmCustomDescription.
  ///
  /// In fr, this message translates to:
  /// **'Définis ton propre rythme'**
  String get rhythmCustomDescription;

  /// No description provided for @toBeConfigured.
  ///
  /// In fr, this message translates to:
  /// **'À configurer'**
  String get toBeConfigured;

  /// No description provided for @continueButton.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get continueButton;

  /// No description provided for @notificationSound.
  ///
  /// In fr, this message translates to:
  /// **'Son des notifications'**
  String get notificationSound;

  /// No description provided for @notificationSoundActive.
  ///
  /// In fr, this message translates to:
  /// **'Activé'**
  String get notificationSoundActive;

  /// No description provided for @vibration.
  ///
  /// In fr, this message translates to:
  /// **'Vibration'**
  String get vibration;

  /// No description provided for @vibrationActive.
  ///
  /// In fr, this message translates to:
  /// **'Activée'**
  String get vibrationActive;

  /// No description provided for @language.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get language;

  /// No description provided for @appLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue de l\'application'**
  String get appLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In fr, this message translates to:
  /// **'Système'**
  String get languageSystem;

  /// No description provided for @languageFrench.
  ///
  /// In fr, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageEnglish.
  ///
  /// In fr, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @information.
  ///
  /// In fr, this message translates to:
  /// **'Informations'**
  String get information;

  /// No description provided for @about.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get about;

  /// No description provided for @version.
  ///
  /// In fr, this message translates to:
  /// **'Version {version}'**
  String version(String version);

  /// No description provided for @chooseLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la langue'**
  String get chooseLanguage;

  /// No description provided for @systemLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue du système'**
  String get systemLanguage;

  /// No description provided for @useDeviceLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser la langue de votre appareil'**
  String get useDeviceLanguage;

  /// No description provided for @languageChanged.
  ///
  /// In fr, this message translates to:
  /// **'Langue changée avec succès'**
  String get languageChanged;

  /// No description provided for @recommended.
  ///
  /// In fr, this message translates to:
  /// **'Recommandé'**
  String get recommended;

  /// No description provided for @plannedReminders.
  ///
  /// In fr, this message translates to:
  /// **'rappels planifiés'**
  String get plannedReminders;

  /// No description provided for @today.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get today;

  /// No description provided for @yourStats.
  ///
  /// In fr, this message translates to:
  /// **'Tes statistiques'**
  String get yourStats;

  /// No description provided for @notificationRhythm.
  ///
  /// In fr, this message translates to:
  /// **'Rythme des rappels'**
  String get notificationRhythm;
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
