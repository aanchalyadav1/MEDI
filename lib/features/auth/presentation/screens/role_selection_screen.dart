import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medipulse_ai/core/constants/app_constants.dart';
import 'package:medipulse_ai/core/constants/string_constants.dart';
import 'package:medipulse_ai/core/theme/app_colors.dart';
import 'package:medipulse_ai/core/theme/app_decorations.dart';
import 'package:medipulse_ai/core/theme/app_text_styles.dart';
import 'package:medipulse_ai/features/auth/presentation/providers/auth_provider.dart';
import 'package:medipulse_ai/features/auth/presentation/widgets/role_card.dart';

class RoleSelectionScreen extends ConsumerStatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  ConsumerState<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends ConsumerState<RoleSelectionScreen> {
  String? _selectedRole;

  void _handleRoleSelection(String role) {
    setState(() {
      _selectedRole = role;
    });

    // Navigate to appropriate screen based on role
    Future.delayed(const Duration(milliseconds: 300), () {
      Navigator.of(context).pushReplacementNamed('/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Welcome Message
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
                        Icons.person,
                        size: 50,
                        color: AppColors.textPrimary,
                      ),
                    ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                    const SizedBox(height: 24),
                    Text(
                      'Welcome, ${user?.fullName ?? 'User'}!',
                      style: AppTextStyles.h3,
                      textAlign: TextAlign.center,
                    ).animate().fadeIn(delay: 200.ms),
                    const SizedBox(height: 8),
                    Text(
                      StringConstants.roleDescription,
                      style: AppTextStyles.textMedium,
                      textAlign: TextAlign.center,
                    ).animate().fadeIn(delay: 300.ms),
                  ],
                ),
                const SizedBox(height: 48),

                // Role Selection
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: AppDecorations.glassCard,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        StringConstants.selectYourRole,
                        style: AppTextStyles.h5,
                      ).animate().fadeIn(delay: 400.ms),
                      const SizedBox(height: 24),

                      // Role Cards
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1.1,
                        children: [
                          RoleCard(
                            role: UserRole.patient,
                            title: StringConstants.patient,
                            icon: Icons.person,
                            isSelected: _selectedRole == UserRole.patient,
                            onTap: () => _handleRoleSelection(UserRole.patient),
                          ),
                          RoleCard(
                            role: UserRole.caregiver,
                            title: StringConstants.caregiver,
                            icon: Icons.health_and_safety,
                            isSelected: _selectedRole == UserRole.caregiver,
                            onTap: () => _handleRoleSelection(UserRole.caregiver),
                          ),
                          RoleCard(
                            role: UserRole.familyMember,
                            title: StringConstants.familyMember,
                            icon: Icons.family_restroom,
                            isSelected: _selectedRole == UserRole.familyMember,
                            onTap: () => _handleRoleSelection(UserRole.familyMember),
                          ),
                          RoleCard(
                            role: UserRole.doctor,
                            title: StringConstants.doctor,
                            icon: Icons.local_hospital,
                            isSelected: _selectedRole == UserRole.doctor,
                            onTap: () => _handleRoleSelection(UserRole.doctor),
                          ),
                          RoleCard(
                            role: UserRole.nurse,
                            title: StringConstants.nurse,
                            icon: Icons.medication,
                            isSelected: _selectedRole == UserRole.nurse,
                            onTap: () => _handleRoleSelection(UserRole.nurse),
                          ),
                          RoleCard(
                            role: UserRole.organizationAdmin,
                            title: StringConstants.organizationAdmin,
                            icon: Icons.business,
                            isSelected: _selectedRole == UserRole.organizationAdmin,
                            onTap: () => _handleRoleSelection(UserRole.organizationAdmin),
                          ),
                        ],
                      ).animate().fadeIn(delay: 450.ms),
                    ],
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
