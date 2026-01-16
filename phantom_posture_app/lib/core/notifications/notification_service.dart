import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../storage/local_storage.dart';

/// Service centralisé pour gérer les notifications locales
///
/// Responsabilités :
/// - Initialisation du plugin flutter_local_notifications
/// - Configuration Android/iOS
/// - Envoi de notifications ponctuelles ou planifiées
class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static bool _initialized = false;

  /// Initialise le service de notifications
  ///
  /// À appeler au démarrage de l'app (dans main.dart)
  /// Configure les canaux Android et les permissions iOS
  static Future<void> initialize() async {
    if (_initialized) return;

    // Initialiser les timezones
    tz.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Créer le canal Android (requis pour Android 8+)
    const androidChannel = AndroidNotificationChannel(
      'posture_reminders',
      'Rappels de posture',
      description: 'Notifications pour améliorer ta posture',
      importance: Importance.high,
    );

    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(androidChannel);

    _initialized = true;
    debugPrint('✅ NotificationService initialized');
  }

  /// Callback quand une notification est tappée
  static void _onNotificationTapped(NotificationResponse response) {
    debugPrint('Notification tapped: ${response.payload}');
    // TODO: Navigation vers une page spécifique si nécessaire
  }

  /// Affiche une notification immédiate ou planifiée
  ///
  /// [id] : identifiant unique (pour annuler/mettre à jour)
  /// [title] : titre de la notification
  /// [body] : contenu de la notification
  /// [scheduledDate] : si fourni, planifie pour cette date/heure
  static Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    DateTime? scheduledDate,
    String? payload,
  }) async {
    if (!_initialized) {
      throw StateError(
        'NotificationService not initialized. Call initialize() first.',
      );
    }

    // Charger les préférences utilisateur pour le son et la vibration
    final soundEnabled = await LocalStorage.isSoundEnabled();
    final vibrationEnabled = await LocalStorage.isVibrationEnabled();

    final androidDetails = AndroidNotificationDetails(
      'posture_reminders',
      'Rappels de posture',
      channelDescription: 'Notifications pour améliorer ta posture',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      playSound: soundEnabled,
      enableVibration: vibrationEnabled,
    );

    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: soundEnabled,
    );

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    if (scheduledDate != null) {
      // Convertir DateTime en TZDateTime (requis par zonedSchedule)
      final tzScheduledDate = tz.TZDateTime.from(scheduledDate, tz.local);

      await _plugin.zonedSchedule(
        id,
        title,
        body,
        tzScheduledDate,
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: payload,
      );
      debugPrint('📅 Notification scheduled: $id at $scheduledDate');
    } else {
      await _plugin.show(id, title, body, details, payload: payload);
      debugPrint('🔔 Notification shown: $id');
    }
  }

  /// Annule une notification planifiée par son ID
  static Future<void> cancelNotification(int id) async {
    await _plugin.cancel(id);
    debugPrint('❌ Notification cancelled: $id');
  }

  /// Annule toutes les notifications planifiées
  static Future<void> cancelAllNotifications() async {
    await _plugin.cancelAll();
    debugPrint('❌ All notifications cancelled');
  }

  /// Retourne la liste des notifications planifiées
  static Future<List<PendingNotificationRequest>>
  getPendingNotifications() async {
    return await _plugin.pendingNotificationRequests();
  }

  /// Demande les permissions (iOS principalement)
  static Future<bool> requestPermissions() async {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      final result = await _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: true, sound: true);
      return result ?? false;
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidImplementation = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();

      // Android 13+ nécessite une permission runtime pour les notifications
      final notifGranted = await androidImplementation
          ?.requestNotificationsPermission();

      // Android 12+ (API 31+) nécessite une permission pour les alarmes exactes
      final exactAlarmGranted = await androidImplementation
          ?.requestExactAlarmsPermission();

      debugPrint('🔔 Notifications permission: ${notifGranted ?? true}');
      debugPrint('⏰ Exact alarms permission: ${exactAlarmGranted ?? true}');

      return (notifGranted ?? true) && (exactAlarmGranted ?? true);
    }

    return true;
  }

  /// Vérifie si les alarmes exactes sont autorisées (Android 12+)
  static Future<bool> canScheduleExactNotifications() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidImplementation = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();

      final canSchedule = await androidImplementation
          ?.canScheduleExactNotifications();

      return canSchedule ?? false;
    }
    return true; // iOS/autres plateformes : toujours true
  }
}
