// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'VisionAI';

  @override
  String get appSubtitle => 'الذكاء الاصطناعي المحمول';

  @override
  String get home => 'الرئيسية';

  @override
  String get scanText => 'التعرف على النص';

  @override
  String get scanBarcode => 'مسح الباركود';

  @override
  String get labelImage => 'تصنيف الصور';

  @override
  String get history => 'السجل';

  @override
  String get settings => 'الإعدادات';

  @override
  String get about => 'حول';

  @override
  String get capture => 'التقاط';

  @override
  String get gallery => 'المعرض';

  @override
  String get results => 'النتائج';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String get processing => 'جارٍ المعالجة...';

  @override
  String get copy => 'نسخ';

  @override
  String get delete => 'حذف';

  @override
  String get clear => 'مسح الكل';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get language => 'اللغة';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get sounds => 'الأصوات';

  @override
  String get vibration => 'الاهتزاز';

  @override
  String get soundEnabled => 'الأصوات مفعلة';

  @override
  String get vibrationEnabled => 'الاهتزاز مفعل';

  @override
  String get notificationsEnabled => 'الإشعارات مفعلة';

  @override
  String get textRecognitionDesc => 'استخرج النص من صورك بدقة عالية';

  @override
  String get barcodeDesc => 'امسح رموز QR والباركود فورًا';

  @override
  String get labelingDesc => 'تعرف على الأشياء والحيوانات والأماكن في صورك';

  @override
  String get copiedToClipboard => 'تم النسخ إلى الحافظة';

  @override
  String get noTextFound => 'لم يتم اكتشاف أي نص في الصورة';

  @override
  String get noBarcodeFound => 'لم يتم اكتشاف أي كود';

  @override
  String get noLabelFound => 'لم يتم العثور على تصنيف';

  @override
  String get confidence => 'الثقة';

  @override
  String get format => 'التنسيق';

  @override
  String get value => 'القيمة';

  @override
  String get aboutDescription =>
      'VisionAI هو تطبيق محمول ذكي يستخدم Firebase ML Kit لتقديم ميزات رؤية حاسوبية متقدمة. مبني باستخدام Flutter لتجربة متعددة المنصات مثالية.';

  @override
  String get mlKitServices => 'خدمات ML Kit المستخدمة';

  @override
  String get textRecognition => 'التعرف على النص (OCR)';

  @override
  String get barcodeScanning => 'مسح الباركود';

  @override
  String get imageLabeling => 'تصنيف الصور';

  @override
  String get notificationTitle => 'VisionAI بانتظارك!';

  @override
  String get notificationBody => 'جرّب أدواتنا الذكية لتحليل صورك اليوم.';

  @override
  String get historyEmpty => 'السجل فارغ';

  @override
  String get deleteConfirm => 'هل أنت متأكد من الحذف؟';

  @override
  String get welcomeTitle => 'مرحباً بك في VisionAI';

  @override
  String get welcomeSubtitle => 'اختر خدمة ML Kit للبدء';

  @override
  String get featureOCR => 'OCR متقدم';

  @override
  String get featureBarcode => 'ماسح الكود';

  @override
  String get featureLabel => 'ذكاء الصورة';

  @override
  String get selectSource => 'اختر المصدر';

  @override
  String get camera => 'الكاميرا';

  @override
  String get pickFromGallery => 'من المعرض';

  @override
  String get savedToHistory => 'تم حفظ النتيجة';

  @override
  String get permissionRequired => 'إذن مطلوب';

  @override
  String get permissionMessage =>
      'هذه الميزة تتطلب الوصول إلى الكاميرا أو المعرض.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get version => 'الإصدار';

  @override
  String get developer => 'المطور';

  @override
  String get contact => 'التواصل';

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
