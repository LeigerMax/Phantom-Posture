import 'package:flutter/material.dart';
import '../../flutter_gen/gen_l10n/app_localizations.dart';
import '../../core/storage/local_storage.dart';
import '../../core/storage/locale_service.dart';
import '../../models/notification_rhythm.dart';
import '../../core/notifications/notification_scheduler.dart';
import '../../widgets/custom_count_dialog.dart';
import '../../widgets/language_selector.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_settings_provider.dart';
import '../../models/user_progress.dart';
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  NotificationRhythm? _currentRhythm;
  bool _isLoading = true;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  int _silentModeStart = 22;
  int _silentModeEnd = 8;
  String _themeMode = 'system';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final rhythm = await LocalStorage.loadRhythm();
    final soundEnabled = await LocalStorage.isSoundEnabled();
    final vibrationEnabled = await LocalStorage.isVibrationEnabled();
    final silentStart = await LocalStorage.getSilentModeStart();
    final silentEnd = await LocalStorage.getSilentModeEnd();
    final themeMode = await LocalStorage.loadThemeMode();

    setState(() {
      _currentRhythm = rhythm;
      _soundEnabled = soundEnabled;
      _vibrationEnabled = vibrationEnabled;
      _silentModeStart = silentStart;
      _silentModeEnd = silentEnd;
      _themeMode = themeMode;
      _isLoading = false;
    });
  }

  Future<void> _changeRhythm() async {
    final newRhythm = await showModalBottomSheet<NotificationRhythm>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _RhythmSelector(currentRhythm: _currentRhythm!),
    );

    if (newRhythm != null && newRhythm != _currentRhythm) {
      setState(() => _isLoading = true);

      // Sauvegarder le nouveau rythme
      await LocalStorage.saveRhythm(newRhythm);

      // Re-planifier les notifications avec le nouveau rythme
      final progress = await LocalStorage.loadProgress();
      await NotificationScheduler.scheduleDay(progress);

      setState(() {
        _currentRhythm = newRhythm;
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 12),
                Text('Rythme changé : ${_getRhythmLabel(newRhythm)}'),
              ],
            ),
            backgroundColor: Theme.of(context).colorScheme.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    }
  }

  Future<void> _configureSilentMode() async {
    final result = await showModalBottomSheet<Map<String, int>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _SilentModeSelector(
        startHour: _silentModeStart,
        endHour: _silentModeEnd,
      ),
    );

    if (result != null) {
      setState(() => _isLoading = true);

      final newStart = result['start']!;
      final newEnd = result['end']!;

      // Sauvegarder les nouvelles heures
      await LocalStorage.setSilentModeStart(newStart);
      await LocalStorage.setSilentModeEnd(newEnd);

      // Re-planifier les notifications avec le nouveau mode silencieux
      final progress = await LocalStorage.loadProgress();
      await NotificationScheduler.scheduleDay(progress);

      setState(() {
        _silentModeStart = newStart;
        _silentModeEnd = newEnd;
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.bedtime, color: Colors.white),
                const SizedBox(width: 12),
                Text('Mode silencieux : ${newStart}h - ${newEnd}h 🌙'),
              ],
            ),
            backgroundColor: Theme.of(context).colorScheme.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    }
  }

  Future<void> _changeLanguage() async {
    final currentLocale = await LocaleService.loadLocale();

    if (!mounted) return;

    final newLocale = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => LanguageSelector(currentLocale: currentLocale),
    );

    if (newLocale != null) {
      if (newLocale == 'system') {
        await LocaleService.clearLocale();
      } else {
        await LocaleService.saveLocale(newLocale);
      }

      if (mounted) {
        // Recharger la langue dans l'application via le Provider
        context.read<AppSettingsProvider>().setLocale(newLocale);

        // Informer l'utilisateur
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(AppLocalizations.of(context)!.languageChanged),
                ),
              ],
            ),
            backgroundColor: Theme.of(context).colorScheme.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> _changeTheme() async {
    final l10n = AppLocalizations.of(context)!;
    
    if (!mounted) return;

    final newTheme = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _ThemeSelector(currentTheme: _themeMode),
    );

    if (newTheme != null && newTheme != _themeMode) {
      if (mounted) {
        context.read<AppSettingsProvider>().setThemeMode(newTheme);

        setState(() {
          _themeMode = newTheme;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
               children: [
                 const Icon(Icons.palette, color: Colors.white),
                 const SizedBox(width: 12),
                 Expanded(
                   child: Text(l10n.themeMode),
                 ),
               ],
            ),
            backgroundColor: Theme.of(context).colorScheme.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> _resetProgress() async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.resetProgressConfirmTitle),
        content: Text(l10n.resetProgressConfirmDescription),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );

    if (confirm == true) {
      if (!mounted) return;
      setState(() => _isLoading = true);

      // Créer une nouvelle progression (repart du jour 1)
      final newProgress = UserProgress.newUser();
      await LocalStorage.saveProgress(newProgress);

      // Re-planifier les notifications avec la nouvelle progression
      await NotificationScheduler.scheduleDay(newProgress);

      if (!mounted) return;
      setState(() => _isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.refresh, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text(l10n.progressResetSuccess),
              ),
            ],
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  String _getRhythmLabel(NotificationRhythm rhythm) {
    final l10n = AppLocalizations.of(context)!;
    switch (rhythm) {
      case NotificationRhythm.soft:
        return l10n.rhythmSoft;
      case NotificationRhythm.normal:
        return l10n.rhythmNormal;
      case NotificationRhythm.intensive:
        return l10n.rhythmIntensive;
      case NotificationRhythm.custom:
        return l10n.rhythmCustom;
    }
  }

  String _getRhythmDescription(NotificationRhythm rhythm) {
    final l10n = AppLocalizations.of(context)!;
    switch (rhythm) {
      case NotificationRhythm.soft:
        return l10n.remindersPerDay(3);
      case NotificationRhythm.normal:
        return l10n.remindersPerDay(6);
      case NotificationRhythm.intensive:
        return l10n.remindersPerDay(9);
      case NotificationRhythm.custom:
        return l10n.customRemindersPerDay;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.settings)),
      body: _isLoading
          ? Center(child: CircularProgressIndicator(color: colorScheme.primary))
          : ListView(
              padding: const EdgeInsets.all(24),
              children: [
                // Section Notifications
                Text(
                  AppLocalizations.of(context)!.notifications,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 16),

                // Rythme actuel
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.notifications_active,
                        color: colorScheme.primary,
                      ),
                    ),
                    title: Text(
                      AppLocalizations.of(context)!.notificationRhythm,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${_getRhythmLabel(_currentRhythm!)} - ${_getRhythmDescription(_currentRhythm!)}',
                      style: const TextStyle(fontSize: 13),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    onTap: _changeRhythm,
                  ),
                ),
                const SizedBox(height: 24),

                // Préférences de notification
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      // Son
                      SwitchListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 4,
                        ),
                        secondary: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            _soundEnabled ? Icons.volume_up : Icons.volume_off,
                            color: colorScheme.primary,
                          ),
                        ),
                        title: Text(
                          AppLocalizations.of(context)!.notificationSound,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          _soundEnabled
                              ? AppLocalizations.of(
                                  context,
                                )!.notificationSoundActive
                              : 'Désactivé',
                          style: const TextStyle(fontSize: 13),
                        ),
                        value: _soundEnabled,
                        onChanged: (value) async {
                          setState(() => _soundEnabled = value);
                          await LocalStorage.setSoundEnabled(value);

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Row(
                                  children: [
                                    Icon(
                                      value
                                          ? Icons.volume_up
                                          : Icons.volume_off,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      value
                                          ? 'Son activé 🔊'
                                          : 'Son désactivé 🔇',
                                    ),
                                  ],
                                ),
                                backgroundColor: colorScheme.primary,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          }
                        },
                      ),

                      Divider(height: 1, color: colorScheme.outlineVariant),

                      // Vibration
                      SwitchListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 4,
                        ),
                        secondary: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            _vibrationEnabled
                                ? Icons.vibration
                                : Icons.mobile_off,
                            color: colorScheme.primary,
                          ),
                        ),
                        title: Text(
                          AppLocalizations.of(context)!.vibration,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          _vibrationEnabled
                              ? AppLocalizations.of(context)!.vibrationActive
                              : 'Désactivée',
                          style: const TextStyle(fontSize: 13),
                        ),
                        value: _vibrationEnabled,
                        onChanged: (value) async {
                          setState(() => _vibrationEnabled = value);
                          await LocalStorage.setVibrationEnabled(value);

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Row(
                                  children: [
                                    Icon(
                                      value
                                          ? Icons.vibration
                                          : Icons.mobile_off,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      value
                                          ? 'Vibration activée 📳'
                                          : 'Vibration désactivée',
                                    ),
                                  ],
                                ),
                                backgroundColor: colorScheme.primary,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          }
                        },
                      ),

                      Divider(height: 1, color: colorScheme.outlineVariant),

                      // Test notification
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 4,
                        ),
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: colorScheme.tertiaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.notifications_active_outlined,
                            color: colorScheme.tertiary,
                          ),
                        ),
                        title: Text(
                          AppLocalizations.of(context)!.testNotificationTitle,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          AppLocalizations.of(context)!.testNotificationDescription,
                          style: const TextStyle(fontSize: 13),
                        ),
                        trailing: Icon(
                          Icons.send,
                          size: 16,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        onTap: () {
                          NotificationScheduler.sendTestNotification();
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Section Langue
                Text(
                  AppLocalizations.of(context)!.language,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 16),

                // Sélection de langue
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.language, color: colorScheme.secondary),
                    ),
                    title: Text(
                      AppLocalizations.of(context)!.appLanguage,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: FutureBuilder<String?>(
                      future: LocaleService.loadLocale(),
                      builder: (context, snapshot) {
                        final locale = snapshot.data;
                        final l10n = AppLocalizations.of(context)!;
                        final languageName = locale == 'fr'
                            ? l10n.languageFrench
                            : locale == 'en'
                            ? l10n.languageEnglish
                            : l10n.languageSystem;
                        return Text(
                          languageName,
                          style: const TextStyle(fontSize: 13),
                        );
                      },
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    onTap: _changeLanguage,
                  ),
                ),
                const SizedBox(height: 32),

                // Section Thème
                Text(
                  AppLocalizations.of(context)!.theme,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 16),

                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.palette, color: colorScheme.secondary),
                    ),
                    title: Text(
                      AppLocalizations.of(context)!.themeMode,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      _themeMode == 'light'
                          ? AppLocalizations.of(context)!.themeLight
                          : _themeMode == 'dark'
                              ? AppLocalizations.of(context)!.themeDark
                              : AppLocalizations.of(context)!.themeSystem,
                      style: const TextStyle(fontSize: 13),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    onTap: _changeTheme,
                  ),
                ),
                const SizedBox(height: 32),

                // Section Informations
                Text(
                  AppLocalizations.of(context)!.information,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 16),

                // À propos
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: colorScheme.secondaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.info_outline,
                            color: colorScheme.secondary,
                          ),
                        ),
                        title: Text(
                          AppLocalizations.of(context)!.about,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          AppLocalizations.of(context)!.version('1.1.0'),
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                      Divider(height: 1, color: colorScheme.outlineVariant),
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 4,
                        ),
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: colorScheme.errorContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.restart_alt,
                            color: colorScheme.error,
                          ),
                        ),
                        title: Text(
                          AppLocalizations.of(context)!.resetProgress,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: colorScheme.error,
                          ),
                        ),
                        onTap: _resetProgress,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Mode silencieux
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.bedtime, color: colorScheme.primary),
                    ),
                    title: const Text(
                      'Mode silencieux',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      'Aucune notification de ${_silentModeStart}h à ${_silentModeEnd}h',
                      style: const TextStyle(fontSize: 13),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    onTap: () => _configureSilentMode(),
                  ),
                ),
                const SizedBox(height: 32),

                // Message info
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Text('💡', style: TextStyle(fontSize: 32)),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Adaptation progressive',
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Le nombre de rappels diminue automatiquement avec le temps pour favoriser l\'autonomie.',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _RhythmSelector extends StatefulWidget {
  final NotificationRhythm currentRhythm;

  const _RhythmSelector({required this.currentRhythm});

  @override
  State<_RhythmSelector> createState() => _RhythmSelectorState();
}

class _RhythmSelectorState extends State<_RhythmSelector> {
  late NotificationRhythm _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentRhythm;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context)!.selectRhythm,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Options
              _RhythmOption(
                rhythm: NotificationRhythm.soft,
                icon: Icons.spa_outlined,
                title: AppLocalizations.of(context)!.rhythmSoft,
                description: AppLocalizations.of(
                  context,
                )!.rhythmNormalDescription,
                count: AppLocalizations.of(context)!.remindersPerDay(3),
                isSelected: _selected == NotificationRhythm.soft,
                onTap: () =>
                    setState(() => _selected = NotificationRhythm.soft),
              ),

              const SizedBox(height: 12),

              _RhythmOption(
                rhythm: NotificationRhythm.normal,
                icon: Icons.favorite_outline,
                title: AppLocalizations.of(context)!.rhythmNormal,
                description: AppLocalizations.of(
                  context,
                )!.rhythmSoftDescription,
                count: AppLocalizations.of(context)!.remindersPerDay(6),
                isSelected: _selected == NotificationRhythm.normal,
                onTap: () =>
                    setState(() => _selected = NotificationRhythm.normal),
              ),

              const SizedBox(height: 12),

              _RhythmOption(
                rhythm: NotificationRhythm.intensive,
                icon: Icons.fitness_center_outlined,
                title: AppLocalizations.of(context)!.rhythmIntensive,
                description: AppLocalizations.of(
                  context,
                )!.rhythmIntensiveDescription,
                count: AppLocalizations.of(context)!.remindersPerDay(9),
                isSelected: _selected == NotificationRhythm.intensive,
                onTap: () =>
                    setState(() => _selected = NotificationRhythm.intensive),
              ),

              const SizedBox(height: 12),

              _RhythmOption(
                rhythm: NotificationRhythm.custom,
                icon: Icons.tune_outlined,
                title: AppLocalizations.of(context)!.rhythmCustom,
                description: AppLocalizations.of(
                  context,
                )!.rhythmCustomDescription,
                count: AppLocalizations.of(context)!.toBeConfigured,
                isSelected: _selected == NotificationRhythm.custom,
                onTap: () async {
                  setState(() => _selected = NotificationRhythm.custom);
                  // Ouvrir directement la configuration
                  final count = await showDialog<int>(
                    context: context,
                    builder: (context) => const CustomCountDialog(),
                  );
                  if (count != null) {
                    await LocalStorage.saveCustomNotificationCount(count);
                  }
                },
              ),

              const SizedBox(height: 24),

              // Bouton confirmer
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context, _selected),
                  child: Text(
                    AppLocalizations.of(context)!.confirm,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RhythmOption extends StatelessWidget {
  final NotificationRhythm rhythm;
  final IconData icon;
  final String title;
  final String description;
  final String count;
  final bool isSelected;
  final VoidCallback onTap;

  const _RhythmOption({
    required this.rhythm,
    required this.icon,
    required this.title,
    required this.description,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: isSelected,
      label: '$title, $description',
      hint: 'Modifier ce paramètre',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primaryContainer
              : colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? colorScheme.primary : colorScheme.onSurface,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isSelected
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 13,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    count,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? colorScheme.primary
                          : colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: colorScheme.primary, size: 24),
          ],
        ),
            ),
          ),
        ),
      ),
    );
  }
}

// ========== Modal de configuration du mode silencieux ==========

class _SilentModeSelector extends StatefulWidget {
  final int startHour;
  final int endHour;

  const _SilentModeSelector({required this.startHour, required this.endHour});

  @override
  State<_SilentModeSelector> createState() => _SilentModeSelectorState();
}

class _SilentModeSelectorState extends State<_SilentModeSelector> {
  late int _startHour;
  late int _endHour;

  @override
  void initState() {
    super.initState();
    _startHour = widget.startHour;
    _endHour = widget.endHour;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.bedtime, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        'Mode silencieux',
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              Text(
                'Aucune notification ne sera envoyée durant cette plage horaire',
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),

              const SizedBox(height: 32),

              // Heure de début
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Début',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Heure de début du mode silencieux',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          value: _startHour,
                          isDense: true,
                          items: List.generate(24, (i) => i).map((hour) {
                            return DropdownMenuItem(
                              value: hour,
                              child: Text(
                                '${hour}h',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _startHour = value);
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Heure de fin
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Fin',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Heure de fin du mode silencieux',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          value: _endHour,
                          isDense: true,
                          items: List.generate(24, (i) => i).map((hour) {
                            return DropdownMenuItem(
                              value: hour,
                              child: Text(
                                '${hour}h',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _endHour = value);
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Info box
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: colorScheme.secondary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: colorScheme.secondary,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Les notifications planifiées durant cette plage ne seront pas envoyées',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Bouton confirmer
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context, {
                    'start': _startHour,
                    'end': _endHour,
                  }),
                  child: const Text(
                    'Confirmer',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class _ThemeSelector extends StatefulWidget {
  final String currentTheme;

  const _ThemeSelector({required this.currentTheme});

  @override
  State<_ThemeSelector> createState() => _ThemeSelectorState();
}

class _ThemeSelectorState extends State<_ThemeSelector> {
  late String _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentTheme;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.all(16),
      constraints: const BoxConstraints(maxHeight: 500),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context)!.themeMode,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Options de thème
              SettingsOptionTile(
                code: 'system',
                name: AppLocalizations.of(context)!.themeSystem,
                subtitle: AppLocalizations.of(context)!.useDeviceTheme,
                icon: Icons.brightness_auto,
                isSelected: _selected == 'system',
                onTap: () => setState(() => _selected = 'system'),
              ),

              const SizedBox(height: 12),

              SettingsOptionTile(
                code: 'light',
                name: AppLocalizations.of(context)!.themeLight,
                subtitle: 'Light',
                icon: Icons.light_mode,
                isSelected: _selected == 'light',
                onTap: () => setState(() => _selected = 'light'),
              ),

              const SizedBox(height: 12),

              SettingsOptionTile(
                code: 'dark',
                name: AppLocalizations.of(context)!.themeDark,
                subtitle: 'Dark',
                icon: Icons.dark_mode,
                isSelected: _selected == 'dark',
                onTap: () => setState(() => _selected = 'dark'),
              ),

              const SizedBox(height: 16),

              // Bouton confirmer
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context, _selected),
                  child: Text(
                    AppLocalizations.of(context)!.confirm,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
