import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In fr, this message translates to:
  /// **'VisionAI'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Intelligence Artificielle Mobile'**
  String get appSubtitle;

  /// No description provided for @home.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get home;

  /// No description provided for @scanText.
  ///
  /// In fr, this message translates to:
  /// **'Reconnaissance de Texte'**
  String get scanText;

  /// No description provided for @scanBarcode.
  ///
  /// In fr, this message translates to:
  /// **'Scanner Code-Barres'**
  String get scanBarcode;

  /// No description provided for @labelImage.
  ///
  /// In fr, this message translates to:
  /// **'Étiquetage d\'Image'**
  String get labelImage;

  /// No description provided for @history.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get history;

  /// No description provided for @settings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settings;

  /// No description provided for @about.
  ///
  /// In fr, this message translates to:
  /// **'À Propos'**
  String get about;

  /// No description provided for @capture.
  ///
  /// In fr, this message translates to:
  /// **'Capturer'**
  String get capture;

  /// No description provided for @gallery.
  ///
  /// In fr, this message translates to:
  /// **'Galerie'**
  String get gallery;

  /// No description provided for @results.
  ///
  /// In fr, this message translates to:
  /// **'Résultats'**
  String get results;

  /// No description provided for @noResults.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat'**
  String get noResults;

  /// No description provided for @processing.
  ///
  /// In fr, this message translates to:
  /// **'Traitement en cours...'**
  String get processing;

  /// No description provided for @copy.
  ///
  /// In fr, this message translates to:
  /// **'Copier'**
  String get copy;

  /// No description provided for @delete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get delete;

  /// No description provided for @clear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer tout'**
  String get clear;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarder'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirm;

  /// No description provided for @darkMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode Sombre'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode Clair'**
  String get lightMode;

  /// No description provided for @language.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get language;

  /// No description provided for @notifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @sounds.
  ///
  /// In fr, this message translates to:
  /// **'Sons'**
  String get sounds;

  /// No description provided for @vibration.
  ///
  /// In fr, this message translates to:
  /// **'Vibration'**
  String get vibration;

  /// No description provided for @soundEnabled.
  ///
  /// In fr, this message translates to:
  /// **'Sons activés'**
  String get soundEnabled;

  /// No description provided for @vibrationEnabled.
  ///
  /// In fr, this message translates to:
  /// **'Vibration activée'**
  String get vibrationEnabled;

  /// No description provided for @notificationsEnabled.
  ///
  /// In fr, this message translates to:
  /// **'Notifications activées'**
  String get notificationsEnabled;

  /// No description provided for @textRecognitionDesc.
  ///
  /// In fr, this message translates to:
  /// **'Extrayez le texte de vos images avec précision'**
  String get textRecognitionDesc;

  /// No description provided for @barcodeDesc.
  ///
  /// In fr, this message translates to:
  /// **'Scannez QR codes et codes-barres instantanément'**
  String get barcodeDesc;

  /// No description provided for @labelingDesc.
  ///
  /// In fr, this message translates to:
  /// **'Identifiez objets, animaux et lieux dans vos photos'**
  String get labelingDesc;

  /// No description provided for @copiedToClipboard.
  ///
  /// In fr, this message translates to:
  /// **'Copié dans le presse-papier'**
  String get copiedToClipboard;

  /// No description provided for @noTextFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun texte détecté dans l\'image'**
  String get noTextFound;

  /// No description provided for @noBarcodeFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun code détecté'**
  String get noBarcodeFound;

  /// No description provided for @noLabelFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucune étiquette trouvée'**
  String get noLabelFound;

  /// No description provided for @confidence.
  ///
  /// In fr, this message translates to:
  /// **'Confiance'**
  String get confidence;

  /// No description provided for @format.
  ///
  /// In fr, this message translates to:
  /// **'Format'**
  String get format;

  /// No description provided for @value.
  ///
  /// In fr, this message translates to:
  /// **'Valeur'**
  String get value;

  /// No description provided for @aboutDescription.
  ///
  /// In fr, this message translates to:
  /// **'VisionAI est une application mobile intelligente qui utilise ML Kit de Firebase pour offrir des fonctionnalités avancées de vision par ordinateur. Développée avec Flutter pour une expérience cross-platform optimale.'**
  String get aboutDescription;

  /// No description provided for @mlKitServices.
  ///
  /// In fr, this message translates to:
  /// **'Services ML Kit utilisés'**
  String get mlKitServices;

  /// No description provided for @textRecognition.
  ///
  /// In fr, this message translates to:
  /// **'Reconnaissance de texte (OCR)'**
  String get textRecognition;

  /// No description provided for @barcodeScanning.
  ///
  /// In fr, this message translates to:
  /// **'Lecture de codes-barres'**
  String get barcodeScanning;

  /// No description provided for @imageLabeling.
  ///
  /// In fr, this message translates to:
  /// **'Étiquetage d\'image'**
  String get imageLabeling;

  /// No description provided for @notificationTitle.
  ///
  /// In fr, this message translates to:
  /// **'VisionAI vous attend !'**
  String get notificationTitle;

  /// No description provided for @notificationBody.
  ///
  /// In fr, this message translates to:
  /// **'Essayez nos outils IA pour analyser vos images aujourd\'hui.'**
  String get notificationBody;

  /// No description provided for @historyEmpty.
  ///
  /// In fr, this message translates to:
  /// **'L\'historique est vide'**
  String get historyEmpty;

  /// No description provided for @deleteConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Êtes-vous sûr de vouloir supprimer ?'**
  String get deleteConfirm;

  /// No description provided for @welcomeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue sur VisionAI'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez un service ML Kit pour commencer'**
  String get welcomeSubtitle;

  /// No description provided for @featureOCR.
  ///
  /// In fr, this message translates to:
  /// **'OCR Avancé'**
  String get featureOCR;

  /// No description provided for @featureBarcode.
  ///
  /// In fr, this message translates to:
  /// **'Code Scanner'**
  String get featureBarcode;

  /// No description provided for @featureLabel.
  ///
  /// In fr, this message translates to:
  /// **'Image AI'**
  String get featureLabel;

  /// No description provided for @selectSource.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionner la source'**
  String get selectSource;

  /// No description provided for @camera.
  ///
  /// In fr, this message translates to:
  /// **'Caméra'**
  String get camera;

  /// No description provided for @pickFromGallery.
  ///
  /// In fr, this message translates to:
  /// **'Depuis la galerie'**
  String get pickFromGallery;

  /// No description provided for @savedToHistory.
  ///
  /// In fr, this message translates to:
  /// **'Résultat sauvegardé'**
  String get savedToHistory;

  /// No description provided for @permissionRequired.
  ///
  /// In fr, this message translates to:
  /// **'Permission requise'**
  String get permissionRequired;

  /// No description provided for @permissionMessage.
  ///
  /// In fr, this message translates to:
  /// **'Cette fonctionnalité nécessite l\'accès à la caméra ou la galerie.'**
  String get permissionMessage;

  /// No description provided for @openSettings.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir les Paramètres'**
  String get openSettings;

  /// No description provided for @version.
  ///
  /// In fr, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @developer.
  ///
  /// In fr, this message translates to:
  /// **'Développeur'**
  String get developer;

  /// No description provided for @contact.
  ///
  /// In fr, this message translates to:
  /// **'Contact'**
  String get contact;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
