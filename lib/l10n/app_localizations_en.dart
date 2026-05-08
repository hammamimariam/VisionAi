// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'VisionAI';

  @override
  String get appSubtitle => 'Mobile Artificial Intelligence';

  @override
  String get home => 'Home';

  @override
  String get scanText => 'Text Recognition';

  @override
  String get scanBarcode => 'Barcode Scanner';

  @override
  String get labelImage => 'Image Labeling';

  @override
  String get history => 'History';

  @override
  String get settings => 'Settings';

  @override
  String get about => 'About';

  @override
  String get capture => 'Capture';

  @override
  String get gallery => 'Gallery';

  @override
  String get results => 'Results';

  @override
  String get noResults => 'No results';

  @override
  String get processing => 'Processing...';

  @override
  String get copy => 'Copy';

  @override
  String get delete => 'Delete';

  @override
  String get clear => 'Clear all';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get language => 'Language';

  @override
  String get notifications => 'Notifications';

  @override
  String get sounds => 'Sounds';

  @override
  String get vibration => 'Vibration';

  @override
  String get soundEnabled => 'Sounds enabled';

  @override
  String get vibrationEnabled => 'Vibration enabled';

  @override
  String get notificationsEnabled => 'Notifications enabled';

  @override
  String get textRecognitionDesc =>
      'Extract text from your images with precision';

  @override
  String get barcodeDesc => 'QR · EAN-13 · Code128 · PDF417';

  @override
  String get labelingDesc =>
      'Identify objects, animals and places in your photos';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get noTextFound => 'No text detected in image';

  @override
  String get noBarcodeFound => 'No code detected';

  @override
  String get noLabelFound => 'No label found';

  @override
  String get confidence => 'Confidence';

  @override
  String get format => 'Format';

  @override
  String get value => 'Value';

  @override
  String get aboutDescription =>
      'VisionAI is an intelligent mobile application that uses Firebase ML Kit to offer advanced computer vision features. Built with Flutter for an optimal cross-platform experience.';

  @override
  String get mlKitServices => 'ML Kit Services';

  @override
  String get textRecognition => 'Text Recognition (OCR)';

  @override
  String get barcodeScanning => 'Barcode Scanning';

  @override
  String get imageLabeling => 'Image Labeling';

  @override
  String get notificationTitle => 'VisionAI is waiting for you!';

  @override
  String get notificationBody =>
      'Try our AI tools to analyze your images today.';

  @override
  String get historyEmpty => 'Your scan results will appear here';

  @override
  String get deleteConfirm => 'Are you sure you want to delete?';

  @override
  String get welcomeTitle => 'Welcome to VisionAI';

  @override
  String get welcomeSubtitle => 'Choose an ML Kit service to get started';

  @override
  String get featureOCR => 'Advanced OCR';

  @override
  String get featureBarcode => 'Code Scanner';

  @override
  String get featureLabel => 'Object AI';

  @override
  String get selectSource => 'Select source';

  @override
  String get camera => 'Camera';

  @override
  String get pickFromGallery => 'From gallery';

  @override
  String get savedToHistory => 'Result saved';

  @override
  String get permissionRequired => 'Permission required';

  @override
  String get permissionMessage =>
      'This feature requires access to camera or gallery.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get version => 'Version';

  @override
  String get developer => 'Developer';

  @override
  String get contact => 'Contact';

  @override
  String get goodGreetingMorning => 'Good morning,';

  @override
  String get goodGreetingAfternoon => 'Good afternoon,';

  @override
  String get goodGreetingEvening => 'Good evening,';

  @override
  String get aiFeatures => 'AI Features';

  @override
  String get onDevice => 'On-device';

  @override
  String get onDeviceAI => 'On-device AI';

  @override
  String get freePlan => 'Free';

  @override
  String get featureOCRDesc => 'Extract text from any image';

  @override
  String get featureBarcodeDesc => 'Scan codes instantly';

  @override
  String get featureLabelDesc => 'Recognize anything with confidence scores';

  @override
  String get featureTranslate => 'Translate';

  @override
  String get featureTranslateDesc => 'Real-time multi-language support';

  @override
  String get offline => '100% Offline';

  @override
  String get privacy => 'Privé';

  @override
  String get realTime => 'Real-time';

  @override
  String get proTip => 'Pro Tip';

  @override
  String get ocrTip =>
      'Best OCR results come from well-lit images with clear fonts.';

  @override
  String get ocrScanner => 'OCR Scanner';

  @override
  String get ocrDesc => 'Extract text from any image';

  @override
  String get readingText => 'Reading text with AI...';

  @override
  String get extractedText => 'Extracted Text';

  @override
  String wordsDetected(Object count) {
    return '$count words detected';
  }

  @override
  String get translateText => 'Translate Text';

  @override
  String get barcodeScanner => 'QR & Barcode Scanner';

  @override
  String get scanningCodes => 'Scanning for codes...';

  @override
  String get supportedFormats => 'Supported Formats';

  @override
  String codesFound(Object count, Object plural) {
    return '$count Code$plural Found';
  }

  @override
  String get detected => '✓ Detected';

  @override
  String get noBarcodeDetected => 'No codes detected';

  @override
  String get clearImageHint => 'Try a clearer, well-lit image.';

  @override
  String get copied => 'Copied!';

  @override
  String get objectRecognition => 'Object Recognition';

  @override
  String get objectDesc => 'AI identifies objects with confidence scores';

  @override
  String get recognizingObjects => 'Recognizing objects...';

  @override
  String objectsFound(Object count) {
    return '$count Objects Found';
  }

  @override
  String get translateLabels => 'Translate';

  @override
  String get reTranslate => 'Re-translate';

  @override
  String get translate => 'Translate';

  @override
  String get textToText => 'Text to text translation (no OCR)';

  @override
  String get originalText => 'Original text';

  @override
  String get typeOrPaste => 'Type or paste text here...';

  @override
  String get translateTo => 'Translate to';

  @override
  String get translating => 'Translating...';

  @override
  String translationResult(Object language) {
    return 'Translation — $language';
  }

  @override
  String get translationFailed => 'Échec de traduction';

  @override
  String get skip => 'Skip';

  @override
  String get continueText => 'Continuer';

  @override
  String get getStarted => 'Get Started';

  @override
  String get obPage1Title => 'See the World\nDifferently';

  @override
  String get obPage1Subtitle =>
      'VisionAid AI uses on-device machine learning to help you understand your visual environment instantly.';

  @override
  String get obPage2Title => 'Scan, Read &\nTranslate';

  @override
  String get obPage2Subtitle =>
      'Extract text from any image with OCR and translate it into your preferred language in real time.';

  @override
  String get obPage3Title => 'Your Intelligent\nAssistant';

  @override
  String get obPage3Subtitle =>
      'Recognize objects with confidence scores, scan QR codes, and get AI insights — all offline.';

  @override
  String get appearance => 'Appearance';

  @override
  String get darkModeSub => 'Switch between light and dark themes';

  @override
  String get appLanguage => 'App Language';

  @override
  String get feedback => 'Feedback';

  @override
  String get soundEffects => 'Sound Effects';

  @override
  String get soundEffectsSub => 'Play sounds on scan results';

  @override
  String get hapticFeedback => 'Haptic Feedback';

  @override
  String get hapticFeedbackSub => 'Vibrate on actions';

  @override
  String get account => 'Account';

  @override
  String get signOut => 'Sign Out';

  @override
  String get signOutConfirm => 'Sign Out';

  @override
  String get signOutMessage => 'Are you sure you want to sign out?';

  @override
  String get chooseImageSource => 'Choose Image Source';

  @override
  String get tapToOpenCamera => 'Tap to open camera or gallery';

  @override
  String couldNotAccessImage(Object error) {
    return 'Could not access image: $error';
  }

  @override
  String get loginSubtitle => 'Your AI Accessibility Assistant';

  @override
  String get signIn => 'Sign In';

  @override
  String get signupTitle => 'Sign Up';

  @override
  String get fullName => 'Full Name';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get password => 'Password';

  @override
  String get createAccount => 'Create Account';

  @override
  String get privacyNote => 'All AI processing happens on your device.';

  @override
  String get aiSubtitle => 'Using on-device AI — no data sent';

  @override
  String get errUserNotFound => 'No account found for that email.';

  @override
  String get errWrongPassword => 'Incorrect password. Please try again.';

  @override
  String get errEmailInUse => 'This email is already registered.';

  @override
  String get errWeakPassword => 'Password must be at least 6 characters.';

  @override
  String get errInvalidEmail => 'Please enter a valid email address.';

  @override
  String get errNetwork => 'Network error. Check your connection.';

  @override
  String get errGeneric => 'Something went wrong. Please try again.';

  @override
  String errorLoadingHistory(Object error) {
    return 'Error loading history: $error';
  }

  @override
  String get itemDeleted => 'Item deleted';

  @override
  String get clearHistory => 'Clear History';

  @override
  String get deleteAllConfirm => 'Delete all saved results?';

  @override
  String get tabAll => 'Tout';

  @override
  String get tabOCR => 'OCR';

  @override
  String get tabQRCode => 'Codes';

  @override
  String get tabObjects => 'Objets';

  @override
  String get noHistory => 'No history yet';

  @override
  String get aboutDescTitle => 'Description';

  @override
  String get technologies => 'Technologies Used';

  @override
  String get features => 'Features';

  @override
  String get featureDarkLight => 'Dark/Light mode';

  @override
  String get featureMultilingual => 'Multilingual (Français, English, العربية)';

  @override
  String get featureHistory => 'History (SQLite)';

  @override
  String get featureNotifications => 'Push Notifications';

  @override
  String get featureSounds => 'Sound Effects';

  @override
  String get featureVibration => 'Haptic Feedback';

  @override
  String get featureCopy => 'Copy to clipboard';

  @override
  String get featureOffline => 'Fully offline AI processing';

  @override
  String get documentation => 'Official Documentation';

  @override
  String get mlKitDocs => 'ML Kit Google Developers';

  @override
  String get mlKitPub => 'pub.dev ML Kit packages';
}
