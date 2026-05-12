# MediPulse AI - Complete Local Setup Guide

## Prerequisites

### System Requirements

#### Flutter SDK
- **Minimum Version**: Flutter 3.16.0 or higher
- **Dart Version**: Dart 3.2.0 or higher
- **Installation**: https://flutter.dev/docs/get-started/install

```bash
# Verify Flutter installation
flutter --version
flutter doctor -v
```

#### Android Development
- **Android Studio**: Hedgehog (2023.1.1) or higher
- **Java JDK**: JDK 17 (OpenJDK recommended)
- **Android SDK**: API Level 33 (Android 13) minimum
- **Gradle**: 8.0 or higher
- **Android Build Tools**: 33.0.0 or higher

```bash
# Verify Java installation
java -version

# Verify Android SDK
flutter doctor --android-licenses
```

#### iOS Development (macOS only)
- **Xcode**: 15.0 or higher
- **CocoaPods**: 1.12.0 or higher
- **macOS**: Ventura (13.0) or higher
- **Command Line Tools**: Xcode Command Line Tools

```bash
# Install CocoaPods
sudo gem install cocoapods

# Verify Xcode
xcode-select --install
xcodebuild -version
```

#### VS Code Setup (Optional)
- **VS Code**: Latest stable version
- **Flutter Extension**: v3.80.0 or higher
- **Dart Extension**: v3.80.0 or higher

```bash
# Install VS Code extensions
code --install-extension Dart-Code.flutter
code --install-extension Dart-Code.dart-code
```

### Additional Tools

#### Firebase CLI
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Verify installation
firebase --version
```

#### Supabase CLI
```bash
# Install Supabase CLI
npm install -g supabase

# Login to Supabase
supabase login

# Verify installation
supabase --version
```

## Project Setup

### Step 1: Clone Repository

```bash
# Clone the repository
git clone https://github.com/your-org/medipulse-ai.git
cd medipulse-ai
```

### Step 2: Install Dependencies

```bash
# Install Flutter dependencies
flutter pub get

# Verify no dependency issues
flutter pub deps
```

### Step 3: Environment Configuration

Create `.env` file in project root:

```env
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

# Environment
ENVIRONMENT=development

# API Endpoints
API_BASE_URL=https://api.medipulse.ai/dev
```

### Step 4: Firebase Configuration

#### Android Firebase Setup

1. Create Firebase project at https://console.firebase.google.com
2. Add Android app with package name: `com.medipulse.ai`
3. Download `google-services.json`
4. Place in: `android/app/google-services.json`

```bash
# Add Google Services plugin to android/app/build.gradle
apply plugin: 'com.google.gms.google-services'

# Add to android/build.gradle
classpath 'com.google.gms:google-services:4.3.15'
```

#### iOS Firebase Setup

1. Add iOS app in Firebase console
2. Download `GoogleService-Info.plist`
3. Place in: `ios/Runner/GoogleService-Info.plist`

```bash
# Add to ios/Runner/Info.plist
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

### Step 5: Supabase Configuration

1. Create Supabase project at https://supabase.com
2. Run database migrations
3. Configure Row Level Security (RLS) policies

```bash
# Link local project to Supabase
supabase link --project-ref your-project-ref

# Run migrations
supabase db push

# Start local Supabase (for development)
supabase start
```

### Step 6: Hive Initialization

Hive is automatically initialized on app startup. No manual setup required.

### Step 7: Build Runner (for code generation)

```bash
# Install build_runner
flutter pub add build_runner --dev

# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs
```

## Running the Application

### Android Emulator Setup

```bash
# List available emulators
flutter emulators

# Create new emulator (if needed)
flutter emulators --create

# Launch emulator
flutter emulators --launch <emulator_id>

# Run on emulator
flutter run
```

### Physical Android Device Setup

1. Enable Developer Options on device
2. Enable USB Debugging
3. Connect device via USB
4. Verify device connection:

```bash
flutter devices
flutter run
```

### iOS Simulator Setup (macOS)

```bash
# List available simulators
flutter devices

# Launch simulator
open -a Simulator

# Run on simulator
flutter run
```

### Physical iOS Device Setup (macOS)

1. Connect device via USB
2. Open Xcode
3. Go to: Window > Devices and Simulators
4. Select device and enable "Use for development"
5. Trust computer on device

```bash
flutter run
```

### Web Development (Optional)

```bash
# Run on Chrome
flutter run -d chrome

# Run on web server
flutter run -d web-server
```

## Verification Commands

```bash
# Verify Flutter environment
flutter doctor -v

# Check for dependency issues
flutter pub deps

# Analyze code for issues
flutter analyze

# Run tests
flutter test

# Check build configuration
flutter build --help

# Verify Android build
flutter build apk --debug

# Verify iOS build (macOS only)
flutter build ios --debug
```

## Troubleshooting

### Common Issues

#### Flutter Doctor Issues
```bash
# Accept Android licenses
flutter doctor --android-licenses

# Update Flutter
flutter upgrade

# Clean Flutter cache
flutter clean
flutter pub get
```

#### Android Build Issues
```bash
# Clean Gradle cache
cd android
./gradlew clean
cd ..

# Rebuild
flutter clean
flutter pub get
flutter run
```

#### iOS Build Issues (macOS)
```bash
# Clean iOS build
cd ios
rm -rf Pods
rm Podfile.lock
pod install
cd ..

# Clean Flutter cache
flutter clean
flutter pub get
flutter run
```

#### Dependency Conflicts
```bash
# Upgrade dependencies
flutter pub upgrade

# Resolve conflicts
flutter pub deps | grep conflict

# Clean and rebuild
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

## Development Workflow

### Recommended VS Code Extensions
- Flutter
- Dart
- Flutter Snippets
- Bracket Pair Colorizer
- Error Lens
- GitLens

### Git Workflow
```bash
# Create feature branch
git checkout -b feature/your-feature

# Make changes
git add .
git commit -m "feat: add your feature"

# Push and create PR
git push origin feature/your-feature
```

### Code Quality
```bash
# Format code
dart format .

# Analyze code
flutter analyze

# Fix linting issues
dart fix --apply

# Run tests
flutter test

# Run integration tests
flutter test integration_test/
```

## Next Steps

After completing local setup:

1. Review [Runtime Execution Checklist](./02_RUNTIME_VALIDATION.md)
2. Configure [Environment Bootstrapping](./03_ENVIRONMENT_BOOTSTRAP.md)
3. Review [Full Run Commands](./04_RUN_COMMANDS.md)
4. Set up [Monitoring & Observability](./05_MONITORING_SETUP.md)

## Support

For issues or questions:
- GitHub Issues: https://github.com/your-org/medipulse-ai/issues
- Documentation: https://docs.medipulse.ai
- Email: support@medipulse.ai
