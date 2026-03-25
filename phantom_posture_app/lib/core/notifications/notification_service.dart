import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter/widgets.dart'; // added for WidgetsFlutterBinding
import '../storage/local_storage.dart';
import 'notification_scheduler.dart'; // added for background rescheduling

@pragma('vm:entry-point')
void notificationTapBackground(NotificationResponse notificationResponse) async {
  debugPrint('Background action triggered: ${notificationResponse.actionId}');
  if (notificationResponse.actionId == 'action_posture_done') {
    WidgetsFlutterBinding.ensureInitialized();
    try {
      final progress = await LocalStorage.loadProgress();
      if (progress != null) {
        // Recalcule et reprogramme silencieusement
        await NotificationScheduler.scheduleDay(progress);
        debugPrint('✅ Background reschedule success');
      }
    } catch (e) {
      debugPrint('❌ Background reschedule error: $e');
    }
  }
}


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
    // Configurations pour l'action iOS en arrière-plan
    final iosCategories = [
      DarwinNotificationCategory(
        'posture_category',
        actions: [
          DarwinNotificationAction.plain(
            'action_posture_done',
            "J'ai corrigé ma posture",
            options: <DarwinNotificationActionOption>{
              DarwinNotificationActionOption.destructive, // or any other option if needed
            },
          ),
        ],
      )
    ];

    final iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      notificationCategories: iosCategories,
    );

    final settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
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
    bool repeatDaily = false,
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
      actions: <AndroidNotificationAction>[
        const AndroidNotificationAction(
          'action_posture_done',
          "J'ai corrigé ma posture",
          showsUserInterface: false, // Runs strictly in background
          cancelNotification: true, // Auto-dismiss notification when clicked
        ),
      ],
    );

    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: soundEnabled,
      categoryIdentifier: 'posture_category',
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
        matchDateTimeComponents: repeatDaily ? DateTimeComponents.time : null,
      );
      debugPrint('📅 Notification scheduled: $id at $scheduledDate (Repeat Daily: $repeatDaily)');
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

      debugPrint('🔔 Notifications permission: ${notifGranted ?? "not requested"}');
      debugPrint('⏰ Exact alarms permission: ${exactAlarmGranted ?? "not requested"}');

      return (notifGranted == true) && (exactAlarmGranted == true);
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
