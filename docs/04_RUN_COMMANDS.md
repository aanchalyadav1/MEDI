# MediPulse AI - Full Run Commands

## Overview

This document provides all runtime commands for MediPulse AI, including development, staging, and production builds for Android, iOS, and web platforms.

## Flutter Commands

### Dependency Management

```bash
# Install dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade

# Check for outdated dependencies
flutter pub outdated

# Clean dependencies
flutter clean

# Verify dependencies
flutter pub deps
```

### Code Analysis

```bash
# Analyze code
flutter analyze

# Fix linting issues
dart fix --apply

# Format code
dart format .

# Check formatting
dart format --output=none --set-exit-if-changed .
```

### Code Generation

```bash
# Run build_runner
flutter pub run build_runner build --delete-conflicting-outputs

# Clean generated files
flutter pub run build_runner clean

# Watch for changes (development)
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/features/auth/presentation/pages/login_page_test.dart

# Run integration tests
flutter test integration_test/

# Run tests in watch mode
flutter test --watch
```

## Development Commands

### Android Development

```bash
# Run on connected device/emulator
flutter run

# Run on specific device
flutter run -d <device_id>

# Run with debug flag
flutter run --debug

# Run with profile flag
flutter run --profile

# Run with verbose logging
flutter run --verbose

# Hot reload (while app is running)
# Press 'r' in terminal

# Hot restart (while app is running)
# Press 'R' in terminal
```

### iOS Development (macOS)

```bash
# Run on connected device/simulator
flutter run

# Run on specific device
flutter run -d <device_id>

# Run on simulator
flutter run -d iphone

# Run on specific simulator
flutter run -d "iPhone 15 Pro"

# Open in Xcode
open ios/Runner.xcworkspace
```

### Web Development

```bash
# Run on Chrome
flutter run -d chrome

# Run on Edge
flutter run -d edge

# Run on Safari (macOS)
flutter run -d safari

# Run on web server
flutter run -d web-server --web-port 8080

# Run with release mode
flutter run -d chrome --release
```

## Flavor-Based Commands

### Development Flavor

```bash
# Android
flutter run --flavor dev --dart-define=ENVIRONMENT=development

# iOS (macOS)
flutter run --flavor dev --dart-define=ENVIRONMENT=development

# Build APK (dev)
flutter build apk --flavor dev --dart-define=ENVIRONMENT=development
```

### Staging Flavor

```bash
# Android
flutter run --flavor staging --dart-define=ENVIRONMENT=staging

# iOS (macOS)
flutter run --flavor staging --dart-define=ENVIRONMENT=staging

# Build APK (staging)
flutter build apk --flavor staging --dart-define=ENVIRONMENT=staging
```

### Production Flavor

```bash
# Android
flutter run --flavor prod --dart-define=ENVIRONMENT=production

# iOS (macOS)
flutter run --flavor prod --dart-define=ENVIRONMENT=production

# Build APK (prod)
flutter build apk --flavor prod --dart-define=ENVIRONMENT=production
```

## Build Commands

### Android Builds

#### Debug APK
```bash
# Build debug APK
flutter build apk --debug

# Output: build/app/outputs/flutter-apk/app-debug.apk
```

#### Profile APK
```bash
# Build profile APK
flutter build apk --profile

# Output: build/app/outputs/flutter-apk/app-profile.apk
```

#### Release APK
```bash
# Build release APK
flutter build apk --release

# Output: build/app/outputs/flutter-apk/app-release.apk
```

#### App Bundle (AAB) - Recommended for Play Store
```bash
# Build release App Bundle
flutter build appbundle --release

# Output: build/app/outputs/bundle/release/app-release.aab
```

#### Split APKs (Per ABI)
```bash
# Build split APKs
flutter build apk --release --split-per-abi

# Output: build/app/outputs/flutter-apk/
# - app-armeabi-v7a-release.apk
# - app-arm64-v8a-release.apk
# - app-x86_64-release.apk
```

#### Build with Specific Flavor
```bash
# Dev APK
flutter build apk --flavor dev --dart-define=ENVIRONMENT=development

# Staging APK
flutter build apk --flavor staging --dart-define=ENVIRONMENT=staging

# Production APK
flutter build apk --flavor prod --dart-define=ENVIRONMENT=production
```

### iOS Builds (macOS)

#### Debug Build
```bash
# Build debug
flutter build ios --debug

# Run on simulator
flutter run --debug
```

#### Profile Build
```bash
# Build profile
flutter build ios --profile
```

#### Release Build
```bash
# Build release
flutter build ios --release

# Archive (via Xcode)
open ios/Runner.xcworkspace
# Product > Archive
```

#### Build with Specific Flavor
```bash
# Dev build
flutter build ios --flavor dev --dart-define=ENVIRONMENT=development

# Staging build
flutter build ios --flavor staging --dart-define=ENVIRONMENT=staging

# Production build
flutter build ios --flavor prod --dart-define=ENVIRONMENT=production
```

### Web Builds

```bash
# Build web
flutter build web

# Build with renderer
flutter build web --web-renderer canvaskit

# Build with PWA support
flutter build web --pwa-strategy offline-first
```

## Gradle Commands (Android)

```bash
# Clean Gradle cache
cd android
./gradlew clean

# Build debug APK
./gradlew assembleDebug

# Build release APK
./gradlew assembleRelease

# Build release App Bundle
./gradlew bundleRelease

# Run tests
./gradlew test

# Check dependencies
./gradlew dependencies

# Return to project root
cd ..
```

## CocoaPods Commands (iOS - macOS)

```bash
# Install pods
cd ios
pod install

# Update pods
pod update

# Clean pods
rm -rf Pods
rm Podfile.lock
pod install

# Check pod versions
pod outdated

# Return to project root
cd ..
```

## Firebase Commands

```bash
# Login to Firebase
firebase login

# Initialize Firebase project
firebase init

# Deploy to Firebase Hosting
firebase deploy

# Deploy functions
firebase deploy --only functions

# Deploy firestore rules
firebase deploy --only firestore:rules

# Deploy storage rules
firebase deploy --only storage:rules

# View logs
firebase functions:log
```

## Supabase Commands

```bash
# Login to Supabase
supabase login

# Link project
supabase link --project-ref your-project-ref

# Start local Supabase
supabase start

# Stop local Supabase
supabase stop

# Reset local database
supabase db reset

# Push migrations
supabase db push

# Generate types
supabase gen types typescript

# View logs
supabase logs
```

## Device Management

```bash
# List connected devices
flutter devices

# List emulators
flutter emulators

# Create emulator
flutter emulators --create

# Launch emulator
flutter emulators --launch <emulator_id>

# Install APK on device
flutter install

# Uninstall app from device
flutter uninstall
```

## Performance Profiling

```bash
# Run with profiling
flutter run --profile

# Generate performance snapshot
flutter run --profile --trace-startup

# Memory profiling
flutter run --profile --dart-define=FLUTTER_WEB_AUTO_DETECT=false

# CPU profiling
flutter run --profile --profile-memory
```

## Cleanup Commands

```bash
# Clean Flutter build cache
flutter clean

# Clean Gradle cache (Android)
cd android
./gradlew clean
cd ..

# Clean CocoaPods (iOS - macOS)
cd ios
rm -rf Pods
rm Podfile.lock
pod install
cd ..

# Clean pub cache
flutter pub cache repair
```

## Environment-Specific Run Commands

### Development Environment

```bash
# Set environment variables
export ENVIRONMENT=development
export FLAVOR=dev

# Run with environment
flutter run --dart-define=ENVIRONMENT=development --dart-define=FLAVOR=dev
```

### Staging Environment

```bash
# Set environment variables
export ENVIRONMENT=staging
export FLAVOR=staging

# Run with environment
flutter run --dart-define=ENVIRONMENT=staging --dart-define=FLAVOR=staging
```

### Production Environment

```bash
# Set environment variables
export ENVIRONMENT=production
export FLAVOR=prod

# Run with environment
flutter run --dart-define=ENVIRONMENT=production --dart-define=FLAVOR=prod
```

## CI/CD Commands

### Pre-Build Checks

```bash
# Verify Flutter version
flutter --version

# Get dependencies
flutter pub get

# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# Analyze code
flutter analyze

# Run tests
flutter test

# Run integration tests
flutter test integration_test/
```

### Build Pipeline

```bash
# Clean
flutter clean

# Get dependencies
flutter pub get

# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# Build release APK
flutter build apk --release

# Build release App Bundle
flutter build appbundle --release
```

## Troubleshooting Commands

### Dependency Issues

```bash
# Clear pub cache
flutter pub cache repair

# Remove pubspec.lock
rm pubspec.lock

# Reinstall dependencies
flutter pub get
```

### Build Issues

```bash
# Clean everything
flutter clean
cd android && ./gradlew clean && cd ..
cd ios && rm -rf Pods Podfile.lock && pod install && cd ..

# Rebuild
flutter pub get
flutter run
```

### Emulator Issues

```bash
# Kill emulator
adb emu kill

# Cold boot emulator
flutter emulators --launch <emulator_id> --cold-boot

# Wipe emulator data
flutter emulators --launch <emulator_id> --wipe-data
```

## Quick Reference

### Common Development Workflow

```bash
# 1. Pull latest changes
git pull origin main

# 2. Clean and get dependencies
flutter clean
flutter pub get

# 3. Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Analyze code
flutter analyze

# 5. Run tests
flutter test

# 6. Run app
flutter run
```

### Common Production Build Workflow

```bash
# 1. Clean
flutter clean

# 2. Get dependencies
flutter pub get

# 3. Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Run tests
flutter test

# 5. Build release
flutter build appbundle --release

# 6. Output: build/app/outputs/bundle/release/app-release.aab
```

## Next Steps

After reviewing run commands:

1. Set up [End-to-End Testing](./05_E2E_TESTING.md)
2. Configure [Monitoring & Observability](./06_MONITORING_SETUP.md)
3. Review [Deployment Pipeline](./07_DEPLOYMENT_PIPELINE.md)
4. Perform [Security Validation](./08_SECURITY_VALIDATION.md)
