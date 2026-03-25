// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Phantom Posture';

  @override
  String get hello => 'Bonjour !';

  @override
  String get howIsYourPosture => 'Comment va ta posture ?';

  @override
  String get settings => 'Paramètres';

  @override
  String get skip => 'Passer';

  @override
  String get next => 'Suivant';

  @override
  String get start => 'Commencer';

  @override
  String get onboardingTitle1 => 'Ta posture compte';

  @override
  String get onboardingDesc1 =>
      'Rester assis longtemps peut provoquer douleurs et fatigue.';

  @override
  String get onboardingTitle2 => 'Rappels intelligents';

  @override
  String get onboardingDesc2 =>
      'Des notifications légères pour t\'aider à te redresser.';

  @override
  String get onboardingTitle3 => 'Moins avec le temps';

  @override
  String get onboardingDesc3 =>
      'Plus tu progresses, moins tu reçois de rappels.';

  @override
  String get onboardingTitle4 => 'Tu gardes le contrôle';

  @override
  String get onboardingDesc4 =>
      'Tu peux ajuster ou arrêter les rappels à tout moment.';

  @override
  String get chooseYourRhythm => 'Choisis ton rythme';

  @override
  String get chooseRhythmDescription =>
      'Tu pourras toujours le changer dans les paramètres.';

  @override
  String get rhythmSoft => 'Soft';

  @override
  String get rhythmNormal => 'Normal';

  @override
  String get rhythmIntensive => 'Intensif';

  @override
  String get rhythmCustom => 'Personnalisé';

  @override
  String remindersPerDay(int count) {
    return '$count rappels par jour';
  }

  @override
  String get customRemindersPerDay => 'Nombre personnalisé';

  @override
  String get daysSinceStart => 'Jours depuis le début';

  @override
  String get todayReminders => 'Rappels aujourd\'hui';

  @override
  String get currentRhythm => 'Rythme actuel';

  @override
  String get notifications => 'Notifications';

  @override
  String get currentRhythmLabel => 'Rythme actuel';

  @override
  String get changeRhythm => 'Changer le rythme';

  @override
  String get soundEnabled => 'Son activé';

  @override
  String get vibrationEnabled => 'Vibration activée';

  @override
  String get silentMode => 'Mode silencieux';

  @override
  String get silentModeDescription => 'Pas de notifications pendant ces heures';

  @override
  String rhythmChanged(String rhythm) {
    return 'Rythme changé : $rhythm';
  }

  @override
  String silentModeSchedule(int start, int end) {
    return 'Mode silencieux : ${start}h - ${end}h';
  }

  @override
  String get selectRhythm => 'Sélectionne un rythme';

  @override
  String get confirm => 'Confirmer';

  @override
  String get cancel => 'Annuler';

  @override
  String get customCountDialogTitle => 'Nombre de rappels par jour';

  @override
  String get customCountDialogDescription =>
      'Combien de fois veux-tu être rappelé ?';

  @override
  String get configureSilentMode => 'Configurer mode silencieux';

  @override
  String get silentModeStart => 'Début du mode silencieux';

  @override
  String get silentModeEnd => 'Fin du mode silencieux';

  @override
  String get days => 'Jours';

  @override
  String get rhythm => 'Rythme';

  @override
  String get didYouKnow => 'Le saviez-vous ?';

  @override
  String get postureInfo =>
      'Une bonne posture améliore la respiration et réduit la fatigue.';

  @override
  String get rhythmSoftDescription => 'Équilibré, recommandé';

  @override
  String get rhythmNormalDescription => 'Peu de rappels, très discret';

  @override
  String get rhythmIntensiveDescription => 'Apprentissage rapide';

  @override
  String get rhythmCustomDescription => 'Définis ton propre rythme';

  @override
  String get toBeConfigured => 'À configurer';

  @override
  String get continueButton => 'Continuer';

  @override
  String get notificationSound => 'Son des notifications';

  @override
  String get notificationSoundActive => 'Activé';

  @override
  String get vibration => 'Vibration';

  @override
  String get vibrationActive => 'Activée';

  @override
  String get language => 'Langue';

  @override
  String get appLanguage => 'Langue de l\'application';

  @override
  String get languageSystem => 'Système';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'English';

  @override
  String get information => 'Informations';

  @override
  String get about => 'À propos';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get chooseLanguage => 'Choisir la langue';

  @override
  String get systemLanguage => 'Langue du système';

  @override
  String get useDeviceLanguage => 'Utiliser la langue de votre appareil';

  @override
  String get useDeviceTheme => 'Utiliser l\'apparence de votre appareil';

  @override
  String get languageChanged => 'Langue changée avec succès';

  @override
  String get recommended => 'Recommandé';

  @override
  String get plannedReminders => 'rappels planifiés';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get yourStats => 'Tes statistiques';

  @override
  String get notificationRhythm => 'Rythme des rappels';

  @override
  String get resetProgress => 'Remettre le compteur à zéro';

  @override
  String get resetProgressConfirmTitle => 'Remettre à zéro ?';

  @override
  String get resetProgressConfirmDescription =>
      'Ton parcours recommencera au jour 1. Ton rythme actuel sera conservé.';

  @override
  String get progressResetSuccess => 'Compteur remis à zéro';

  @override
  String get theme => 'Thème';

  @override
  String get themeMode => 'Mode d\'affichage';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get testNotificationTitle => 'Tester les notifications';

  @override
  String get testNotificationDescription => 'Envoie une notification immédiate';
}
