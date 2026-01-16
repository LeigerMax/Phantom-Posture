import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/notification_rhythm.dart';
import '../../models/user_progress.dart';

/// Service de stockage local pour persister les données utilisateur
///
/// Gère :
/// - Le rythme de notifications choisi
/// - La progression de l'utilisateur (date de début, stats)
/// - Configuration future de l'app
class LocalStorage {
  static const _rhythmKey = 'notification_rhythm';
  static const _progressKey = 'user_progress';
  static const _soundEnabledKey = 'notification_sound_enabled';
  static const _vibrationEnabledKey = 'notification_vibration_enabled';
  static const _silentModeStartKey = 'silent_mode_start_hour';
  static const _silentModeEndKey = 'silent_mode_end_hour';
  static const _customNotificationCountKey = 'custom_notification_count';

  // ========== Gestion du rythme ==========

  static Future<void> saveRhythm(NotificationRhythm rhythm) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_rhythmKey, rhythm.name);
  }

  static Future<NotificationRhythm> loadRhythm() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_rhythmKey);

    return NotificationRhythm.values.firstWhere(
      (e) => e.name == value,
      orElse: () => NotificationRhythm.normal,
    );
  }

  /// Sauvegarde le nombre de notifications pour le rythme personnalisé
  static Future<void> saveCustomNotificationCount(int count) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_customNotificationCountKey, count);
  }

  /// Charge le nombre de notifications personnalisé (par défaut: 5)
  static Future<int> loadCustomNotificationCount() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_customNotificationCountKey) ?? 5;
  }

  // ========== Gestion de la progression ==========

  /// Sauvegarde la progression de l'utilisateur
  static Future<void> saveProgress(UserProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    final json = jsonEncode(progress.toJson());
    await prefs.setString(_progressKey, json);
  }

  /// Charge la progression, ou crée un nouveau profil si inexistant
  static Future<UserProgress> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_progressKey);

    if (jsonString == null) {
      // Nouveau utilisateur : créer et sauvegarder
      final newProgress = UserProgress.newUser();
      await saveProgress(newProgress);
      return newProgress;
    }

    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    return UserProgress.fromJson(json);
  }

  /// Vérifie si l'utilisateur a déjà terminé l'onboarding
  static Future<bool> hasCompletedOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_progressKey) && prefs.containsKey(_rhythmKey);
  }

  // ========== Gestion des préférences de notification ==========

  /// Sauvegarde l'état du son
  static Future<void> setSoundEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_soundEnabledKey, enabled);
  }

  /// Charge l'état du son (par défaut: true)
  static Future<bool> isSoundEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_soundEnabledKey) ?? true;
  }

  /// Sauvegarde l'état de la vibration
  static Future<void> setVibrationEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_vibrationEnabledKey, enabled);
  }

  /// Charge l'état de la vibration (par défaut: true)
  static Future<bool> isVibrationEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_vibrationEnabledKey) ?? true;
  }

  // ========== Gestion du mode silencieux ==========

  /// Sauvegarde l'heure de début du mode silencieux (0-23)
  static Future<void> setSilentModeStart(int hour) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_silentModeStartKey, hour);
  }

  /// Charge l'heure de début du mode silencieux (par défaut: 22h)
  static Future<int> getSilentModeStart() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_silentModeStartKey) ?? 22;
  }

  /// Sauvegarde l'heure de fin du mode silencieux (0-23)
  static Future<void> setSilentModeEnd(int hour) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_silentModeEndKey, hour);
  }

  /// Charge l'heure de fin du mode silencieux (par défaut: 8h)
  static Future<int> getSilentModeEnd() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_silentModeEndKey) ?? 8;
  }

  /// Réinitialise toutes les données (utile pour les tests ou réinitialisation)
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
