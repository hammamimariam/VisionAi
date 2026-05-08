# VisionAI - Firebase Setup Guide

Your app has been simplified and now includes Firebase Authentication. Follow these steps to configure Firebase:

## Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add Project"
3. Enter project name: `vision-ai-app`
4. Click "Create Project"
5. Wait for project creation

## Step 2: Configure Android App

1. In Firebase Console, click "Add App" → "Android"
2. Register App:
   - **Package name**: `com.example.mlkit_app` (or your actual package name)
   - **App nickname**: `VisionAI Android`
   - Leave SHA-1 empty for now
3. Download `google-services.json`
4. Place it in: `android/app/google-services.json`

## Step 3: Configure iOS App

1. In Firebase Console, click "Add App" → "iOS"
2. Register App:
   - **Bundle ID**: `com.example.mlkitApp`
   - **App nickname**: `VisionAI iOS`
3. Download `GoogleService-Info.plist`
4. Place it in: `ios/Runner/GoogleService-Info.plist`

## Step 4: Enable Authentication

1. In Firebase Console → Authentication → Sign-in method
2. Enable "Email/Password"
3. Click "Save"

## Step 5: Create Firestore Database

1. In Firebase Console → Firestore Database
2. Click "Create Database"
3. Choose "Start in test mode"
4. Select region closest to you
5. Click "Create"

## Step 6: Set Firestore Security Rules

In Firestore → Rules, replace with:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid} {
      allow read, write: if request.auth.uid == uid;
    }
    match /results/{uid}/data/{document=**} {
      allow read, write: if request.auth.uid == uid;
    }
  }
}
```

Then click "Publish"

## Step 7: Update firebase_options.dart

Copy your Firebase config values from Firebase Console → Project Settings → Your apps:

For Android:
- API Key
- App ID  
- Messaging Sender ID
- Project ID
- Storage Bucket

For iOS:
- API Key
- App ID
- Messaging Sender ID
- Project ID
- Bundle ID

Update `lib/firebase_options.dart` with these values.

## Step 8: Install Dependencies

```bash
flutter pub get
flutterfire configure  # Recommended to run this command
```

## Step 9: Build & Run

```bash
# For Android (wireless debug)
adb connect <DEVICE_IP>:5555
flutter run -d "device_name"

# Or
flutter devices
flutter run
```

## Important Notes

- **Test Mode**: Firebase is in test mode for now. Set proper security rules before publishing.
- **Email Verification**: Consider adding email verification for production.
- **Password Reset**: Implement password reset screen if needed.
- **User Data**: User settings are now stored in Firestore under `users/{uid}` collection.
- **Results**: Scan results are still stored locally in SQLite but filtered by `uid`.

## Troubleshooting

**Error: "Plugin project :firebase_core not found"**
- Run `flutter pub get`
- Run `flutterfire configure`

**Error: "google-services.json not found"**
- Make sure file is in `android/app/` directory
- Rebuild APK: `flutter clean && flutter pub get && flutter run`

**Auth not working**
- Check Firebase Console → Authentication enabled
- Verify Email/Password provider is enabled
- Check internet connection on device

## Features Added

✅ Firebase Authentication (Email/Password)
✅ Simplified Settings with:
  - Dark Mode
  - Language Selection
  - Sound/Vibration Control
  - User Logout

✅ ML Kit Features (unchanged):
  - Text Recognition (OCR)
  - Barcode Scanning
  - Image Labeling
  - Translation (optional)

✅ Per-User Data:
  - Scan history separated by user
  - User settings stored in Firestore
