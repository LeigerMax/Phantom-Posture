import '../../models/notification_rhythm.dart';
import '../storage/local_storage.dart';

class NotificationStrategy {
  static Future<int> getDailyNotifications({
    required int daysSinceStart,
    required NotificationRhythm rhythm,
  }) async {
    int base;

    switch (rhythm) {
      case NotificationRhythm.soft:
        base = 3;
        break;
      case NotificationRhythm.normal:
        base = 6;
        break;
      case NotificationRhythm.intensive:
        base = 9;
        break;
      case NotificationRhythm.custom:
        base = await LocalStorage.loadCustomNotificationCount();
        break;
    }

    // Décroissance progressive après 1 mois (30 jours) pour habituer l'utilisateur
    if (daysSinceStart > 60) {
      return (base * 0.25).round().clamp(1, base);
    }
    if (daysSinceStart > 30) {
      return (base * 0.6).round().clamp(1, base);
    }

    return base;
  }
}
