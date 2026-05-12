import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medipulse_ai/core/constants/string_constants.dart';
import 'package:medipulse_ai/core/theme/app_colors.dart';
import 'package:medipulse_ai/core/theme/app_decorations.dart';
import 'package:medipulse_ai/core/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/utils/validators.dart';
import 'package:medipulse_ai/features/auth/presentation/providers/auth_provider.dart';
import 'package:medipulse_ai/features/auth/presentation/widgets/auth_form.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      await ref.read(authProvider.notifier).loginWithEmail(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    // Show error snackbar
    if (authState.hasError) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authState.errorMessage ?? StringConstants.somethingWentWrong),
            backgroundColor: AppColors.error,
          ),
        );
        ref.read(authProvider.notifier).clearError();
      });
    }

    // Navigate on successful login
    if (authState.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushReplacementNamed('/home');
      });
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo and Title
                Column(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: AppColors.primaryGradient,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.medical_services,
                        size: 60,
                        color: AppColors.textPrimary,
                      ),
                    ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                    const SizedBox(height: 24),
                    Text(
                      StringConstants.appName,
                      style: AppTextStyles.h2,
                    ).animate().fadeIn(delay: 200.ms),
                    const SizedBox(height: 8),
                    Text(
                      StringConstants.appTagline,
                      style: AppTextStyles.textMedium,
                      textAlign: TextAlign.center,
                    ).animate().fadeIn(delay: 300.ms),
                  ],
                ),
                const SizedBox(height: 48),

                // Login Form
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: AppDecorations.glassCard,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          StringConstants.welcomeBack,
                          style: AppTextStyles.h4,
                        ).animate().fadeIn(delay: 400.ms),
                        const SizedBox(height: 24),

                        // Email Field
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: AppDecorations.inputDecoration(
                            hintText: StringConstants.email,
                            prefixIcon: const Icon(Icons.email_outlined),
                          ),
                          style: AppTextStyles.bodyMedium,
                          validator: Validators.validateEmail,
                        ).animate().fadeIn(delay: 450.ms),
                        const SizedBox(height: 16),

                        // Password Field
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          decoration: AppDecorations.inputDecoration(
                            hintText: StringConstants.password,
                            prefixIcon: const Icon(Icons.lock_outlined),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                          ),
                          style: AppTextStyles.bodyMedium,
                          validator: Validators.validatePassword,
                        ).animate().fadeIn(delay: 500.ms),
                        const SizedBox(height: 8),

                        // Forgot Password
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              // TODO: Navigate to forgot password
                            },
                            child: Text(
                              StringConstants.forgotPassword,
                              style: AppTextStyles.link,
                            ),
                          ),
                        ).animate().fadeIn(delay: 550.ms),
                        const SizedBox(height: 24),

                        // Login Button
                        ElevatedButton(
                          onPressed: authState.isLoading ? null : _handleLogin,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: authState.isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.textPrimary,
                                    ),
                                  ),
                                )
                              : Text(
                                  StringConstants.login,
                                  style: AppTextStyles.buttonLarge,
                                ),
                        ).animate().fadeIn(delay: 600.ms),
                        const SizedBox(height: 16),

                        // Divider
                        Row(
                          children: [
                            const Expanded(child: Divider()),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                StringConstants.orContinueWith,
                                style: AppTextStyles.textSmall,
                              ),
                            ),
                            const Expanded(child: Divider()),
                          ],
                        ).animate().fadeIn(delay: 650.ms),
                        const SizedBox(height: 16),

                        // Phone Login Button
                        OutlinedButton.icon(
                          onPressed: () {
                            Navigator.of(context).pushNamed('/phone-login');
                          },
                          icon: const Icon(Icons.phone_outlined),
                          label: Text(
                            'Continue with Phone',
                            style: AppTextStyles.buttonMedium,
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ).animate().fadeIn(delay: 700.ms),
                        const SizedBox(height: 24),

                        // Register Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              StringConstants.noAccount,
                              style: AppTextStyles.textMedium,
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pushNamed('/register');
                              },
                              child: Text(
                                StringConstants.signUp,
                                style: AppTextStyles.link,
                              ),
                            ),
                          ],
                        ).animate().fadeIn(delay: 750.ms),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
