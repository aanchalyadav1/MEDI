import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/accessibility/accessibility_service.dart';
import 'package:medipulse_ai/core/design_system/theme/app_colors.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';
import 'package:medipulse_ai/core/design_system/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/design_system/widgets/app_card.dart';

class AccessibilitySettingsPage extends StatefulWidget {
  const AccessibilitySettingsPage({super.key});

  @override
  State<AccessibilitySettingsPage> createState() => _AccessibilitySettingsPageState();
}

class _AccessibilitySettingsPageState extends State<AccessibilitySettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Accessibility Settings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenPaddingLG),
          children: [
            // Text scale
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Text Size',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gapMD),
                  Slider(
                    value: AccessibilityService.textScale,
                    min: AccessibilityService.minTextScale,
                    max: AccessibilityService.maxTextScale,
                    divisions: 12,
                    label: '${(AccessibilityService.textScale * 100).toInt()}%',
                    onChanged: (value) {
                      setState(() {
                        AccessibilityService.setTextScale(value);
                      });
                    },
                  ),
                  const SizedBox(height: AppSpacing.gapSM),
                  Text(
                    'Current: ${(AccessibilityService.textScale * 100).toInt()}%',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gapLG),
            // High contrast
            AppCard(
              child: SwitchListTile(
                title: Text(
                  'High Contrast',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                subtitle: Text(
                  'Increase contrast for better visibility',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                value: AccessibilityService.highContrast,
                onChanged: (value) {
                  setState(() {
                    AccessibilityService.toggleHighContrast();
                  });
                },
                activeColor: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.gapLG),
            // Reduce motion
            AppCard(
              child: SwitchListTile(
                title: Text(
                  'Reduce Motion',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                subtitle: Text(
                  'Reduce animations and transitions',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                value: AccessibilityService.reduceMotion,
                onChanged: (value) {
                  setState(() {
                    AccessibilityService.toggleReduceMotion();
                  });
                },
                activeColor: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.gapXXL),
            // Screen reader info
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.accessibility_new,
                        color: AppColors.primary,
                        size: 32,
                      ),
                      const SizedBox(width: AppSpacing.gapMD),
                      Expanded(
                        child: Text(
                          'Screen Reader Support',
                          style: AppTextStyles.titleMedium.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gapMD),
                  Text(
                    'This app is designed to work with screen readers like TalkBack (Android) and VoiceOver (iOS). Enable them in your device accessibility settings for the best experience.',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
