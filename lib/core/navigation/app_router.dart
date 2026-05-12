import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medipulse_ai/features/auth/presentation/pages/splash_page.dart';
import 'package:medipulse_ai/features/auth/presentation/pages/onboarding_page.dart';
import 'package:medipulse_ai/features/auth/presentation/pages/login_page.dart';
import 'package:medipulse_ai/features/auth/presentation/pages/signup_page.dart';
import 'package:medipulse_ai/features/auth/presentation/pages/role_selection_page.dart';
import 'package:medipulse_ai/features/auth/presentation/pages/profile_setup_page.dart';
import 'package:medipulse_ai/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:medipulse_ai/features/medicine/presentation/pages/medicine_list_page.dart';
import 'package:medipulse_ai/features/medicine/presentation/pages/medicine_detail_page.dart';
import 'package:medipulse_ai/features/chatbot/presentation/pages/chatbot_page.dart';
import 'package:medipulse_ai/features/exercise/presentation/pages/exercise_page.dart';
import 'package:medipulse_ai/features/diet/presentation/pages/diet_page.dart';
import 'package:medipulse_ai/features/caregiver/presentation/pages/caregiver_dashboard_page.dart';
import 'package:medipulse_ai/features/organization/presentation/pages/organization_dashboard_page.dart';
import 'package:medipulse_ai/features/analytics/presentation/pages/analytics_page.dart';
import 'package:medipulse_ai/features/emergency/presentation/pages/emergency_page.dart';
import 'package:medipulse_ai/features/voice/presentation/pages/voice_page.dart';

class AppRouter {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String roleSelection = '/role-selection';
  static const String profileSetup = '/profile-setup';
  static const String dashboard = '/dashboard';
  static const String medicines = '/medicines';
  static const String medicineDetail = '/medicines/:id';
  static const String chatbot = '/chatbot';
  static const String exercise = '/exercise';
  static const String diet = '/diet';
  static const String caregiver = '/caregiver';
  static const String organization = '/organization';
  static const String analytics = '/analytics';
  static const String emergency = '/emergency';
  static const String voice = '/voice';

  static GoRouter router = GoRouter(
    initialLocation: splash,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: signup,
        name: 'signup',
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: roleSelection,
        name: 'roleSelection',
        builder: (context, state) => const RoleSelectionPage(),
      ),
      GoRoute(
        path: profileSetup,
        name: 'profileSetup',
        builder: (context, state) => const ProfileSetupPage(),
      ),
      GoRoute(
        path: dashboard,
        name: 'dashboard',
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: medicines,
        name: 'medicines',
        builder: (context, state) => const MedicineListPage(),
        routes: [
          GoRoute(
            path: ':id',
            name: 'medicineDetail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return MedicineDetailPage(medicineId: id);
            },
          ),
        ],
      ),
      GoRoute(
        path: chatbot,
        name: 'chatbot',
        builder: (context, state) => const ChatbotPage(),
      ),
      GoRoute(
        path: exercise,
        name: 'exercise',
        builder: (context, state) => const ExercisePage(),
      ),
      GoRoute(
        path: diet,
        name: 'diet',
        builder: (context, state) => const DietPage(),
      ),
      GoRoute(
        path: caregiver,
        name: 'caregiver',
        builder: (context, state) => const CaregiverDashboardPage(),
      ),
      GoRoute(
        path: organization,
        name: 'organization',
        builder: (context, state) => const OrganizationDashboardPage(),
      ),
      GoRoute(
        path: analytics,
        name: 'analytics',
        builder: (context, state) => const AnalyticsPage(),
      ),
      GoRoute(
        path: emergency,
        name: 'emergency',
        builder: (context, state) => const EmergencyPage(),
      ),
      GoRoute(
        path: voice,
        name: 'voice',
        builder: (context, state) => const VoicePage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text('The requested page could not be found.'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(dashboard),
              child: const Text('Go to Dashboard'),
            ),
          ],
        ),
      ),
    ),
  );
}
