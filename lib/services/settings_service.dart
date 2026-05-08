import 'package:flutter/material.dart';
import 'package:google_mlkit_translation/google_mlkit_translation.dart';
import 'auth_service.dart';

class AppSettings extends ChangeNotifier {
  final AuthService _authService = AuthService();
  
  bool _isDarkMode = false;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  Locale _locale = const Locale('fr');
  bool _translationEnabled = false;
  TranslateLanguage _translationLanguage = TranslateLanguage.english;

  // ── Getters ────────────────────────────────────────────────────────────────
  bool get isDarkMode => _isDarkMode;
  bool get soundEnabled => _soundEnabled;
  bool get vibrationEnabled => _vibrationEnabled;
  Locale get locale => _locale;
  bool get translationEnabled => _translationEnabled;
  TranslateLanguage get translationLanguage => _translationLanguage;
  String get translationLanguageCode => _codeFromLanguage(_translationLanguage);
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
      _translationEnabled = settings['translationEnabled'] ?? false;
      final transLangCode = settings['translationLanguage'] ?? 'en';
      _translationLanguage = _languageFromCode(transLangCode);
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

  Future<void> toggleTranslation() async {
    _translationEnabled = !_translationEnabled;
    await _authService.updateUserSettings({'translationEnabled': _translationEnabled});
    notifyListeners();
  }

  /// Set translation language using a BCP‑47 language code (e.g. 'en', 'fr')
  Future<void> setTranslationLanguageByCode(String code) async {
    final language = _languageFromCode(code);
    await setTranslationLanguage(language);
  }

  Future<void> setTranslationLanguage(TranslateLanguage language) async {
    _translationLanguage = language;
    await _authService.updateUserSettings({'translationLanguage': _codeFromLanguage(language)});
    notifyListeners();
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  TranslateLanguage _languageFromCode(String code) {
    switch (code) {
      case 'fr': return TranslateLanguage.french;
      case 'en': return TranslateLanguage.english;
      case 'ar': return TranslateLanguage.arabic;
      case 'es': return TranslateLanguage.spanish;
      case 'de': return TranslateLanguage.german;
      case 'it': return TranslateLanguage.italian;
      case 'pt': return TranslateLanguage.portuguese;
      case 'zh': return TranslateLanguage.chinese;
      case 'ja': return TranslateLanguage.japanese;
      case 'ru': return TranslateLanguage.russian;
      default: return TranslateLanguage.english;
    }
  }

  String _codeFromLanguage(TranslateLanguage language) {
    switch (language) {
      case TranslateLanguage.french: return 'fr';
      case TranslateLanguage.english: return 'en';
      case TranslateLanguage.arabic: return 'ar';
      case TranslateLanguage.spanish: return 'es';
      case TranslateLanguage.german: return 'de';
      case TranslateLanguage.italian: return 'it';
      case TranslateLanguage.portuguese: return 'pt';
      case TranslateLanguage.chinese: return 'zh';
      case TranslateLanguage.japanese: return 'ja';
      case TranslateLanguage.russian: return 'ru';
      default: return 'en';
    }
  }
}