import 'package:flutter/material.dart';
import 'auth_service.dart';


class AppSettings extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isDarkMode = false;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  Locale _locale = const Locale('fr');

  // ── Getters ────────────────────────────────────────────────────────────────
  bool get isDarkMode => _isDarkMode;
  bool get soundEnabled => _soundEnabled;
  bool get vibrationEnabled => _vibrationEnabled;
  Locale get locale => _locale;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  AppSettings() {
    _loadSettings();
  }

  // ── Load settings from Firestore ────────────────────────────────────────────
  Future<void> _loadSettings() async {
    final settings = await _authService.getUserSettings();
    if (settings.isNotEmpty) {
      _isDarkMode = settings['darkMode'] ?? false;
      _soundEnabled = settings['soundEnabled'] ?? true;
      _vibrationEnabled = settings['vibrationEnabled'] ?? true;
      final langCode = settings['locale'] ?? 'fr';
      _locale = Locale(langCode);
      notifyListeners();
    }
  }

  // ── Setters ────────────────────────────────────────────────────────────────
  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    await _authService.updateUserSettings({'darkMode': _isDarkMode});
    notifyListeners();
  }

  Future<void> toggleSound() async {
    _soundEnabled = !_soundEnabled;
    await _authService.updateUserSettings({'soundEnabled': _soundEnabled});
    notifyListeners();
  }

  Future<void> toggleVibration() async {
    _vibrationEnabled = !_vibrationEnabled;
    await _authService.updateUserSettings({'vibrationEnabled': _vibrationEnabled});
    notifyListeners();
  }

  Future<void> setLocale(String langCode) async {
    _locale = Locale(langCode);
    await _authService.updateUserSettings({'locale': langCode});
    notifyListeners();
  }
}

