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

  /// No description provided for @goodGreetingMorning.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour,'**
  String get goodGreetingMorning;

  /// No description provided for @goodGreetingAfternoon.
  ///
  /// In fr, this message translates to:
  /// **'Bon après-midi,'**
  String get goodGreetingAfternoon;

  /// No description provided for @goodGreetingEvening.
  ///
  /// In fr, this message translates to:
  /// **'Bonsoir,'**
  String get goodGreetingEvening;

  /// No description provided for @aiFeatures.
  ///
  /// In fr, this message translates to:
  /// **'Fonctionnalités IA'**
  String get aiFeatures;

  /// No description provided for @onDevice.
  ///
  /// In fr, this message translates to:
  /// **'Sur l’appareil'**
  String get onDevice;

  /// No description provided for @onDeviceAI.
  ///
  /// In fr, this message translates to:
  /// **'IA sur l’appareil'**
  String get onDeviceAI;

  /// No description provided for @freePlan.
  ///
  /// In fr, this message translates to:
  /// **'Gratuit'**
  String get freePlan;

  /// No description provided for @featureOCRDesc.
  ///
  /// In fr, this message translates to:
  /// **'Extraire du texte depuis une image'**
  String get featureOCRDesc;

  /// No description provided for @featureBarcodeDesc.
  ///
  /// In fr, this message translates to:
  /// **'Scanner des codes instantanément'**
  String get featureBarcodeDesc;

  /// No description provided for @featureLabelDesc.
  ///
  /// In fr, this message translates to:
  /// **'Reconnaître des objets avec score de confiance'**
  String get featureLabelDesc;

  /// No description provided for @featureTranslate.
  ///
  /// In fr, this message translates to:
  /// **'Traduire'**
  String get featureTranslate;

  /// No description provided for @featureTranslateDesc.
  ///
  /// In fr, this message translates to:
  /// **'Support multilingue en temps réel'**
  String get featureTranslateDesc;

  /// No description provided for @offline.
  ///
  /// In fr, this message translates to:
  /// **'100% Hors ligne'**
  String get offline;

  /// No description provided for @privacy.
  ///
  /// In fr, this message translates to:
  /// **'Privé'**
  String get privacy;

  /// No description provided for @realTime.
  ///
  /// In fr, this message translates to:
  /// **'Temps réel'**
  String get realTime;

  /// No description provided for @proTip.
  ///
  /// In fr, this message translates to:
  /// **'Astuce'**
  String get proTip;

  /// No description provided for @ocrTip.
  ///
  /// In fr, this message translates to:
  /// **'Pour de meilleurs résultats OCR, utilisez une bonne lumière et une police nette.'**
  String get ocrTip;

  /// No description provided for @ocrScanner.
  ///
  /// In fr, this message translates to:
  /// **'Scanner OCR'**
  String get ocrScanner;

  /// No description provided for @ocrDesc.
  ///
  /// In fr, this message translates to:
  /// **'Extraire du texte depuis une image'**
  String get ocrDesc;

  /// No description provided for @readingText.
  ///
  /// In fr, this message translates to:
  /// **'Lecture du texte avec IA...'**
  String get readingText;

  /// No description provided for @extractedText.
  ///
  /// In fr, this message translates to:
  /// **'Texte extrait'**
  String get extractedText;

  /// No description provided for @wordsDetected.
  ///
  /// In fr, this message translates to:
  /// **'{count} mots détectés'**
  String wordsDetected(Object count);

  /// No description provided for @translateText.
  ///
  /// In fr, this message translates to:
  /// **'Traduire le texte'**
  String get translateText;

  /// No description provided for @barcodeScanner.
  ///
  /// In fr, this message translates to:
  /// **'Scanner QR & Codes-barres'**
  String get barcodeScanner;

  /// No description provided for @scanningCodes.
  ///
  /// In fr, this message translates to:
  /// **'Recherche de codes...'**
  String get scanningCodes;

  /// No description provided for @supportedFormats.
  ///
  /// In fr, this message translates to:
  /// **'Formats supportés'**
  String get supportedFormats;

  /// No description provided for @codesFound.
  ///
  /// In fr, this message translates to:
  /// **'{count} codes trouvés'**
  String codesFound(Object count, Object plural);

  /// No description provided for @detected.
  ///
  /// In fr, this message translates to:
  /// **'Détecté'**
  String get detected;

  /// No description provided for @noBarcodeDetected.
  ///
  /// In fr, this message translates to:
  /// **'Aucun code détecté'**
  String get noBarcodeDetected;

  /// No description provided for @clearImageHint.
  ///
  /// In fr, this message translates to:
  /// **'Effacez l’image pour rescanner'**
  String get clearImageHint;

  /// No description provided for @copied.
  ///
  /// In fr, this message translates to:
  /// **'Copié'**
  String get copied;

  /// No description provided for @objectRecognition.
  ///
  /// In fr, this message translates to:
  /// **'Reconnaissance d’objets'**
  String get objectRecognition;

  /// No description provided for @objectDesc.
  ///
  /// In fr, this message translates to:
  /// **'L’IA identifie des objets avec score de confiance'**
  String get objectDesc;

  /// No description provided for @recognizingObjects.
  ///
  /// In fr, this message translates to:
  /// **'Reconnaissance des objets...'**
  String get recognizingObjects;

  /// No description provided for @objectsFound.
  ///
  /// In fr, this message translates to:
  /// **'{count} objets trouvés'**
  String objectsFound(Object count);

  /// No description provided for @translateLabels.
  ///
  /// In fr, this message translates to:
  /// **'Traduire'**
  String get translateLabels;

  /// No description provided for @reTranslate.
  ///
  /// In fr, this message translates to:
  /// **'Re-traduire'**
  String get reTranslate;

  /// No description provided for @translate.
  ///
  /// In fr, this message translates to:
  /// **'Traduire'**
  String get translate;

  /// No description provided for @textToText.
  ///
  /// In fr, this message translates to:
  /// **'Traduction texte à texte (sans OCR)'**
  String get textToText;

  /// No description provided for @originalText.
  ///
  /// In fr, this message translates to:
  /// **'Texte original'**
  String get originalText;

  /// No description provided for @typeOrPaste.
  ///
  /// In fr, this message translates to:
  /// **'Saisir ou coller le texte ici...'**
  String get typeOrPaste;

  /// No description provided for @translateTo.
  ///
  /// In fr, this message translates to:
  /// **'Traduire vers'**
  String get translateTo;

  /// No description provided for @translating.
  ///
  /// In fr, this message translates to:
  /// **'Traduction...'**
  String get translating;

  /// No description provided for @translationResult.
  ///
  /// In fr, this message translates to:
  /// **'Traduction — {language}'**
  String translationResult(Object language);

  /// No description provided for @translationFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échec de traduction'**
  String get translationFailed;

  /// No description provided for @skip.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get skip;

  /// No description provided for @continueText.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get continueText;

  /// No description provided for @getStarted.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get getStarted;

  /// No description provided for @obPage1Title.
  ///
  /// In fr, this message translates to:
  /// **'Vision sur l’appareil'**
  String get obPage1Title;

  /// No description provided for @obPage1Subtitle.
  ///
  /// In fr, this message translates to:
  /// **'Analysez et comprenez vos images instantanément avec ML Kit.'**
  String get obPage1Subtitle;

  /// No description provided for @obPage2Title.
  ///
  /// In fr, this message translates to:
  /// **'OCR + Traduction'**
  String get obPage2Title;

  /// No description provided for @obPage2Subtitle.
  ///
  /// In fr, this message translates to:
  /// **'Extrayez du texte et traduisez en quelques secondes.'**
  String get obPage2Subtitle;

  /// No description provided for @obPage3Title.
  ///
  /// In fr, this message translates to:
  /// **'Pour tout le monde'**
  String get obPage3Title;

  /// No description provided for @obPage3Subtitle.
  ///
  /// In fr, this message translates to:
  /// **'Rapide, privé et pensé pour l’accessibilité.'**
  String get obPage3Subtitle;

  /// No description provided for @appearance.
  ///
  /// In fr, this message translates to:
  /// **'Apparence'**
  String get appearance;

  /// No description provided for @darkModeSub.
  ///
  /// In fr, this message translates to:
  /// **'Basculer entre thème clair et sombre'**
  String get darkModeSub;

  /// No description provided for @appLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue de l’app'**
  String get appLanguage;

  /// No description provided for @feedback.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get feedback;

  /// No description provided for @soundEffects.
  ///
  /// In fr, this message translates to:
  /// **'Effets sonores'**
  String get soundEffects;

  /// No description provided for @soundEffectsSub.
  ///
  /// In fr, this message translates to:
  /// **'Jouer des sons sur succès et erreurs'**
  String get soundEffectsSub;

  /// No description provided for @hapticFeedback.
  ///
  /// In fr, this message translates to:
  /// **'Retour haptique'**
  String get hapticFeedback;

  /// No description provided for @hapticFeedbackSub.
  ///
  /// In fr, this message translates to:
  /// **'Vibrer lors du scan et du succès'**
  String get hapticFeedbackSub;

  /// No description provided for @account.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get account;

  /// No description provided for @signOut.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get signOut;

  /// No description provided for @signOutConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter ?'**
  String get signOutConfirm;

  /// No description provided for @signOutMessage.
  ///
  /// In fr, this message translates to:
  /// **'Vous devrez vous reconnecter pour continuer.'**
  String get signOutMessage;

  /// No description provided for @chooseImageSource.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la source de l’image'**
  String get chooseImageSource;

  /// No description provided for @tapToOpenCamera.
  ///
  /// In fr, this message translates to:
  /// **'Touchez pour ouvrir la caméra'**
  String get tapToOpenCamera;

  /// No description provided for @couldNotAccessImage.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d’accéder à l’image : {error}'**
  String couldNotAccessImage(Object error);

  /// No description provided for @loginSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Connectez-vous pour continuer'**
  String get loginSubtitle;

  /// No description provided for @signIn.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get signIn;

  /// No description provided for @signupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Inscription'**
  String get signupTitle;

  /// No description provided for @fullName.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get fullName;

  /// No description provided for @emailAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail'**
  String get emailAddress;

  /// No description provided for @password.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get password;

  /// No description provided for @createAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get createAccount;

  /// No description provided for @privacyNote.
  ///
  /// In fr, this message translates to:
  /// **'Le traitement reste sur votre appareil autant que possible.'**
  String get privacyNote;

  /// No description provided for @aiSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Rapide • Privé • Hors ligne'**
  String get aiSubtitle;

  /// No description provided for @errUserNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateur introuvable'**
  String get errUserNotFound;

  /// No description provided for @errWrongPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe incorrect'**
  String get errWrongPassword;

  /// No description provided for @errEmailInUse.
  ///
  /// In fr, this message translates to:
  /// **'E-mail déjà utilisé'**
  String get errEmailInUse;

  /// No description provided for @errWeakPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe trop faible'**
  String get errWeakPassword;

  /// No description provided for @errInvalidEmail.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail invalide'**
  String get errInvalidEmail;

  /// No description provided for @errNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Erreur réseau. Réessayez.'**
  String get errNetwork;

  /// No description provided for @errGeneric.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue. Réessayez.'**
  String get errGeneric;

  /// No description provided for @errorLoadingHistory.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors du chargement : {error}'**
  String errorLoadingHistory(Object error);

  /// No description provided for @itemDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Élément supprimé'**
  String get itemDeleted;

  /// No description provided for @clearHistory.
  ///
  /// In fr, this message translates to:
  /// **'Effacer l’historique'**
  String get clearHistory;

  /// No description provided for @deleteAllConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer tout ?'**
  String get deleteAllConfirm;

  /// No description provided for @tabAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout'**
  String get tabAll;

  /// No description provided for @tabOCR.
  ///
  /// In fr, this message translates to:
  /// **'OCR'**
  String get tabOCR;

  /// No description provided for @tabQRCode.
  ///
  /// In fr, this message translates to:
  /// **'Codes'**
  String get tabQRCode;

  /// No description provided for @tabObjects.
  ///
  /// In fr, this message translates to:
  /// **'Objets'**
  String get tabObjects;

  /// No description provided for @noHistory.
  ///
  /// In fr, this message translates to:
  /// **'Aucun historique'**
  String get noHistory;

  /// No description provided for @aboutDescTitle.
  ///
  /// In fr, this message translates to:
  /// **'À propos de VisionAI'**
  String get aboutDescTitle;

  /// No description provided for @technologies.
  ///
  /// In fr, this message translates to:
  /// **'Technologies'**
  String get technologies;

  /// No description provided for @features.
  ///
  /// In fr, this message translates to:
  /// **'Fonctionnalités'**
  String get features;

  /// No description provided for @featureDarkLight.
  ///
  /// In fr, this message translates to:
  /// **'Mode sombre et clair'**
  String get featureDarkLight;

  /// No description provided for @featureMultilingual.
  ///
  /// In fr, this message translates to:
  /// **'Interface multilingue'**
  String get featureMultilingual;

  /// No description provided for @featureHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique des résultats'**
  String get featureHistory;

  /// No description provided for @featureNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get featureNotifications;

  /// No description provided for @featureSounds.
  ///
  /// In fr, this message translates to:
  /// **'Effets sonores'**
  String get featureSounds;

  /// No description provided for @featureVibration.
  ///
  /// In fr, this message translates to:
  /// **'Retour haptique'**
  String get featureVibration;

  /// No description provided for @featureCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier les résultats'**
  String get featureCopy;

  /// No description provided for @featureOffline.
  ///
  /// In fr, this message translates to:
  /// **'Fonctionne hors ligne'**
  String get featureOffline;

  /// No description provided for @documentation.
  ///
  /// In fr, this message translates to:
  /// **'Documentation'**
  String get documentation;

  /// No description provided for @mlKitDocs.
  ///
  /// In fr, this message translates to:
  /// **'Docs Google ML Kit'**
  String get mlKitDocs;

  /// No description provided for @mlKitPub.
  ///
  /// In fr, this message translates to:
  /// **'Packages ML Kit sur pub.dev'**
  String get mlKitPub;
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
