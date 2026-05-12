import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/design_system/theme/app_colors.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';
import 'package:medipulse_ai/core/design_system/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/design_system/widgets/app_button.dart';
import 'package:medipulse_ai/core/navigation/app_router.dart';
import 'package:go_router/go_router.dart';

class RoleSelectionPage extends StatefulWidget {
  const RoleSelectionPage({super.key});

  @override
  State<RoleSelectionPage> createState() => _RoleSelectionPageState();
}

class _RoleSelectionPageState extends State<RoleSelectionPage> {
  String? _selectedRole;

  final List<RoleOption> _roles = [
    RoleOption(
      id: 'patient',
      title: 'Patient',
      icon: Icons.person,
      description: 'Manage your personal health journey',
    ),
    RoleOption(
      id: 'caregiver',
      title: 'Caregiver',
      icon: Icons.family_restroom,
      description: 'Care for your loved ones',
    ),
    RoleOption(
      id: 'organization',
      title: 'Organization',
      icon: Icons.business,
      description: 'Manage healthcare for your organization',
    ),
  ];

  void _handleContinue() {
    if (_selectedRole == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a role')),
      );
      return;
    }

    // TODO: Save selected role to user profile
    context.go(AppRouter.profileSetup);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenPaddingLG),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.gapLG),
              // Title
              const Text(
                'Select Your Role',
                style: AppTextStyles.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.gapSM),
              Text(
                'Choose how you want to use MediPulse AI',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.gapXXL),
              // Role options
              Expanded(
                child: ListView.builder(
                  itemCount: _roles.length,
                  itemBuilder: (context, index) {
                    final role = _roles[index];
                    final isSelected = _selectedRole == role.id;
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.marginMD,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedRole = role.id;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(AppSpacing.paddingLG),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary.withOpacity(0.1)
                                : AppColors.card,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusLG),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.surfaceLight,
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.surfaceLight,
                                  borderRadius:
                                      BorderRadius.circular(AppSpacing.radiusMD),
                                ),
                                child: Icon(
                                  role.icon,
                                  color: isSelected
                                      ? Colors.white
                                      : AppColors.textSecondary,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.gapMD),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      role.title,
                                      style: AppTextStyles.titleMedium.copyWith(
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: AppSpacing.gapXS),
                                    Text(
                                      role.description,
                                      style: AppTextStyles.bodySmall.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (isSelected)
                                Icon(
                                  Icons.check_circle,
                                  color: AppColors.primary,
                                  size: 28,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.gapLG),
              // Continue button
              AppButton(
                text: 'Continue',
                onPressed: _handleContinue,
                isFullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RoleOption {

  RoleOption({
    required this.id,
    required this.title,
    required this.icon,
    required this.description,
  });
  final String id;
  final String title;
  final IconData icon;
  final String description;
}
