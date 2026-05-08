# Firebase Setup Checklist

Complete these items to get your app running with Firebase:

## ☐ Firebase Project Setup

- [ ] Go to [Firebase Console](https://console.firebase.google.com)
- [ ] Create new project named `vision-ai-app`
- [ ] Wait for project initialization

## ☐ Android Configuration

- [ ] In Firebase, add Android app
- [ ] Enter package name: `com.example.mlkit_app`
- [ ] Download `google-services.json`
- [ ] Save to `android/app/google-services.json`
- [ ] Verify file exists at correct path

## ☐ iOS Configuration (Optional)

- [ ] In Firebase, add iOS app
- [ ] Enter bundle ID: `com.example.mlkitApp`
- [ ] Download `GoogleService-Info.plist`
- [ ] Save to `ios/Runner/GoogleService-Info.plist`

## ☐ Firebase Credentials

- [ ] Open Firebase Console → Project Settings
- [ ] Copy credentials for Android app:
  - [ ] API Key
  - [ ] App ID
  - [ ] Messaging Sender ID
  - [ ] Project ID
  - [ ] Storage Bucket
- [ ] Update `lib/firebase_options.dart` with Android credentials
- [ ] (Optional) Copy credentials for iOS app and update same file

## ☐ Enable Authentication

- [ ] In Firebase Console → Authentication → Sign-in method
- [ ] Enable "Email/Password" provider
- [ ] Click Save

## ☐ Create Firestore Database

- [ ] In Firebase Console → Firestore Database
- [ ] Click "Create Database"
- [ ] Choose "Start in test mode"
- [ ] Select your preferred region
- [ ] Click Create

## ☐ Update Security Rules

- [ ] Go to Firestore → Rules
- [ ] Copy rules from [FIREBASE_SETUP.md](FIREBASE_SETUP.md#step-6-set-firestore-security-rules)
- [ ] Paste into Rules editor
- [ ] Click Publish

## ☐ Local Development

- [ ] Run `flutter pub get`
- [ ] Optionally run `flutterfire configure` (auto-updates firebase_options.dart)
- [ ] Connect Android device via ADB wireless:
  ```bash
  adb connect <DEVICE_IP>:5555
  ```
- [ ] Run app:
  ```bash
  flutter run
  ```

## ☐ Test Authentication

- [ ] App shows login screen ✓
- [ ] Create new account with email ✓
- [ ] Login with created account ✓
- [ ] User data appears in Firebase Console ✓

## ☐ Test App Features

- [ ] Can use OCR scanning ✓
- [ ] Can use barcode scanning ✓
- [ ] Can use image labeling ✓
- [ ] Can toggle dark mode ✓
- [ ] Can change language ✓
- [ ] Can enable/disable sound ✓
- [ ] Can enable/disable vibration ✓
- [ ] History shows only user's scans ✓
- [ ] Can logout ✓

## ☐ Before Publishing

- [ ] Review Firestore security rules
- [ ] Enable email verification (optional)
- [ ] Implement password reset (optional)
- [ ] Test on multiple devices
- [ ] Update app version in pubspec.yaml
- [ ] Create app signing certificate
- [ ] Set up app distribution

---

**Total time to setup: ~15-20 minutes**

If you get stuck, check [SETUP_COMPLETE.md](SETUP_COMPLETE.md) for detailed explanations.
