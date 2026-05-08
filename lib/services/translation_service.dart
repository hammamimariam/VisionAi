import 'package:google_mlkit_translation/google_mlkit_translation.dart';
import 'package:google_mlkit_language_id/google_mlkit_language_id.dart';

class TranslationService {
  static const List<TranslateLanguage> supportedLanguages = [
    TranslateLanguage.french,
    TranslateLanguage.english,
    TranslateLanguage.arabic,
    TranslateLanguage.spanish,
    TranslateLanguage.german,
    TranslateLanguage.italian,
    TranslateLanguage.portuguese,
    TranslateLanguage.chinese,
    TranslateLanguage.japanese,
    TranslateLanguage.russian,
    TranslateLanguage.korean,
  ];

  static String getLanguageName(TranslateLanguage language) {
    switch (language) {
      case TranslateLanguage.french:      return 'Français';
      case TranslateLanguage.english:     return 'English';
      case TranslateLanguage.arabic:      return 'العربية';
      case TranslateLanguage.spanish:     return 'Español';
      case TranslateLanguage.german:      return 'Deutsch';
      case TranslateLanguage.italian:     return 'Italiano';
      case TranslateLanguage.portuguese:  return 'Português';
      case TranslateLanguage.chinese:     return '中文';
      case TranslateLanguage.japanese:    return '日本語';
      case TranslateLanguage.russian:     return 'Русский';
      case TranslateLanguage.korean:      return '한국어';
      default:                            return language.bcpCode;
    }
  }

  static String getLanguageFlag(TranslateLanguage language) {
    switch (language) {
      case TranslateLanguage.french:      return '🇫🇷';
      case TranslateLanguage.english:     return '🇬🇧';
      case TranslateLanguage.arabic:      return '🇸🇦';
      case TranslateLanguage.spanish:     return '🇪🇸';
      case TranslateLanguage.german:      return '🇩🇪';
      case TranslateLanguage.italian:     return '🇮🇹';
      case TranslateLanguage.portuguese:  return '🇵🇹';
      case TranslateLanguage.chinese:     return '🇨🇳';
      case TranslateLanguage.japanese:    return '🇯🇵';
      case TranslateLanguage.russian:     return '🇷🇺';
      case TranslateLanguage.korean:      return '🇰🇷';
      default:                            return '🌐';
    }
  }

  static String _codeFromLanguage(TranslateLanguage language) {
    switch (language) {
      case TranslateLanguage.french:      return 'fr';
      case TranslateLanguage.english:     return 'en';
      case TranslateLanguage.arabic:      return 'ar';
      case TranslateLanguage.spanish:     return 'es';
      case TranslateLanguage.german:      return 'de';
      case TranslateLanguage.italian:     return 'it';
      case TranslateLanguage.portuguese:  return 'pt';
      case TranslateLanguage.chinese:     return 'zh';
      case TranslateLanguage.japanese:    return 'ja';
      case TranslateLanguage.russian:     return 'ru';
      case TranslateLanguage.korean:      return 'ko';
      default:                            return 'en';
    }
  }

  /// Map a BCP-47 string returned by LanguageIdentifier to TranslateLanguage.
  static TranslateLanguage _languageFromBcp(String code) {
    switch (code) {
      case 'fr': return TranslateLanguage.french;
      case 'ar': return TranslateLanguage.arabic;
      case 'es': return TranslateLanguage.spanish;
      case 'de': return TranslateLanguage.german;
      case 'it': return TranslateLanguage.italian;
      case 'pt': return TranslateLanguage.portuguese;
      case 'zh': return TranslateLanguage.chinese;
      case 'ja': return TranslateLanguage.japanese;
      case 'ru': return TranslateLanguage.russian;
      case 'ko': return TranslateLanguage.korean;
      case 'en':
      default:   return TranslateLanguage.english;
    }
  }

  /// Auto-detect the source language of [text], then translate to [targetLanguage].
  /// Returns the translated string, or an error message on failure.
  static Future<String> translateAutoDetect({
    required String text,
    required TranslateLanguage targetLanguage,
  }) async {
    if (text.trim().isEmpty) return '';

    // ── 1. Identify source language ─────────────────────────────────────────
    TranslateLanguage sourceLanguage;
    try {
      final identifier = LanguageIdentifier(confidenceThreshold: 0.5);
      final detected = await identifier.identifyLanguage(text);
      await identifier.close();

      if (detected == 'und') {
        // undetermined — fall back to English
        sourceLanguage = TranslateLanguage.english;
      } else {
        sourceLanguage = _languageFromBcp(detected);
      }
    } catch (_) {
      sourceLanguage = TranslateLanguage.english;
    }

    // Nothing to do if already in target language
    if (sourceLanguage == targetLanguage) return text;

    return _doTranslate(
      text: text,
      sourceLanguage: sourceLanguage,
      targetLanguage: targetLanguage,
    );
  }

  /// Translate with an explicit source language.
  static Future<String> translate({
    required String text,
    required TranslateLanguage sourceLanguage,
    required TranslateLanguage targetLanguage,
  }) async {
    if (text.trim().isEmpty) return '';
    if (sourceLanguage == targetLanguage) return text;
    return _doTranslate(
      text: text,
      sourceLanguage: sourceLanguage,
      targetLanguage: targetLanguage,
    );
  }

  // ── Internal ──────────────────────────────────────────────────────────────
  static Future<String> _doTranslate({
    required String text,
    required TranslateLanguage sourceLanguage,
    required TranslateLanguage targetLanguage,
  }) async {
    final targetCode = _codeFromLanguage(targetLanguage);
    final sourceCode = _codeFromLanguage(sourceLanguage);

    try {
      final modelManager = OnDeviceTranslatorModelManager();

      // Download target model if not already present
      final targetDownloaded =
          await modelManager.isModelDownloaded(targetCode);
      if (!targetDownloaded) {
        await modelManager.downloadModel(targetCode);
      }

      // Download source model if not already present
      final sourceDownloaded =
          await modelManager.isModelDownloaded(sourceCode);
      if (!sourceDownloaded) {
        await modelManager.downloadModel(sourceCode);
      }

      final translator = OnDeviceTranslator(
        sourceLanguage: sourceLanguage,
        targetLanguage: targetLanguage,
      );

      final result = await translator.translateText(text);
      await translator.close();
      return result;
    } catch (e) {
      return 'Translation error: $e';
    }
  }
}