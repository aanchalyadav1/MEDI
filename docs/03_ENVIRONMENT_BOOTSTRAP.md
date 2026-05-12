# MediPulse AI - Environment Bootstrapping Guide

## Overview

This document provides the exact setup sequence for a fresh clone of MediPulse AI, including dependency installation, configuration, and startup validation.

## Fresh Clone Setup Sequence

### Step 1: Repository Clone

```bash
# Clone repository
git clone https://github.com/your-org/medipulse-ai.git
cd medipulse-ai

# Verify structure
ls -la
```

Expected structure:
```
medipulse-ai/
├── android/
├── ios/
├── lib/
├── test/
├── pubspec.yaml
├── README.md
└── docs/
```

### Step 2: Flutter Environment Check

```bash
# Verify Flutter installation
flutter --version
# Expected: Flutter 3.16.0+ or higher

# Run doctor
flutter doctor
# Expected: All checks pass (except optional tools)

# Accept Android licenses
flutter doctor --android-licenses
```

### Step 3: Dependency Installation

```bash
# Install Flutter dependencies
flutter pub get

# Verify no dependency conflicts
flutter pub deps

# Expected output: No conflicts, all dependencies resolved
```

### Step 4: Environment Configuration

#### Create .env File

```bash
# Create .env file in project root
touch .env
```

Add the following content:

```env
# Environment
ENVIRONMENT=development
FLAVOR=dev

# Firebase Configuration
FIREBASE_API_KEY=your_firebase_api_key
FIREBASE_AUTH_DOMAIN=your_project.firebaseapp.com
FIREBASE_PROJECT_ID=your_project_id
FIREBASE_STORAGE_BUCKET=your_project.appspot.com
FIREBASE_MESSAGING_SENDER_ID=your_sender_id
FIREBASE_APP_ID=your_app_id

# Supabase Configuration
SUPABASE_URL=your_supabase_url
SUPABASE_ANON_KEY=your_supabase_anon_key
SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key

# API Configuration
API_BASE_URL=https://api.medipulse.ai/dev
API_TIMEOUT=30000

# Feature Flags
ENABLE_OFFLINE_SYNC=true
ENABLE_VOICE_AI=true
ENABLE_OCR=true
ENABLE_ANALYTICS=true

# Logging
LOG_LEVEL=debug
ENABLE_CRASHLYTICS=true
```

#### Add .env to .gitignore

```bash
# Ensure .env is in .gitignore
echo ".env" >> .gitignore
```

### Step 5: Firebase Configuration

#### Android Setup

```bash
# Download google-services.json from Firebase Console
# Place in: android/app/google-services.json

# Verify file exists
ls android/app/google-services.json
```

Update `android/app/build.gradle`:

```gradle
apply plugin: 'com.google.gms.google-services'
```

Update `android/build.gradle`:

```gradle
dependencies {
    classpath 'com.google.gms:google-services:4.3.15'
}
```

#### iOS Setup (macOS only)

```bash
# Download GoogleService-Info.plist from Firebase Console
# Place in: ios/Runner/GoogleService-Info.plist

# Verify file exists
ls ios/Runner/GoogleService-Info.plist
```

Add to `ios/Runner/Info.plist`:

```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleTypeRole</key>
        <string>Editor</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>YOUR_REVERSED_CLIENT_ID</string>
        </array>
    </dict>
</array>
```

### Step 6: Supabase Configuration

```bash
# Install Supabase CLI (if not installed)
npm install -g supabase

# Login to Supabase
supabase login

# Link project
supabase link --project-ref your-project-ref

# Run database migrations
supabase db push

# Start local Supabase (for development)
supabase start
```

### Step 7: Code Generation

```bash
# Install build_runner
flutter pub add build_runner --dev

# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# Expected output: Generated files for models, repositories, etc.
```

### Step 8: Asset Configuration

#### Create Required Folders

```bash
# Create asset folders
mkdir -p assets/images
mkdir -p assets/icons
mkdir -p assets/fonts
mkdir -p assets/sounds
```

#### Add Assets to pubspec.yaml

```yaml
flutter:
  uses-material-design: true

  assets:
    - assets/images/
    - assets/icons/
    - assets/sounds/

  fonts:
    - family: Inter
      fonts:
        - asset: assets/fonts/Inter-Regular.ttf
        - asset: assets/fonts/Inter-Medium.ttf
          weight: 500
        - asset: assets/fonts/Inter-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/Inter-Bold.ttf
          weight: 700
```

### Step 9: Local Database Initialization

Hive is automatically initialized on app startup. No manual setup required.

To verify Hive initialization:

```bash
# Run app once
flutter run

# Check for Hive files in app data directory
# Android: /data/data/com.medipulse.ai/files/
# iOS: <App_Home>/Library/Application Support/
```

### Step 10: Migration Execution

```bash
# Run Supabase migrations
supabase db push

# Verify migrations
supabase db reset

# Check database schema
supabase db diff --use-migra
```

### Step 11: Flavor Setup (Optional)

#### Android Flavors

Create `android/app/build.gradle` flavor configuration:

```gradle
android {
    flavorDimensions "environment"
    
    productFlavors {
        dev {
            dimension "environment"
            applicationIdSuffix ".dev"
            versionNameSuffix "-dev"
        }
        staging {
            dimension "environment"
            applicationIdSuffix ".staging"
            versionNameSuffix "-staging"
        }
        prod {
            dimension "environment"
        }
    }
}
```

#### iOS Flavors (macOS only)

Create schemes in Xcode for dev, staging, and prod configurations.

### Step 12: Startup Validation

```bash
# Clean build
flutter clean

# Get dependencies
flutter pub get

# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# Analyze code
flutter analyze

# Expected: No errors, warnings acceptable

# Run tests
flutter test

# Expected: All tests pass

# Run app
flutter run

# Expected: App launches successfully, splash screen appears
```

## Required Files Checklist

### Root Directory
- ✅ `pubspec.yaml`
- ✅ `.env` (not in git)
- ✅ `.gitignore`
- ✅ `README.md`
- ✅ `analysis_options.yaml`

### Android
- ✅ `android/app/google-services.json` (not in git)
- ✅ `android/app/build.gradle`
- ✅ `android/build.gradle`
- ✅ `android/settings.gradle`
- ✅ `android/gradle.properties`

### iOS (macOS only)
- ✅ `ios/Runner/GoogleService-Info.plist` (not in git)
- ✅ `ios/Runner/Info.plist`
- ✅ `ios/Podfile`
- ✅ `ios/Podfile.lock`

### Assets
- ✅ `assets/images/` (with placeholder images)
- ✅ `assets/icons/` (with app icons)
- ✅ `assets/sounds/` (with notification sounds)

## Startup Validation Checklist

### Pre-Launch Checks
- ✅ Flutter version >= 3.16.0
- ✅ Dart version >= 3.2.0
- ✅ All dependencies installed
- ✅ No dependency conflicts
- ✅ .env file configured
- ✅ Firebase config files in place
- ✅ Supabase project linked
- ✅ Database migrations applied
- ✅ Code generation completed
- ✅ Assets configured

### Launch Checks
- ✅ App launches without crash
- ✅ Splash screen displays
- ✅ Navigation to onboarding/login works
- ✅ Authentication flow works
- ✅ Local database initializes
- ✅ Hive boxes created
- ✅ No console errors
- ✅ No unhandled exceptions

### Post-Launch Checks
- ✅ User can signup/login
- ✅ Dashboard loads
- ✅ Medicine list loads
- ✅ Reminders can be scheduled
- ✅ Offline mode works
- ✅ Sync works when online
- ✅ Notifications fire
- ✅ AI chatbot responds
- ✅ Emergency system works

## Troubleshooting

### Dependency Issues

```bash
# Clean and reinstall
flutter clean
flutter pub cache repair
flutter pub get
```

### Firebase Issues

```bash
# Verify Firebase project
firebase projects:list

# Re-download google-services.json
# Ensure correct project selected
```

### Supabase Issues

```bash
# Reset local Supabase
supabase stop
supabase start

# Re-link project
supabase unlink
supabase link --project-ref your-project-ref
```

### Code Generation Issues

```bash
# Clean generated files
flutter pub run build_runner clean

# Rebuild
flutter pub run build_runner build --delete-conflicting-outputs
```

### Build Issues

```bash
# Android
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run

# iOS (macOS)
cd ios
rm -rf Pods
rm Podfile.lock
pod install
cd ..
flutter clean
flutter pub get
flutter run
```

## Environment-Specific Configurations

### Development
- Local Supabase instance
- Firebase development project
- Debug logging enabled
- Crashlytics disabled
- Mock AI responses

### Staging
- Staging Supabase project
- Firebase staging project
- Info logging enabled
- Crashlytics enabled
- Real AI responses

### Production
- Production Supabase project
- Firebase production project
- Error logging only
- Crashlytics enabled
- Real AI responses
- ProGuard/R8 enabled (Android)
- App thinning enabled (iOS)

## Next Steps

After completing environment bootstrapping:

1. Review [Full Run Commands](./04_RUN_COMMANDS.md)
2. Set up [End-to-End Testing](./05_E2E_TESTING.md)
3. Configure [Monitoring & Observability](./06_MONITORING_SETUP.md)
4. Review [Deployment Pipeline](./07_DEPLOYMENT_PIPELINE.md)
