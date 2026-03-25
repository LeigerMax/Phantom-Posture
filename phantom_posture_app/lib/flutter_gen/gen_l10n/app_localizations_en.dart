// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Phantom Posture';

  @override
  String get hello => 'Hello!';

  @override
  String get howIsYourPosture => 'How\'s your posture?';

  @override
  String get settings => 'Settings';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get start => 'Start';

  @override
  String get onboardingTitle1 => 'Your posture matters';

  @override
  String get onboardingDesc1 =>
      'Sitting for long periods can cause pain and fatigue.';

  @override
  String get onboardingTitle2 => 'Smart reminders';

  @override
  String get onboardingDesc2 =>
      'Gentle notifications to help you straighten up.';

  @override
  String get onboardingTitle3 => 'Less over time';

  @override
  String get onboardingDesc3 =>
      'The more you progress, the fewer reminders you receive.';

  @override
  String get onboardingTitle4 => 'You stay in control';

  @override
  String get onboardingDesc4 => 'You can adjust or stop reminders at any time.';

  @override
  String get chooseYourRhythm => 'Choose your rhythm';

  @override
  String get chooseRhythmDescription => 'You can always change it in settings.';

  @override
  String get rhythmSoft => 'Soft';

  @override
  String get rhythmNormal => 'Normal';

  @override
  String get rhythmIntensive => 'Intensive';

  @override
  String get rhythmCustom => 'Custom';

  @override
  String remindersPerDay(int count) {
    return '$count reminders per day';
  }

  @override
  String get customRemindersPerDay => 'Custom number';

  @override
  String get daysSinceStart => 'Days since start';

  @override
  String get todayReminders => 'Today\'s reminders';

  @override
  String get currentRhythm => 'Current rhythm';

  @override
  String get notifications => 'Notifications';

  @override
  String get currentRhythmLabel => 'Current rhythm';

  @override
  String get changeRhythm => 'Change rhythm';

  @override
  String get soundEnabled => 'Sound enabled';

  @override
  String get vibrationEnabled => 'Vibration enabled';

  @override
  String get silentMode => 'Silent mode';

  @override
  String get silentModeDescription => 'No notifications during these hours';

  @override
  String rhythmChanged(String rhythm) {
    return 'Rhythm changed: $rhythm';
  }

  @override
  String silentModeSchedule(int start, int end) {
    return 'Silent mode: ${start}h - ${end}h';
  }

  @override
  String get selectRhythm => 'Select a rhythm';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get customCountDialogTitle => 'Reminders per day';

  @override
  String get customCountDialogDescription =>
      'How often do you want to be reminded?';

  @override
  String get configureSilentMode => 'Configure silent mode';

  @override
  String get silentModeStart => 'Silent mode start';

  @override
  String get silentModeEnd => 'Silent mode end';

  @override
  String get days => 'Days';

  @override
  String get rhythm => 'Rhythm';

  @override
  String get didYouKnow => 'Did you know?';

  @override
  String get postureInfo =>
      'Good posture improves breathing and reduces fatigue.';

  @override
  String get rhythmSoftDescription => 'Balanced, recommended';

  @override
  String get rhythmNormalDescription => 'Few reminders, very discreet';

  @override
  String get rhythmIntensiveDescription => 'Fast learning';

  @override
  String get rhythmCustomDescription => 'Define your own rhythm';

  @override
  String get toBeConfigured => 'To be configured';

  @override
  String get continueButton => 'Continue';

  @override
  String get notificationSound => 'Notification sound';

  @override
  String get notificationSoundActive => 'Active';

  @override
  String get vibration => 'Vibration';

  @override
  String get vibrationActive => 'Active';

  @override
  String get language => 'Language';

  @override
  String get appLanguage => 'App language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'English';

  @override
  String get information => 'Information';

  @override
  String get about => 'About';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get systemLanguage => 'System language';

  @override
  String get useDeviceLanguage => 'Use your device language';

  @override
  String get useDeviceTheme => 'Use device appearance';

  @override
  String get languageChanged => 'Language changed successfully';

  @override
  String get recommended => 'Recommended';

  @override
  String get plannedReminders => 'planned reminders';

  @override
  String get today => 'Today';

  @override
  String get yourStats => 'Your statistics';

  @override
  String get notificationRhythm => 'Reminder rhythm';

  @override
  String get resetProgress => 'Reset progress';

  @override
  String get resetProgressConfirmTitle => 'Reset progress?';

  @override
  String get resetProgressConfirmDescription =>
      'This will restart your journey from day 1. Your customized rhythm will be kept.';

  @override
  String get progressResetSuccess => 'Counter reset to zero';

  @override
  String get theme => 'Theme';

  @override
  String get themeMode => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get testNotificationTitle => 'Test notifications';

  @override
  String get testNotificationDescription => 'Sends an immediate notification';
}
