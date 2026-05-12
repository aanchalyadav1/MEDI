import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/design_system/theme/app_colors.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';
import 'package:medipulse_ai/core/design_system/theme/app_text_styles.dart';

enum EmptyStateType {
  noData,
  noResults,
  noInternet,
  noMedicines,
  noReminders,
  noActivity,
  error,
}

class AppEmptyState extends StatelessWidget {

  const AppEmptyState({
    super.key,
    required this.type,
    this.title,
    this.description,
    this.actionLabel,
    this.onAction,
    this.customIcon,
  });
  final EmptyStateType type;
  final String? title;
  final String? description;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Widget? customIcon;

  @override
  Widget build(BuildContext context) {
    final config = _getConfig();

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenPaddingLG),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: config.iconColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                config.icon,
                size: 48,
                color: config.iconColor,
              ),
            ),
            const SizedBox(height: AppSpacing.gapLG),
            Text(
              title ?? config.title,
              style: AppTextStyles.titleLarge.copyWith(
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.gapSM),
            Text(
              description ?? config.description,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppSpacing.gapXL),
              AppButton(
                text: actionLabel!,
                onPressed: onAction,
                type: AppButtonType.outlined,
              ),
            ],
          ],
        ),
      ),
    );
  }

  _EmptyStateConfig _getConfig() {
    switch (type) {
      case EmptyStateType.noData:
        return _EmptyStateConfig(
          icon: Icons.inbox_outlined,
          iconColor: AppColors.textTertiary,
          title: 'No Data Available',
          description: 'There\'s no data to show here yet.',
        );
      case EmptyStateType.noResults:
        return _EmptyStateConfig(
          icon: Icons.search_off,
          iconColor: AppColors.textTertiary,
          title: 'No Results Found',
          description: 'We couldn\'t find any matching results.',
        );
      case EmptyStateType.noInternet:
        return _EmptyStateConfig(
          icon: Icons.wifi_off,
          iconColor: AppColors.warning,
          title: 'No Internet Connection',
          description: 'Please check your internet connection and try again.',
        );
      case EmptyStateType.noMedicines:
        return _EmptyStateConfig(
          icon: Icons.medication_outlined,
          iconColor: AppColors.textTertiary,
          title: 'No Medicines Added',
          description: 'Start by adding your medicines to track your health journey.',
        );
      case EmptyStateType.noReminders:
        return _EmptyStateConfig(
          icon: Icons.notifications_none,
          iconColor: AppColors.textTertiary,
          title: 'No Reminders Set',
          description: 'Set up reminders to never miss your medications.',
        );
      case EmptyStateType.noActivity:
        return _EmptyStateConfig(
          icon: Icons.directions_run,
          iconColor: AppColors.textTertiary,
          title: 'No Recent Activity',
          description: 'Your recent activities will appear here.',
        );
      case EmptyStateType.error:
        return _EmptyStateConfig(
          icon: Icons.error_outline,
          iconColor: AppColors.error,
          title: 'Something Went Wrong',
          description: 'An error occurred while loading this content.',
        );
    }
  }
}

class _EmptyStateConfig {

  _EmptyStateConfig({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.description,
  });
  final IconData icon;
  final Color iconColor;
  final String title;
  final String description;
}
