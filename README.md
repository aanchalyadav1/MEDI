# MediPulse AI

An offline-first, AI-enabled, collaborative healthcare and medication adherence platform for patients, elderly users, caregivers, families, hospitals, NGOs, orphanages, and old age homes.

## Features

### Core Features
- **Multi-role Authentication**: Patient, Caregiver, Family Member, Doctor, Nurse, Organization Admin
- **Profile Management**: Multiple patient profiles with medical history, allergies, emergency contacts
- **Medicine Management**: Add/edit medicines, dosage tracking, refill management
- **Smart Reminders**: Escalation system with notifications, alarms, voice reminders
- **Voice AI**: Speech-to-text medicine logging (Hindi + English)
- **AI Health Companion**: Wellness chatbot for medication guidance
- **Exercise Recommendations**: Safe, rule-based exercise suggestions
- **Diet Recommendations**: Food restrictions, meal guidance, hydration reminders
- **Gamification**: Streaks, XP points, badges, behavioral personas
- **Family & Caregiver Ecosystem**: Permission-based access, multi-profile management
- **Organization Dashboard**: For hospitals, NGOs, orphanages, old age homes
- **OCR Prescription Scanner**: Upload and extract medicine information
- **Emergency System**: SOS button, emergency contacts, location sharing
- **Offline-First**: Core functionality works without internet
- **Accessibility**: Elderly-friendly UI, large buttons, voice-first interaction
- **Analytics**: Adherence charts, medication analytics, risk indicators

## Tech Stack

- **Frontend**: Flutter 3.x
- **Backend**: Supabase (PostgreSQL, Auth, Storage, Realtime)
- **Notifications**: Firebase Cloud Messaging
- **Offline Storage**: Hive + SQLite
- **OCR**: Google ML Kit
- **Voice**: Speech-to-Text + Text-to-Speech
- **State Management**: Riverpod
- **Architecture**: Clean Architecture

## Getting Started

### Prerequisites
- Flutter SDK 3.0+
- Dart 3.0+
- Supabase account
- Firebase account

### Installation

1. Clone the repository
```bash
git clone https://github.com/yourusername/medipulse-ai.git
cd medipulse-ai
```

2. Install dependencies
```bash
flutter pub get
```

3. Set up Supabase
- Follow the setup guide in `docs/supabase_setup.md`
- Copy your Supabase URL and anon key
- Update `lib/core/constants/api_constants.dart`

4. Set up Firebase
- Follow the Firebase setup guide in `docs/supabase_setup.md`
- Add `google-services.json` to `android/app/`
- Add `GoogleService-Info.plist` to `ios/Runner/`

5. Run the app
```bash
flutter run
```

## Project Structure

```
lib/
├── core/              # Core utilities, constants, services
├── features/          # Feature modules (auth, medicine, reminder, etc.)
└── shared/            # Shared routes and providers
```

See `FOLDER_STRUCTURE.md` for detailed structure.

## Architecture

MediPulse AI follows Clean Architecture principles:

- **Presentation Layer**: Screens, Widgets, ViewModels
- **Domain Layer**: Use Cases, Entities, Repository Interfaces
- **Data Layer**: Repository Implementations, Data Sources, DTOs

See `ARCHITECTURE.md` for details.

## Database

The database schema is defined in `docs/database_schema.md`. It includes 32 tables covering all features with proper RLS policies.

## Development

### Code Generation
```bash
# Run code generation for freezed, json_serializable, etc.
flutter pub run build_runner build --delete-conflicting-outputs
```

### Testing
```bash
# Run unit tests
flutter test

# Run integration tests
flutter test integration_test/
```

### Build for Production

#### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

#### iOS
```bash
flutter build ios --release
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License.

## Support

For support, email support@medipulse.ai or open an issue on GitHub.

## Acknowledgments

- Supabase for the excellent backend-as-a-service
- Flutter team for the amazing UI framework
- Firebase for push notifications
- Google ML Kit for OCR capabilities
