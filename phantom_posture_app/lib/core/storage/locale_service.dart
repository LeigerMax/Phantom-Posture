import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Service pour gérer la langue de l'application
class LocaleService {
  static const String _localeKey = 'app_locale';
  static const _storage = FlutterSecureStorage();

  /// Sauvegarder la locale choisie
  static Future<void> saveLocale(String languageCode) async {
    await _storage.write(key: _localeKey, value: languageCode);
  }

  /// Charger la locale sauvegardée
  static Future<String?> loadLocale() async {
    return await _storage.read(key: _localeKey);
  }

  /// Supprimer la locale (revenir à la langue système)
  static Future<void> clearLocale() async {
    await _storage.delete(key: _localeKey);
  }
}
