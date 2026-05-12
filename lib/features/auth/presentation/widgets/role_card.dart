import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/theme/app_colors.dart';
import 'package:medipulse_ai/core/theme/app_decorations.dart';
import 'package:medipulse_ai/core/theme/app_text_styles.dart';

class RoleCard extends StatelessWidget {

  const RoleCard({
    super.key,
    required this.role,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });
  final String role;
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: isSelected
            ? AppDecorations.roleBadge(role).copyWith(
                borderRadius: BorderRadius.circular(12),
              )
            : BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.border,
                  width: 1,
                ),
              ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected
                  ? AppDecorations.roleBadge(role).border?.color
                  : AppColors.textTertiary,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: AppTextStyles.labelMedium.copyWith(
                color: isSelected
                    ? AppDecorations.roleBadge(role).border?.color
                    : AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
