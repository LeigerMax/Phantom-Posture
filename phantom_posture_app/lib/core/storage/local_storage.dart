import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../models/notification_rhythm.dart';
import '../../models/user_progress.dart';

/// Service de stockage local sécurisé pour persister les données utilisateur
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
  static const _themeModeKey = 'app_theme_mode';

  static const _storage = FlutterSecureStorage();

  // ========== Gestion du rythme ==========

  static Future<void> saveRhythm(NotificationRhythm rhythm) async {
    await _storage.write(key: _rhythmKey, value: rhythm.name);
  }

  static Future<NotificationRhythm> loadRhythm() async {
    final value = await _storage.read(key: _rhythmKey);
    return NotificationRhythm.values.firstWhere(
      (e) => e.name == value,
      orElse: () => NotificationRhythm.normal,
    );
  }

  /// Sauvegarde le nombre de notifications pour le rythme personnalisé
  static Future<void> saveCustomNotificationCount(int count) async {
    await _storage.write(key: _customNotificationCountKey, value: count.toString());
  }

  /// Charge le nombre de notifications personnalisé (par défaut: 5)
  static Future<int> loadCustomNotificationCount() async {
    final str = await _storage.read(key: _customNotificationCountKey);
    if (str != null) return int.tryParse(str) ?? 5;
    return 5;
  }

  // ========== Gestion de la progression ==========

  /// Sauvegarde la progression de l'utilisateur
  static Future<void> saveProgress(UserProgress progress) async {
    final json = jsonEncode(progress.toJson());
    await _storage.write(key: _progressKey, value: json);
  }

  /// Charge la progression, ou crée un nouveau profil si inexistant
  static Future<UserProgress> loadProgress() async {
    final jsonString = await _storage.read(key: _progressKey);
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
    final progressStr = await _storage.read(key: _progressKey);
    final rhythmStr = await _storage.read(key: _rhythmKey);
    return progressStr != null && rhythmStr != null;
  }

  // ========== Gestion des préférences de notification ==========

  /// Sauvegarde l'état du son
  static Future<void> setSoundEnabled(bool enabled) async {
    await _storage.write(key: _soundEnabledKey, value: enabled.toString());
  }

  /// Charge l'état du son (par défaut: true)
  static Future<bool> isSoundEnabled() async {
    final str = await _storage.read(key: _soundEnabledKey);
    return str != 'false'; // true by default
  }

  /// Sauvegarde l'état de la vibration
  static Future<void> setVibrationEnabled(bool enabled) async {
    await _storage.write(key: _vibrationEnabledKey, value: enabled.toString());
  }

  /// Charge l'état de la vibration (par défaut: true)
  static Future<bool> isVibrationEnabled() async {
    final str = await _storage.read(key: _vibrationEnabledKey);
    return str != 'false'; // true by default
  }

  // ========== Gestion du Thème ==========

  /// Sauvegarde le mode de thème (system, light, dark)
  static Future<void> saveThemeMode(String mode) async {
    await _storage.write(key: _themeModeKey, value: mode);
  }

  /// Charge le mode de thème (par défaut: system)
  static Future<String> loadThemeMode() async {
    return await _storage.read(key: _themeModeKey) ?? 'system';
  }

  // ========== Gestion du mode silencieux ==========

  /// Sauvegarde l'heure de début du mode silencieux (0-23)
  static Future<void> setSilentModeStart(int hour) async {
    await _storage.write(key: _silentModeStartKey, value: hour.toString());
  }

  /// Charge l'heure de début du mode silencieux (par défaut: 22h)
  static Future<int> getSilentModeStart() async {
    final str = await _storage.read(key: _silentModeStartKey);
    if (str != null) return int.tryParse(str) ?? 22;
    return 22;
  }

  /// Sauvegarde l'heure de fin du mode silencieux (0-23)
  static Future<void> setSilentModeEnd(int hour) async {
    await _storage.write(key: _silentModeEndKey, value: hour.toString());
  }

  /// Charge l'heure de fin du mode silencieux (par défaut: 8h)
  static Future<int> getSilentModeEnd() async {
    final str = await _storage.read(key: _silentModeEndKey);
    if (str != null) return int.tryParse(str) ?? 8;
    return 8;
  }

  /// Réinitialise toutes les données (utile pour les tests ou réinitialisation)
  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
