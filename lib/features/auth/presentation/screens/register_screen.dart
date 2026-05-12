import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medipulse_ai/core/constants/app_constants.dart';
import 'package:medipulse_ai/core/constants/string_constants.dart';
import 'package:medipulse_ai/core/theme/app_colors.dart';
import 'package:medipulse_ai/core/theme/app_decorations.dart';
import 'package:medipulse_ai/core/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/utils/validators.dart';
import 'package:medipulse_ai/features/auth/presentation/providers/auth_provider.dart';
import 'package:medipulse_ai/features/auth/presentation/widgets/role_card.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _fullNameController = TextEditingController();
  String _selectedRole = UserRole.patient;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _fullNameController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      await ref.read(authProvider.notifier).registerWithEmail(
            email: _emailController.text.trim(),
            password: _passwordController.text,
            fullName: _fullNameController.text.trim(),
            role: _selectedRole,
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

    // Navigate on successful registration
    if (authState.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushReplacementNamed('/role-selection');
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
                      width: 100,
                      height: 100,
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
                        size: 50,
                        color: AppColors.textPrimary,
                      ),
                    ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                    const SizedBox(height: 24),
                    Text(
                      StringConstants.createAccount,
                      style: AppTextStyles.h3,
                    ).animate().fadeIn(delay: 200.ms),
                  ],
                ),
                const SizedBox(height: 32),

                // Register Form
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: AppDecorations.glassCard,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Full Name Field
                        TextFormField(
                          controller: _fullNameController,
                          keyboardType: TextInputType.name,
                          decoration: AppDecorations.inputDecoration(
                            hintText: StringConstants.fullName,
                            prefixIcon: const Icon(Icons.person_outlined),
                          ),
                          style: AppTextStyles.bodyMedium,
                          validator: (value) => Validators.validateName(value),
                        ).animate().fadeIn(delay: 300.ms),
                        const SizedBox(height: 16),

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
                        ).animate().fadeIn(delay: 350.ms),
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
                        ).animate().fadeIn(delay: 400.ms),
                        const SizedBox(height: 16),

                        // Confirm Password Field
                        TextFormField(
                          controller: _confirmPasswordController,
                          obscureText: _obscureConfirmPassword,
                          decoration: AppDecorations.inputDecoration(
                            hintText: StringConstants.confirmPassword,
                            prefixIcon: const Icon(Icons.lock_outlined),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureConfirmPassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureConfirmPassword = !_obscureConfirmPassword;
                                });
                              },
                            ),
                          ),
                          style: AppTextStyles.bodyMedium,
                          validator: (value) => Validators.validateConfirmPassword(
                                value,
                                _passwordController.text,
                              ),
                        ).animate().fadeIn(delay: 450.ms),
                        const SizedBox(height: 24),

                        // Role Selection
                        Text(
                          StringConstants.selectYourRole,
                          style: AppTextStyles.labelLarge,
                        ).animate().fadeIn(delay: 500.ms),
                        const SizedBox(height: 12),

                        // Role Cards Grid
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 1.2,
                          children: [
                            RoleCard(
                              role: UserRole.patient,
                              title: StringConstants.patient,
                              icon: Icons.person,
                              isSelected: _selectedRole == UserRole.patient,
                              onTap: () {
                                setState(() {
                                  _selectedRole = UserRole.patient;
                                });
                              },
                            ),
                            RoleCard(
                              role: UserRole.caregiver,
                              title: StringConstants.caregiver,
                              icon: Icons.health_and_safety,
                              isSelected: _selectedRole == UserRole.caregiver,
                              onTap: () {
                                setState(() {
                                  _selectedRole = UserRole.caregiver;
                                });
                              },
                            ),
                            RoleCard(
                              role: UserRole.familyMember,
                              title: StringConstants.familyMember,
                              icon: Icons.family_restroom,
                              isSelected: _selectedRole == UserRole.familyMember,
                              onTap: () {
                                setState(() {
                                  _selectedRole = UserRole.familyMember;
                                });
                              },
                            ),
                            RoleCard(
                              role: UserRole.doctor,
                              title: StringConstants.doctor,
                              icon: Icons.local_hospital,
                              isSelected: _selectedRole == UserRole.doctor,
                              onTap: () {
                                setState(() {
                                  _selectedRole = UserRole.doctor;
                                });
                              },
                            ),
                            RoleCard(
                              role: UserRole.nurse,
                              title: StringConstants.nurse,
                              icon: Icons.medication,
                              isSelected: _selectedRole == UserRole.nurse,
                              onTap: () {
                                setState(() {
                                  _selectedRole = UserRole.nurse;
                                });
                              },
                            ),
                            RoleCard(
                              role: UserRole.organizationAdmin,
                              title: StringConstants.organizationAdmin,
                              icon: Icons.business,
                              isSelected: _selectedRole == UserRole.organizationAdmin,
                              onTap: () {
                                setState(() {
                                  _selectedRole = UserRole.organizationAdmin;
                                });
                              },
                            ),
                          ],
                        ).animate().fadeIn(delay: 550.ms),
                        const SizedBox(height: 24),

                        // Register Button
                        ElevatedButton(
                          onPressed: authState.isLoading ? null : _handleRegister,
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
                                  StringConstants.register,
                                  style: AppTextStyles.buttonLarge,
                                ),
                        ).animate().fadeIn(delay: 600.ms),
                        const SizedBox(height: 16),

                        // Login Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              StringConstants.haveAccount,
                              style: AppTextStyles.textMedium,
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text(
                                StringConstants.signIn,
                                style: AppTextStyles.link,
                              ),
                            ),
                          ],
                        ).animate().fadeIn(delay: 650.ms),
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
