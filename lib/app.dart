import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medipulse_ai/core/theme/app_theme.dart';
import 'package:medipulse_ai/features/auth/presentation/providers/auth_provider.dart';
import 'package:medipulse_ai/features/auth/presentation/screens/login_screen.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return MaterialApp(
      title: 'MediPulse AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: authState.isAuthenticated
          ? const Scaffold(
              body: Center(
                child: Text('Home Screen - Coming Soon'),
              ),
            )
          : const LoginScreen(),
    );
  }
}
