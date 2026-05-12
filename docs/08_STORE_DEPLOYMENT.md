# MediPulse AI - Play Store & App Store Launch Validation

## Overview

This document provides a comprehensive checklist for deploying MediPulse AI to Google Play Store and Apple App Store, including app signing, store assets, compliance requirements, and submission guidelines.

## App Signing Validation

### Android Signing

#### Generate Release Keystore

```bash
# Generate keystore
keytool -genkey -v -keystore medipulse-release.keystore \
  -alias medipulse-key \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000

# Store keystore securely (NEVER commit to git)
# Use: Android Studio > Build > Generate Signed Bundle/APK
```

#### Configure Signing in Gradle

Update `android/key.properties` (not in git):

```properties
STORE_PASSWORD=your_store_password
KEY_PASSWORD=your_key_password
KEY_ALIAS=medipulse-key
STORE_FILE=medipulse-release.keystore
```

Update `android/app/build.gradle`:

```gradle
android {
    signingConfigs {
        release {
            keyAlias keystoreProperties['KEY_ALIAS']
            keyPassword keystoreProperties['KEY_PASSWORD']
            storeFile keystoreProperties['STORE_FILE'] ? file(keystoreProperties['STORE_FILE']) : null
            storePassword keystoreProperties['STORE_PASSWORD']
        }
    }
    
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
            proguardFiles getDefaultProguardFile('proguard-android.txt'), 'proguard-rules.pro'
        }
    }
}
```

#### Keystore Security Checklist

- ✅ Keystore stored in secure location
- ✅ Keystore password stored in secure vault (e.g., 1Password, LastPass)
- ✅ Keystore backed up in multiple secure locations
- ✅ Keystore not committed to git
- ✅ Keystore not shared via email/chat
- ✅ Keystore access limited to authorized personnel
- ❌ Keystore not in project directory

### iOS Signing (macOS)

#### Provisioning Profiles

1. Create App ID in Apple Developer Portal
2. Create provisioning profile (Development/Distribution)
3. Download and install in Xcode

```bash
# Install provisioning profile
open ~/Library/MobileDevice/Provisioning\ Profiles/
```

#### Configure Signing in Xcode

1. Open `ios/Runner.xcworkspace`
2. Select Runner target
3. Go to Signing & Capabilities
4. Select team
5. Enable automatic signing (or manual with certificates)

#### Archive and Export

```bash
# Open in Xcode
open ios/Runner.xcworkspace

# Product > Archive
# Distribute App > App Store Connect
```

## App Bundle Validation

### Android App Bundle (AAB)

```bash
# Build release App Bundle
flutter build appbundle --release

# Verify output
ls -lh build/app/outputs/bundle/release/app-release.aab

# Test bundle (optional)
bundletool build-apks --bundle=build/app/outputs/bundle/release/app-release.aab --output=app.apks
bundletool install-apks --apks=app.apks
```

### AAB Checklist

- ✅ Bundle size < 150MB (Google Play limit)
- ✅ All required permissions declared
- ✅ Target SDK level 33 or higher
- ✅ Min SDK level 21 (Android 5.0)
- ✅ ProGuard/R8 enabled
- ✅ Resource shrinking enabled
- ✅ Code obfuscation enabled

### iOS Archive

```bash
# Build release archive
flutter build ios --release

# Or use Xcode
# Product > Archive
# Verify archive size < 4GB (App Store limit)
```

## ProGuard/R8 Validation

### Android ProGuard Rules

Create `android/app/proguard-rules.pro`:

```pro
# Flutter wrapper
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Supabase
-keep class com.supabase.** { *; }

# Firebase
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Hive
-keep class com.hivedatabase.** { *; }

# Gson
-keepattributes Signature
-keepattributes *Annotation*
-dontwarn sun.misc.**
-keep class * implements com.google.gson.TypeAdapter
-keep class * implements com.google.gson.TypeAdapterFactory
-keep class * implements com.google.gson.JsonSerializer
-keep class * implements com.google.gson.JsonDeserializer

# Remove logging
-assumenosideeffects class android.util.Log {
    public static boolean isLoggable(java.lang.String, int);
    public static int v(...);
    public static int d(...);
    public static int i(...);
}
```

### ProGuard Validation

```bash
# Build with ProGuard
flutter build appbundle --release --obfuscate --split-debug-info=./build/app/outputs/symbols

# Verify obfuscation
# Check mapping file: build/app/outputs/mapping/release/mapping.txt
```

## Store Asset Checklist

### Play Store Assets

#### Required Assets

| Asset | Size | Format | Location |
|-------|------|--------|----------|
| High-res icon | 512x512 | PNG | Play Console |
| Feature graphic | 1024x500 | PNG | Play Console |
| Screenshots | 1080x1920+ | PNG/JPG | Play Console |
| Promo video | 30s max | MP4 | Play Console (optional) |

#### Screenshots

Required screenshots (at least 2):
- Phone: 1080x1920, 1080x2220, 1080x2400
- Tablet: 1200x1600, 1200x1920, 1200x2000

Screenshot types:
- Dashboard view
- Medicine management
- Reminder interface
- AI chatbot
- Emergency system
- Analytics

#### Feature Graphic

- Size: 1024x500 pixels
- Format: PNG or JPG
- Content: App branding, key features

### App Store Assets

#### Required Assets

| Asset | Size | Format | Location |
|-------|------|--------|----------|
| App icon | 1024x1024 | PNG | App Store Connect |
| Screenshots | 6.5" & 5.5" | PNG | App Store Connect |
- 6.7" display: 1290x2796
- 6.5" display: 1242x2688
- 5.5" display: 1242x2208

#### Screenshots

Required screenshots (at least 3 per device):
- iPhone 6.7" display
- iPhone 6.5" display
- iPhone 5.5" display
- iPad Pro (12.9-inch)

## Privacy Policy

### Privacy Policy Requirements

Must include:
- ✅ Data collection practices
- ✅ Data usage
- ✅ Data storage location
- ✅ Data retention policy
- ✅ Third-party services (Firebase, Supabase)
- ✅ User rights (access, delete, export)
- ✅ Contact information
- ✅ Healthcare data handling
- ✅ Cookie policy (if web version)

### Privacy Policy Template

```markdown
# MediPulse AI Privacy Policy

## Data Collection
We collect:
- Personal information (name, email)
- Health information (medications, reminders)
- Device information
- Usage analytics

## Data Usage
We use your data to:
- Provide healthcare management services
- Send medication reminders
- Generate health insights
- Improve our services

## Data Storage
- Stored securely on Supabase (HIPAA compliant)
- Encrypted at rest and in transit
- Local data encrypted on device

## Data Retention
- User data retained until account deletion
- Analytics data retained for 26 months

## Third-Party Services
- Firebase (authentication, analytics)
- Supabase (database, storage)

## Your Rights
- Access your data
- Delete your data
- Export your data
- Opt out of analytics

## Contact
Email: privacy@medipulse.ai
Address: [Your Address]
```

## Healthcare Disclaimer

### In-App Disclaimer

Required for healthcare apps:

```dart
const String healthcareDisclaimer = '''
MediPulse AI is a health management tool and is not intended to replace 
professional medical advice, diagnosis, or treatment. Always seek the 
advice of your physician or other qualified health provider with any 
questions you may have regarding a medical condition.

In case of a medical emergency, do not rely on this app. Call emergency 
services immediately (911 in the US, 112 in EU, 999 in UK).

This app uses AI for informational purposes only. AI responses should not 
be considered medical advice.
''';
```

### Store Listing Disclaimer

Include in app description:
- "Not a substitute for professional medical advice"
- "For informational purposes only"
- "Consult healthcare provider for medical decisions"

## Permission Declarations

### Android Permissions

Update `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED" />
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM" />
<uses-permission android:name="android.permission.USE_EXACT_ALARM" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### Permission Justification

| Permission | Purpose | Justification |
|------------|---------|---------------|
| INTERNET | Sync with backend | Required for cloud sync |
| SCHEDULE_EXACT_ALARM | Medicine reminders | Critical for healthcare reminders |
| POST_NOTIFICATIONS | Reminder notifications | Required for reminder delivery |
| CAMERA | OCR prescription scanning | Required for prescription scanning |
| RECORD_AUDIO | Voice AI | Required for voice commands |
| ACCESS_FINE_LOCATION | Emergency location sharing | Required for emergency features |

### iOS Permissions

Update `ios/Runner/Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>Camera access is required to scan prescriptions</string>
<key>NSMicrophoneUsageDescription</key>
<string>Microphone access is required for voice commands</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Location access is required for emergency location sharing</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>Location access is required for emergency alerts</string>
<key>NSNotificationsUsageDescription</key>
<string>Notifications are required for medication reminders</string>
```

## Play Store Submission Checklist

### Pre-Submission

- ✅ App bundle built (AAB)
- ✅ App signed with release keystore
- ✅ ProGuard/R8 enabled
- ✅ Target SDK 33+
- ✅ Min SDK 21+
- ✅ All permissions declared
- ✅ Privacy policy URL
- ✅ Content rating questionnaire completed
- ✅ Target audience selected
- ✅ Store listing complete
- ✅ Screenshots uploaded
- ✅ Feature graphic uploaded
- ✅ High-res icon uploaded
- ✅ Promo video (optional)

### Store Listing

- ✅ App name: "MediPulse AI"
- ✅ Short description (80 chars)
- ✅ Full description (4000 chars)
- ✅ Healthcare disclaimer included
- ✅ Keywords (relevant to healthcare)
- ✅ Category: Health & Fitness / Medical
- ✅ Contact email
- ✅ Privacy policy URL
- ✅ Website URL

### Content Rating

Complete content rating questionnaire:
- ✅ Medical information
- ✅ No violence
- ✅ No sexual content
- ✅ No strong language
- ✅ No gambling

### Pricing & Distribution

- ✅ Free or paid pricing
- ✅ Countries/regions to distribute
- ✅ Content guidelines compliance
- ✅ Export compliance

### Review Process

- Review time: 1-7 days
- Rejection reasons:
  - Policy violations
  - Missing permissions
  - Inadequate description
  - Missing disclaimer
  - Content rating issues

## App Store Submission Checklist

### Pre-Submission

- ✅ Archive built
- ✅ App signed with distribution certificate
- ✅ Provisioning profile valid
- ✅ Target iOS 13+
- ✅ All permissions declared in Info.plist
- ✅ Privacy policy URL
- ✅ App privacy details completed
- ✅ Age rating completed
- ✅ Store listing complete
- ✅ Screenshots uploaded
- ✅ App icon uploaded

### Store Listing

- ✅ App name: "MediPulse AI"
- ✅ Subtitle (30 chars)
- ✅ Description (4000 chars)
- ✅ Healthcare disclaimer included
- ✅ Keywords (100 chars)
- ✅ Category: Medical
- ✅ Support URL
- ✅ Marketing URL
- ✅ Privacy policy URL

### App Privacy Details

Complete App Privacy details in App Store Connect:
- ✅ Data collection (types, purposes)
- ✅ Data usage
- ✅ Data sharing
- ✅ Third-party SDKs (Firebase, Supabase)
- ✅ Data security practices

### Age Rating

Complete age rating questionnaire:
- ✅ Medical/health information
- ✅ No violence
- ✅ No sexual content
- ✅ No strong language
- ✅ No gambling

### Review Process

- Review time: 1-3 days (may be longer)
- Rejection reasons:
  - Guideline violations
  - Missing permissions
  - Inadequate description
  - Missing disclaimer
  - Privacy policy issues
  - App metadata issues

## Healthcare App Compliance

### FDA (US)

If app provides medical diagnosis or treatment:
- ✅ FDA 510(k) clearance may be required
- ✅ Class I device registration
- ✅ Quality system regulations

Current status: **Not a medical device** (informational only)

### HIPAA (US)

- ✅ BAA with Supabase
- ✅ BAA with Firebase (if using HIPAA-compliant Firebase)
- ✅ Data encryption at rest and in transit
- ✅ Access controls
- ✅ Audit logging

### GDPR (EU)

- ✅ Privacy policy compliant
- ✅ Data subject rights implemented
- ✅ Data processing agreement
- ✅ Data protection officer (if required)

### MDR (EU)

If app is a medical device:
- ✅ CE marking may be required
- ✅ Technical documentation
- ✅ Clinical evaluation

Current status: **Not a medical device** (informational only)

## Post-Launch Checklist

### Monitoring

- ✅ Crashlytics configured
- ✅ Analytics configured
- ✅ Performance monitoring
- ✅ User feedback collection
- ✅ Rating tracking

### Updates

- ✅ Version numbering strategy
- ✅ Release notes prepared
- ✅ Beta testing program
- ✅ Staged rollout
- ✅ Rollback plan

### Support

- ✅ Support email configured
- ✅ Help documentation
- ✅ FAQ section
- ✅ Contact form
- ✅ Social media presence

## Common Rejection Reasons

### Play Store

1. **Missing Permissions**
   - Fix: Declare all permissions in manifest
   - Justify each permission

2. **Inadequate Description**
   - Fix: Provide detailed description
   - Include healthcare disclaimer

3. **Missing Privacy Policy**
   - Fix: Host privacy policy
   - Add URL to store listing

4. **Content Rating Issues**
   - Fix: Complete questionnaire accurately
   - Review content guidelines

### App Store

1. **Guideline 2.1 - Performance**
   - Fix: Ensure app works smoothly
   - Test on all supported devices

2. **Guideline 5.1.1 - Data Collection**
   - Fix: Complete App Privacy details
   - Ensure transparency

3. **Missing Permissions**
   - Fix: Add to Info.plist
   - Provide usage descriptions

4. **Metadata Issues**
   - Fix: Ensure all metadata complete
   - Verify screenshots match description

## Next Steps

After completing store deployment validation:

1. Validate [Background Execution](./10_BACKGROUND_EXECUTION.md)
2. Generate [Failure Recovery Strategy](./11_FAILURE_RECOVERY.md)
3. Create [Production Readiness Scorecard](./12_SCORECARD.md)
