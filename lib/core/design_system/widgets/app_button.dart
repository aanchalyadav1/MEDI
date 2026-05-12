import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/design_system/theme/app_colors.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';
import 'package:medipulse_ai/core/design_system/theme/app_text_styles.dart';

enum AppButtonType {
  primary,
  secondary,
  outlined,
  text,
  danger,
  success,
}

enum AppButtonSize {
  small,
  medium,
  large,
  extraLarge,
}

class AppButton extends StatelessWidget {

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
    this.leadingIcon,
    this.isDisabled = false,
  });
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final AppButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final Widget? icon;
  final Widget? leadingIcon;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    final buttonStyle = _getButtonStyle();
    final textStyle = _getTextStyle();

    final Widget buttonChild = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (leadingIcon != null) ...[
          leadingIcon!,
          const SizedBox(width: AppSpacing.gapSM),
        ],
        if (isLoading)
          const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          )
        else
          Text(
            text,
            style: textStyle,
            textAlign: TextAlign.center,
          ),
        if (icon != null && !isLoading) ...[
          const SizedBox(width: AppSpacing.gapSM),
          icon!,
        ],
      ],
    );

    if (type == AppButtonType.text) {
      return TextButton(
        onPressed: isDisabled || isLoading ? null : onPressed,
        style: TextButton.styleFrom(
          padding: _getPadding(),
          textStyle: textStyle,
        ),
        child: buttonChild,
      );
    }

    if (type == AppButtonType.outlined) {
      return OutlinedButton(
        onPressed: isDisabled || isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          padding: _getPadding(),
          textStyle: textStyle,
          side: _getBorderSide(),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          ),
        ),
        child: buttonChild,
      );
    }

    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: _getHeight(),
      child: ElevatedButton(
        onPressed: isDisabled || isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonStyle,
          foregroundColor: _getForegroundColor(),
          elevation: AppSpacing.elevationSM,
          padding: _getPadding(),
          textStyle: textStyle,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          ),
        ),
        child: buttonChild,
      ),
    );
  }

  Color _getButtonStyle() {
    switch (type) {
      case AppButtonType.primary:
        return AppColors.primary;
      case AppButtonType.secondary:
        return AppColors.secondary;
      case AppButtonType.danger:
        return AppColors.error;
      case AppButtonType.success:
        return AppColors.success;
      case AppButtonType.outlined:
      case AppButtonType.text:
        return Colors.transparent;
    }
  }

  Color _getForegroundColor() {
    switch (type) {
      case AppButtonType.primary:
      case AppButtonType.secondary:
      case AppButtonType.danger:
      case AppButtonType.success:
        return Colors.white;
      case AppButtonType.outlined:
      case AppButtonType.text:
        return AppColors.primary;
    }
  }

  BorderSide _getBorderSide() {
    switch (type) {
      case AppButtonType.primary:
        return const BorderSide(color: AppColors.primary, width: 2);
      case AppButtonType.secondary:
        return const BorderSide(color: AppColors.secondary, width: 2);
      case AppButtonType.danger:
        return const BorderSide(color: AppColors.error, width: 2);
      case AppButtonType.success:
        return const BorderSide(color: AppColors.success, width: 2);
      case AppButtonType.outlined:
      case AppButtonType.text:
        return const BorderSide(color: AppColors.primary, width: 2);
    }
  }

  TextStyle _getTextStyle() {
    final baseStyle = switch (size) {
      AppButtonSize.small => AppTextStyles.labelLarge,
      AppButtonSize.medium => AppTextStyles.titleMedium,
      AppButtonSize.large => AppTextStyles.titleLarge,
      AppButtonSize.extraLarge => AppTextStyles.accessibleButton,
    };

    if (type == AppButtonType.text) {
      return baseStyle.copyWith(
        color: _getForegroundColor(),
        fontWeight: FontWeight.w600,
      );
    }

    return baseStyle.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w600,
    );
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case AppButtonSize.small:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingLG,
          vertical: AppSpacing.paddingSM,
        );
      case AppButtonSize.medium:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingXL,
          vertical: AppSpacing.paddingMD,
        );
      case AppButtonSize.large:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingXL,
          vertical: AppSpacing.paddingLG,
        );
      case AppButtonSize.extraLarge:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingXXL,
          vertical: AppSpacing.paddingLG,
        );
    }
  }

  double _getHeight() {
    switch (size) {
      case AppButtonSize.small:
        return AppSpacing.buttonHeightSM;
      case AppButtonSize.medium:
        return AppSpacing.buttonHeightMD;
      case AppButtonSize.large:
        return AppSpacing.buttonHeightLG;
      case AppButtonSize.extraLarge:
        return AppSpacing.buttonHeightXL;
    }
  }
}
