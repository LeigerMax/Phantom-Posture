import 'package:shared_preferences/shared_preferences.dart';

/// Service pour gérer la langue de l'application
class LocaleService {
  static const String _localeKey = 'app_locale';

  /// Sauvegarder la locale choisie
  static Future<void> saveLocale(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, languageCode);
  }

  /// Charger la locale sauvegardée
  static Future<String?> loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_localeKey);
  }

  /// Supprimer la locale (revenir à la langue système)
  static Future<void> clearLocale() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_localeKey);
  }
}
