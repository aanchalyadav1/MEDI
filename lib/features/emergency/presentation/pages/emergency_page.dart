import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/design_system/theme/app_colors.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';
import 'package:medipulse_ai/core/design_system/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/design_system/widgets/app_button.dart';
import 'package:medipulse_ai/core/design_system/widgets/app_card.dart';

class EmergencyPage extends StatefulWidget {
  const EmergencyPage({super.key});

  @override
  State<EmergencyPage> createState() => _EmergencyPageState();
}

class _EmergencyPageState extends State<EmergencyPage> {
  bool _isAlertActive = false;

  void _toggleEmergencyAlert() {
    setState(() {
      _isAlertActive = !_isAlertActive;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Emergency'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenPaddingLG),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // SOS Button
              Container(
                height: 200,
                decoration: BoxDecoration(
                  gradient: _isAlertActive
                      ? AppColors.errorGradient
                      : AppColors.warningGradient,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXXL),
                  boxShadow: _isAlertActive
                      ? AppColors.glowShadow(AppColors.error)
                      : AppColors.glowShadow(AppColors.warning),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _toggleEmergencyAlert,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXXL),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _isAlertActive ? Icons.stop : Icons.emergency,
                          size: 64,
                          color: Colors.white,
                        ),
                        const SizedBox(height: AppSpacing.gapMD),
                        Text(
                          _isAlertActive ? 'STOP ALERT' : 'SOS EMERGENCY',
                          style: AppTextStyles.headlineMedium.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gapXS),
                        Text(
                          _isAlertActive
                              ? 'Tap to stop emergency alert'
                              : 'Tap to trigger emergency alert',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gapXXL),
              // Emergency contacts
              Text(
                'Emergency Contacts',
                style: AppTextStyles.titleLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.gapMD),
              AppCard(
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: AppColors.error,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gapMD),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dr. Sarah Johnson',
                            style: AppTextStyles.titleMedium.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gapXS),
                          Text(
                            'Primary Care Physician',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.call),
                      color: AppColors.success,
                      onPressed: () {
                        // TODO: Make call
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.gapMD),
              AppCard(
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.warning.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
                      ),
                      child: const Icon(
                        Icons.family_restroom,
                        color: AppColors.warning,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gapMD),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Jane Doe (Daughter)',
                            style: AppTextStyles.titleMedium.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gapXS),
                          Text(
                            'Emergency Contact',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.call),
                      color: AppColors.success,
                      onPressed: () {
                        // TODO: Make call
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.gapXXL),
              // Medical info
              Text(
                'Medical Information',
                style: AppTextStyles.titleLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.gapMD),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMedicalInfoRow('Blood Type', 'A+'),
                    _buildMedicalInfoRow('Allergies', 'Penicillin, Peanuts'),
                    _buildMedicalInfoRow('Conditions', 'Hypertension, Diabetes'),
                    _buildMedicalInfoRow('Medications', 'Amoxicillin, Metformin'),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.gapXXL),
              // Location sharing
              AppCard(
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.info.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
                      ),
                      child: const Icon(
                        Icons.location_on,
                        color: AppColors.info,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gapMD),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Share Location',
                            style: AppTextStyles.titleMedium.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gapXS),
                          Text(
                            'Share your live location with emergency contacts',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: false,
                      onChanged: (value) {
                        // TODO: Toggle location sharing
                      },
                      activeColor: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMedicalInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.paddingMD),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
