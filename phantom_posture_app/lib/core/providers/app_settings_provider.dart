import 'package:flutter/material.dart';
import '../storage/local_storage.dart';
import '../storage/locale_service.dart';

/// Provider pour la gestion d'état globale de l'application (Thème et Langue)
class AppSettingsProvider extends ChangeNotifier {
  Locale? _locale;
  ThemeMode _themeMode = ThemeMode.system;

  Locale? get locale => _locale;
  ThemeMode get themeMode => _themeMode;

  AppSettingsProvider() {
    _initSettings();
  }

  /// Initialise la configuration depuis le stockage
  Future<void> _initSettings() async {
    // Charger le thème
    final themeStr = await LocalStorage.loadThemeMode();
    switch (themeStr) {
      case 'light':
        _themeMode = ThemeMode.light;
        break;
      case 'dark':
        _themeMode = ThemeMode.dark;
        break;
      default:
        _themeMode = ThemeMode.system;
    }

    // Charger la langue
    final localeStr = await LocaleService.loadLocale();
    if (localeStr != null && localeStr.isNotEmpty) {
      _locale = Locale(localeStr);
    }

    notifyListeners();
  }

  /// Change le thème et l'enregistre
  Future<void> setThemeMode(String mode) async {
    await LocalStorage.saveThemeMode(mode);
    switch (mode) {
      case 'light':
        _themeMode = ThemeMode.light;
        break;
      case 'dark':
        _themeMode = ThemeMode.dark;
        break;
      default:
        _themeMode = ThemeMode.system;
    }
    notifyListeners();
  }

  /// Change la langue et l'enregistre (ou null pour langue système)
  Future<void> setLocale(String? languageCode) async {
    if (languageCode == null || languageCode == 'system') {
      await LocaleService.clearLocale();
      _locale = null;
    } else {
      await LocaleService.saveLocale(languageCode);
      _locale = Locale(languageCode);
    }
    notifyListeners();
  }
}
