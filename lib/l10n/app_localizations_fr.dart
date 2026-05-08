// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'VisionAI';

  @override
  String get appSubtitle => 'Intelligence Artificielle Mobile';

  @override
  String get home => 'Accueil';

  @override
  String get scanText => 'Reconnaissance de Texte';

  @override
  String get scanBarcode => 'Scanner Code-Barres';

  @override
  String get labelImage => 'Étiquetage d\'Image';

  @override
  String get history => 'Historique';

  @override
  String get settings => 'Paramètres';

  @override
  String get about => 'À Propos';

  @override
  String get capture => 'Capturer';

  @override
  String get gallery => 'Galerie';

  @override
  String get results => 'Résultats';

  @override
  String get noResults => 'Aucun résultat';

  @override
  String get processing => 'Traitement en cours...';

  @override
  String get copy => 'Copier';

  @override
  String get delete => 'Supprimer';

  @override
  String get clear => 'Effacer tout';

  @override
  String get save => 'Sauvegarder';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get darkMode => 'Mode Sombre';

  @override
  String get lightMode => 'Mode Clair';

  @override
  String get language => 'Langue';

  @override
  String get notifications => 'Notifications';

  @override
  String get sounds => 'Sons';

  @override
  String get vibration => 'Vibration';

  @override
  String get soundEnabled => 'Sons activés';

  @override
  String get vibrationEnabled => 'Vibration activée';

  @override
  String get notificationsEnabled => 'Notifications activées';

  @override
  String get textRecognitionDesc =>
      'Extrayez le texte de vos images avec précision';

  @override
  String get barcodeDesc => 'Scannez QR codes et codes-barres instantanément';

  @override
  String get labelingDesc =>
      'Identifiez objets, animaux et lieux dans vos photos';

  @override
  String get copiedToClipboard => 'Copié dans le presse-papier';

  @override
  String get noTextFound => 'Aucun texte détecté dans l\'image';

  @override
  String get noBarcodeFound => 'Aucun code détecté';

  @override
  String get noLabelFound => 'Aucune étiquette trouvée';

  @override
  String get confidence => 'Confiance';

  @override
  String get format => 'Format';

  @override
  String get value => 'Valeur';

  @override
  String get aboutDescription =>
      'VisionAI est une application mobile intelligente qui utilise ML Kit de Firebase pour offrir des fonctionnalités avancées de vision par ordinateur. Développée avec Flutter pour une expérience cross-platform optimale.';

  @override
  String get mlKitServices => 'Services ML Kit utilisés';

  @override
  String get textRecognition => 'Reconnaissance de texte (OCR)';

  @override
  String get barcodeScanning => 'Lecture de codes-barres';

  @override
  String get imageLabeling => 'Étiquetage d\'image';

  @override
  String get notificationTitle => 'VisionAI vous attend !';

  @override
  String get notificationBody =>
      'Essayez nos outils IA pour analyser vos images aujourd\'hui.';

  @override
  String get historyEmpty => 'L\'historique est vide';

  @override
  String get deleteConfirm => 'Êtes-vous sûr de vouloir supprimer ?';

  @override
  String get welcomeTitle => 'Bienvenue sur VisionAI';

  @override
  String get welcomeSubtitle => 'Choisissez un service ML Kit pour commencer';

  @override
  String get featureOCR => 'OCR Avancé';

  @override
  String get featureBarcode => 'Code Scanner';

  @override
  String get featureLabel => 'Image AI';

  @override
  String get selectSource => 'Sélectionner la source';

  @override
  String get camera => 'Caméra';

  @override
  String get pickFromGallery => 'Depuis la galerie';

  @override
  String get savedToHistory => 'Résultat sauvegardé';

  @override
  String get permissionRequired => 'Permission requise';

  @override
  String get permissionMessage =>
      'Cette fonctionnalité nécessite l\'accès à la caméra ou la galerie.';

  @override
  String get openSettings => 'Ouvrir les Paramètres';

  @override
  String get version => 'Version';

  @override
  String get developer => 'Développeur';

  @override
  String get contact => 'Contact';

  @override
  String get goodGreetingMorning => 'Bonjour,';

  @override
  String get goodGreetingAfternoon => 'Bon après-midi,';

  @override
  String get goodGreetingEvening => 'Bonsoir,';

  @override
  String get aiFeatures => 'Fonctionnalités IA';

  @override
  String get onDevice => 'Sur l’appareil';

  @override
  String get onDeviceAI => 'IA sur l’appareil';

  @override
  String get freePlan => 'Gratuit';

  @override
  String get featureOCRDesc => 'Extraire du texte depuis une image';

  @override
  String get featureBarcodeDesc => 'Scanner des codes instantanément';

  @override
  String get featureLabelDesc =>
      'Reconnaître des objets avec score de confiance';

  @override
  String get featureTranslate => 'Traduire';

  @override
  String get featureTranslateDesc => 'Support multilingue en temps réel';

  @override
  String get offline => '100% Hors ligne';

  @override
  String get privacy => 'Privé';

  @override
  String get realTime => 'Temps réel';

  @override
  String get proTip => 'Astuce';

  @override
  String get ocrTip =>
      'Pour de meilleurs résultats OCR, utilisez une bonne lumière et une police nette.';

  @override
  String get ocrScanner => 'Scanner OCR';

  @override
  String get ocrDesc => 'Extraire du texte depuis une image';

  @override
  String get readingText => 'Lecture du texte avec IA...';

  @override
  String get extractedText => 'Texte extrait';

  @override
  String wordsDetected(Object count) {
    return '$count mots détectés';
  }

  @override
  String get translateText => 'Traduire le texte';

  @override
  String get barcodeScanner => 'Scanner QR & Codes-barres';

  @override
  String get scanningCodes => 'Recherche de codes...';

  @override
  String get supportedFormats => 'Formats supportés';

  @override
  String codesFound(Object count, Object plural) {
    return '$count codes trouvés';
  }

  @override
  String get detected => 'Détecté';

  @override
  String get noBarcodeDetected => 'Aucun code détecté';

  @override
  String get clearImageHint => 'Effacez l’image pour rescanner';

  @override
  String get copied => 'Copié';

  @override
  String get objectRecognition => 'Reconnaissance d’objets';

  @override
  String get objectDesc => 'L’IA identifie des objets avec score de confiance';

  @override
  String get recognizingObjects => 'Reconnaissance des objets...';

  @override
  String objectsFound(Object count) {
    return '$count objets trouvés';
  }

  @override
  String get translateLabels => 'Traduire';

  @override
  String get reTranslate => 'Re-traduire';

  @override
  String get translate => 'Traduire';

  @override
  String get textToText => 'Traduction texte à texte (sans OCR)';

  @override
  String get originalText => 'Texte original';

  @override
  String get typeOrPaste => 'Saisir ou coller le texte ici...';

  @override
  String get translateTo => 'Traduire vers';

  @override
  String get translating => 'Traduction...';

  @override
  String translationResult(Object language) {
    return 'Traduction — $language';
  }

  @override
  String get translationFailed => 'Échec de traduction';

  @override
  String get skip => 'Passer';

  @override
  String get continueText => 'Continuer';

  @override
  String get getStarted => 'Commencer';

  @override
  String get obPage1Title => 'Vision sur l’appareil';

  @override
  String get obPage1Subtitle =>
      'Analysez et comprenez vos images instantanément avec ML Kit.';

  @override
  String get obPage2Title => 'OCR + Traduction';

  @override
  String get obPage2Subtitle =>
      'Extrayez du texte et traduisez en quelques secondes.';

  @override
  String get obPage3Title => 'Pour tout le monde';

  @override
  String get obPage3Subtitle => 'Rapide, privé et pensé pour l’accessibilité.';

  @override
  String get appearance => 'Apparence';

  @override
  String get darkModeSub => 'Basculer entre thème clair et sombre';

  @override
  String get appLanguage => 'Langue de l’app';

  @override
  String get feedback => 'Retour';

  @override
  String get soundEffects => 'Effets sonores';

  @override
  String get soundEffectsSub => 'Jouer des sons sur succès et erreurs';

  @override
  String get hapticFeedback => 'Retour haptique';

  @override
  String get hapticFeedbackSub => 'Vibrer lors du scan et du succès';

  @override
  String get account => 'Compte';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get signOutConfirm => 'Se déconnecter ?';

  @override
  String get signOutMessage => 'Vous devrez vous reconnecter pour continuer.';

  @override
  String get chooseImageSource => 'Choisir la source de l’image';

  @override
  String get tapToOpenCamera => 'Touchez pour ouvrir la caméra';

  @override
  String couldNotAccessImage(Object error) {
    return 'Impossible d’accéder à l’image : $error';
  }

  @override
  String get loginSubtitle => 'Connectez-vous pour continuer';

  @override
  String get signIn => 'Connexion';

  @override
  String get signupTitle => 'Inscription';

  @override
  String get fullName => 'Nom complet';

  @override
  String get emailAddress => 'Adresse e-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get privacyNote =>
      'Le traitement reste sur votre appareil autant que possible.';

  @override
  String get aiSubtitle => 'Rapide • Privé • Hors ligne';

  @override
  String get errUserNotFound => 'Utilisateur introuvable';

  @override
  String get errWrongPassword => 'Mot de passe incorrect';

  @override
  String get errEmailInUse => 'E-mail déjà utilisé';

  @override
  String get errWeakPassword => 'Mot de passe trop faible';

  @override
  String get errInvalidEmail => 'Adresse e-mail invalide';

  @override
  String get errNetwork => 'Erreur réseau. Réessayez.';

  @override
  String get errGeneric => 'Une erreur est survenue. Réessayez.';

  @override
  String errorLoadingHistory(Object error) {
    return 'Erreur lors du chargement : $error';
  }

  @override
  String get itemDeleted => 'Élément supprimé';

  @override
  String get clearHistory => 'Effacer l’historique';

  @override
  String get deleteAllConfirm => 'Supprimer tout ?';

  @override
  String get tabAll => 'Tout';

  @override
  String get tabOCR => 'OCR';

  @override
  String get tabQRCode => 'Codes';

  @override
  String get tabObjects => 'Objets';

  @override
  String get noHistory => 'Aucun historique';

  @override
  String get aboutDescTitle => 'À propos de VisionAI';

  @override
  String get technologies => 'Technologies';

  @override
  String get features => 'Fonctionnalités';

  @override
  String get featureDarkLight => 'Mode sombre et clair';

  @override
  String get featureMultilingual => 'Interface multilingue';

  @override
  String get featureHistory => 'Historique des résultats';

  @override
  String get featureNotifications => 'Notifications';

  @override
  String get featureSounds => 'Effets sonores';

  @override
  String get featureVibration => 'Retour haptique';

  @override
  String get featureCopy => 'Copier les résultats';

  @override
  String get featureOffline => 'Fonctionne hors ligne';

  @override
  String get documentation => 'Documentation';

  @override
  String get mlKitDocs => 'Docs Google ML Kit';

  @override
  String get mlKitPub => 'Packages ML Kit sur pub.dev';
}
