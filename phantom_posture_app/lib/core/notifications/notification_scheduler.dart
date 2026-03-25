import '../../core/storage/local_storage.dart';
import '../../models/notification_rhythm.dart';
import 'notification_strategy.dart';
import 'notification_service.dart';
import '../../models/user_progress.dart';

/// Orchestrateur du scheduling des notifications
///
/// Responsabilités :
/// - Calculer le nombre de notifications pour aujourd'hui
/// - Planifier les notifications à des heures intelligentes
/// - Respecter le mode silencieux (plage horaire personnalisée)
/// - Annuler les anciennes notifications
class NotificationScheduler {
  /// Assure que les notifications sont planifiées au démarrage de l'app
  static Future<void> rescheduleIfNeeded() async {
    try {
      final hasCompleted = await LocalStorage.hasCompletedOnboarding();
      if (!hasCompleted) return;

      final progress = await LocalStorage.loadProgress();
      await scheduleDay(progress);
      print('🔄 Notifications rescheduled on startup');
    } catch (e) {
      print('❌ Error during startup reschedule: $e');
    }
  }

  /// Planifie les notifications pour la journée en cours
  ///
  /// Stratégie :
  /// 1. Annule toutes les anciennes notifications
  /// 2. Calcule le nombre de rappels selon le rythme et les jours d'utilisation
  /// 3. Répartit les notifications uniformément dans la journée
  ///
  /// [progress] : progression de l'utilisateur (jours depuis inscription)
  ///
  /// Retourne true si le scheduling a réussi, false sinon
  static Future<bool> scheduleDay(UserProgress progress) async {
    try {
      // Vérifier si les alarmes exactes sont autorisées (Android 12+)
      final canSchedule =
          await NotificationService.canScheduleExactNotifications();
      if (!canSchedule) {
        print('⚠️ Exact alarms not permitted. Requesting permission...');
        final granted = await NotificationService.requestPermissions();
        if (!granted) {
          print('❌ User denied exact alarms permission');
          return false;
        }
      }

      // Annuler les anciennes notifications
      await NotificationService.cancelAllNotifications();

      // Charger le rythme choisi par l'utilisateur
      final NotificationRhythm rhythm = await LocalStorage.loadRhythm();

      // Calculer le nombre de notifications selon la stratégie
      final count = await NotificationStrategy.getDailyNotifications(
        daysSinceStart: progress.daysSinceStart,
        rhythm: rhythm,
      );

      // Charger les plages horaires (mode silencieux)
      final silentStart = await LocalStorage.getSilentModeStart();
      final silentEnd = await LocalStorage.getSilentModeEnd();

      // Générer les heures autorisées (hors mode silencieux)
      final allowedHours = _getAllowedHours(silentStart, silentEnd);

      if (allowedHours.isEmpty) {
        print('⚠️ Aucune heure disponible (mode silencieux actif 24h)');
        return false;
      }

      final now = DateTime.now();
      final messages = _getNotificationMessages();

      // Répartir uniformément les notifications sur les heures autorisées
      final selectedHours = _selectOptimalHours(allowedHours, count);
      final actualCount = selectedHours.length;

      // Planifier chaque notification
      for (int i = 0; i < actualCount; i++) {
        final hour = selectedHours[i];

        var scheduledTime = DateTime(
          now.year,
          now.month,
          now.day,
          hour,
          0, // minute
        );

        // Si l'heure est déjà passée, planifier pour demain
        if (scheduledTime.isBefore(now)) {
          scheduledTime = scheduledTime.add(const Duration(days: 1));
        }

        // Choisir un message aléatoire (ou cyclique)
        final message = messages[i % messages.length];

        await NotificationService.showNotification(
          id: i,
          title: message['title']!,
          body: message['body']!,
          scheduledDate: scheduledTime,
          repeatDaily: true,
        );
      }

      print('✅ $count notifications planifiées avec succès');
      return true;
    } catch (e) {
      print('❌ Erreur lors du scheduling: $e');
      return false;
    }
  }

  /// Génère la liste des heures autorisées (hors mode silencieux)
  ///
  /// Exemple : silentStart=22, silentEnd=8
  /// → Heures autorisées : 8-21 (inclus)
  static List<int> _getAllowedHours(int silentStart, int silentEnd) {
    if (silentStart == silentEnd) {
      return List.generate(24, (i) => i);
    }

    final hours = <int>[];
    for (int h = 0; h < 24; h++) {
      bool isSilent;
      if (silentStart < silentEnd) {
        // Mode silencieux "simple" (ex: 2h à 8h)
        isSilent = h >= silentStart && h < silentEnd;
      } else {
        // Mode silencieux "à cheval" sur minuit (ex: 22h à 8h)
        isSilent = h >= silentStart || h < silentEnd;
      }

      if (!isSilent) {
        hours.add(h);
      }
    }

    return hours;
  }

  /// Sélectionne les heures optimales pour répartir uniformément les notifications
  ///
  /// Si [count] dépasse le nombre d'heures disponibles, on retourne toutes les heures.
  static List<int> _selectOptimalHours(List<int> allowedHours, int count) {
    if (count >= allowedHours.length) {
      return List<int>.from(allowedHours);
    }

    final selectedHours = <int>[];
    final step = allowedHours.length / count;

    for (int i = 0; i < count; i++) {
      final index = (step * i).round().clamp(0, allowedHours.length - 1);
      selectedHours.add(allowedHours[index]);
    }

    return selectedHours;
  }

  /// Messages variés pour éviter la monotonie
  static List<Map<String, String>> _getNotificationMessages() {
    return [
      {'title': 'Posture check 👀', 'body': 'Redresse-toi doucement'},
      {'title': 'Pause posture 🧘', 'body': 'Relâche tes épaules'},
      {'title': 'Rappel bien-être ✨', 'body': 'Étire ton dos 30 secondes'},
      {'title': 'Position assise 💺', 'body': 'Vérifie tes appuis'},
      {'title': 'Moment posture 🌟', 'body': 'Respire et redresse-toi'},
    ];
  }

  /// Planifie une notification immédiate de test
  static Future<void> sendTestNotification() async {
    await NotificationService.showNotification(
      id: 999,
      title: 'Test notification 🧪',
      body: 'Si tu vois ce message, tout fonctionne !',
    );
  }
}
