import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';

// ─── Text Recognition (OCR) ───────────────────────────────────────────────────

class TextRecognitionService {
  static final TextRecognizer _recognizer =
      TextRecognizer(script: TextRecognitionScript.latin);

  static Future<String> recognizeText(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    final recognizedText = await _recognizer.processImage(inputImage);
    return recognizedText.text;
  }

  static Future<RecognizedText> recognizeTextDetailed(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    return await _recognizer.processImage(inputImage);
  }

  static void dispose() {
    _recognizer.close();
  }
}

// ─── Barcode Scanning ─────────────────────────────────────────────────────────

class BarcodeScanService {
  static final BarcodeScanner _scanner = BarcodeScanner(
    formats: [
      BarcodeFormat.qrCode,
      BarcodeFormat.ean13,
      BarcodeFormat.ean8,
      BarcodeFormat.code128,
      BarcodeFormat.code39,
      BarcodeFormat.upca,
      BarcodeFormat.upce,
      BarcodeFormat.pdf417,
      BarcodeFormat.aztec,
      BarcodeFormat.dataMatrix,
    ],
  );

  static Future<List<Barcode>> scanBarcodes(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    return await _scanner.processImage(inputImage);
  }

  static String getBarcodeTypeName(BarcodeType type) {
    switch (type) {
      case BarcodeType.wifi:
        return 'WiFi';
      case BarcodeType.url:
        return 'URL';
      case BarcodeType.email:
        return 'Email';
      case BarcodeType.phone:
        return 'Téléphone';
      case BarcodeType.sms:
        return 'SMS';
      case BarcodeType.contactInfo:
        return 'Contact';
      case BarcodeType.calendarEvent:
        return 'Événement';
      case BarcodeType.isbn:
        return 'ISBN';
      case BarcodeType.product:
        return 'Produit';
      case BarcodeType.text:
        return 'Texte';
      default:
        return 'Inconnu';
    }
  }

  static String getFormatName(BarcodeFormat format) {
    switch (format) {
      case BarcodeFormat.qrCode:
        return 'QR Code';
      case BarcodeFormat.ean13:
        return 'EAN-13';
      case BarcodeFormat.ean8:
        return 'EAN-8';
      case BarcodeFormat.code128:
        return 'Code 128';
      case BarcodeFormat.code39:
        return 'Code 39';
      case BarcodeFormat.upca:
        return 'UPC-A';
      case BarcodeFormat.upce:
        return 'UPC-E';
      case BarcodeFormat.pdf417:
        return 'PDF417';
      case BarcodeFormat.aztec:
        return 'Aztec';
      case BarcodeFormat.dataMatrix:
        return 'Data Matrix';
      default:
        return 'Autre';
    }
  }

  static void dispose() {
    _scanner.close();
  }
}

// ─── Image Labeling ───────────────────────────────────────────────────────────

class ImageLabelingService {
  static final ImageLabeler _labeler = ImageLabeler(
    options: ImageLabelerOptions(confidenceThreshold: 0.5),
  );

  static Future<List<ImageLabel>> labelImage(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    final labels = await _labeler.processImage(inputImage);
    labels.sort((a, b) => b.confidence.compareTo(a.confidence));
    return labels;
  }

  static void dispose() {
    _labeler.close();
  }
}
