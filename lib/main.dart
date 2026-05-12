import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/core/theme/app_theme.dart';
import 'package:medipulse_ai/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:medipulse_ai/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:medipulse_ai/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:medipulse_ai/features/auth/presentation/providers/auth_provider.dart';
import 'package:medipulse_ai/features/auth/presentation/screens/login_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  await Hive.openBox('user_cache');
  await Hive.openBox('profiles_cache');
  await Hive.openBox('medicines_cache');
  await Hive.openBox('intakes_cache');
  await Hive.openBox('reminders_cache');
  await Hive.openBox('adherence_cache');
  await Hive.openBox('sync_queue');
  await Hive.openBox('settings');
  await Hive.openBox('offline_queue');

  // Initialize Supabase
  await Supabase.initialize(
    url: 'https://YOUR_PROJECT_REF.supabase.co',
    anonKey: 'YOUR_ANON_KEY',
  );

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    const ProviderScope(
      child: MediPulseAI(),
    ),
  );
}

class MediPulseAI extends ConsumerWidget {
  const MediPulseAI({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Initialize dependencies
    final supabaseClient = Supabase.instance.client;
    final hive = Hive;

    // Override auth repository provider
    ref.overrideProvider(
      authRepositoryProvider,
      Provider<AuthRepositoryImpl>((ref) {
        return AuthRepositoryImpl(
          remoteDataSource: AuthRemoteDataSourceImpl(supabaseClient),
          localDataSource: AuthLocalDataSourceImpl(hive),
        );
      }),
    );

    final authState = ref.watch(authProvider);

    return MaterialApp(
      title: 'MediPulse AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: _getInitialRoute(authState),
    );
  }

  Widget _getInitialRoute(dynamic authState) {
    // For now, always show login screen
    // In production, check auth state and navigate accordingly
    return const LoginScreen();
  }
}
