import 'package:flutter/material.dart';
import '../../flutter_gen/gen_l10n/app_localizations.dart';
import '../../models/notification_rhythm.dart';
import '../../core/storage/local_storage.dart';
import '../../core/notifications/notification_scheduler.dart';
import '../../widgets/custom_count_dialog.dart';

class NotificationRhythmPage extends StatefulWidget {
  const NotificationRhythmPage({super.key});

  @override
  State<NotificationRhythmPage> createState() => _NotificationRhythmPageState();
}

class _NotificationRhythmPageState extends State<NotificationRhythmPage> {
  NotificationRhythm _selected = NotificationRhythm.normal;
  bool _isLoading = false;

  void _select(NotificationRhythm rhythm) {
    setState(() => _selected = rhythm);
  }

  Future<void> _confirm() async {
    setState(() => _isLoading = true);

    try {
      // Sauvegarder le rythme choisi
      await LocalStorage.saveRhythm(_selected);

      // Charger (ou créer) la progression utilisateur
      final progress = await LocalStorage.loadProgress();

      // Planifier les notifications pour aujourd'hui
      final success = await NotificationScheduler.scheduleDay(progress);

      if (!mounted) return;

      if (success) {
        // Tout s'est bien passé, navigation vers le dashboard
        Navigator.pushReplacementNamed(context, '/dashboard');
      } else {
        // Scheduling échoué (probablement permissions refusées)
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              '⚠️ Les notifications nécessitent des permissions. '
              'Vous pouvez les activer dans les paramètres.',
            ),
            duration: Duration(seconds: 5),
          ),
        );
        // Naviguer quand même vers le dashboard
        await Future.delayed(const Duration(seconds: 2));
        if (mounted) {
          Navigator.pushReplacementNamed(context, '/dashboard');
        }
      }
    } catch (e) {
      // Gestion d'erreur basique
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Erreur : $e')));
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.alarm,
                      size: 48,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    AppLocalizations.of(context)!.chooseYourRhythm,
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context)!.chooseRhythmDescription,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            // Options de rythme
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  _RhythmOption(
                    rhythm: NotificationRhythm.soft,
                    icon: Icons.spa_outlined,
                    title: AppLocalizations.of(context)!.rhythmSoft,
                    subtitle: AppLocalizations.of(
                      context,
                    )!.rhythmNormalDescription,
                    notificationCount: AppLocalizations.of(
                      context,
                    )!.remindersPerDay(3),
                    isSelected: _selected == NotificationRhythm.soft,
                    onTap: _isLoading
                        ? null
                        : () => _select(NotificationRhythm.soft),
                  ),
                  const SizedBox(height: 12),
                  _RhythmOption(
                    rhythm: NotificationRhythm.normal,
                    icon: Icons.favorite_outline,
                    title: AppLocalizations.of(context)!.rhythmNormal,
                    subtitle: AppLocalizations.of(
                      context,
                    )!.rhythmSoftDescription,
                    notificationCount: AppLocalizations.of(
                      context,
                    )!.remindersPerDay(6),
                    isSelected: _selected == NotificationRhythm.normal,
                    onTap: _isLoading
                        ? null
                        : () => _select(NotificationRhythm.normal),
                    isRecommended: true,
                  ),
                  const SizedBox(height: 12),
                  _RhythmOption(
                    rhythm: NotificationRhythm.intensive,
                    icon: Icons.fitness_center_outlined,
                    title: AppLocalizations.of(context)!.rhythmIntensive,
                    subtitle: AppLocalizations.of(
                      context,
                    )!.rhythmIntensiveDescription,
                    notificationCount: AppLocalizations.of(
                      context,
                    )!.remindersPerDay(9),
                    isSelected: _selected == NotificationRhythm.intensive,
                    onTap: _isLoading
                        ? null
                        : () => _select(NotificationRhythm.intensive),
                  ),
                  const SizedBox(height: 12),
                  _RhythmOption(
                    rhythm: NotificationRhythm.custom,
                    icon: Icons.tune_outlined,
                    title: AppLocalizations.of(context)!.rhythmCustom,
                    subtitle: AppLocalizations.of(
                      context,
                    )!.rhythmCustomDescription,
                    notificationCount: AppLocalizations.of(
                      context,
                    )!.toBeConfigured,
                    isSelected: _selected == NotificationRhythm.custom,
                    onTap: _isLoading
                        ? null
                        : () async {
                            _select(NotificationRhythm.custom);
                            // Ouvrir le dialog de configuration
                            final count = await showDialog<int>(
                              context: context,
                              builder: (context) => const CustomCountDialog(),
                            );
                            if (count != null) {
                              await LocalStorage.saveCustomNotificationCount(
                                count,
                              );
                            }
                          },
                  ),
                ],
              ),
            ),

            // Bouton de confirmation
            Padding(
              padding: const EdgeInsets.all(32),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _isLoading ? null : _confirm,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          AppLocalizations.of(context)!.continueButton,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RhythmOption extends StatelessWidget {
  final NotificationRhythm rhythm;
  final IconData icon;
  final String title;
  final String subtitle;
  final String notificationCount;
  final bool isSelected;
  final VoidCallback? onTap;
  final bool isRecommended;

  const _RhythmOption({
    required this.rhythm,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.notificationCount,
    required this.isSelected,
    this.onTap,
    this.isRecommended = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: isSelected,
      label: '$title, $subtitle',
      hint: onTap != null ? 'Appuyez pour sélectionner ce rythme' : 'Chargement...',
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
              padding: const EdgeInsets.all(20),
              child: Row(
          children: [
            // Icône
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isSelected
                    ? colorScheme.primary.withValues(alpha: 0.2)
                    : colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Icon(
                icon,
                size: 28,
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(width: 16),

            // Texte
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isSelected
                              ? colorScheme.onPrimaryContainer
                              : colorScheme.onSurface,
                        ),
                      ),
                      if (isRecommended) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.tertiary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Builder(
                            builder: (context) => Text(
                              AppLocalizations.of(context)!.recommended,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onTertiary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notificationCount,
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

            // Checkmark
            if (isSelected)
              Icon(Icons.check_circle, color: colorScheme.primary, size: 28),
          ],
        ),
            ),
          ),
        ),
      ),
    );
  }
}
