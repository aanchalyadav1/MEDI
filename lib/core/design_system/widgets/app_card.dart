import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/design_system/theme/app_colors.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';

class AppCard extends StatelessWidget {

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.onTap,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.elevation,
    this.isGlass = false,
    this.isClickable = false,
  });
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final double? elevation;
  final bool isGlass;
  final bool isClickable;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      margin: margin ?? const EdgeInsets.all(AppSpacing.marginSM),
      padding: padding ?? const EdgeInsets.all(AppSpacing.cardPaddingMD),
      decoration: BoxDecoration(
        color: backgroundColor ??
            (isGlass ? AppColors.glassOverlay : AppColors.card),
        borderRadius: BorderRadius.circular(borderRadius ?? AppSpacing.radiusLG),
        border: borderColor != null
            ? Border.all(color: borderColor!, width: 1)
            : null,
        gradient: isGlass ? AppColors.glassGradient : null,
        boxShadow: elevation != null
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: elevation!,
                  offset: const Offset(0, 4),
                ),
              ]
            : AppColors.softShadow,
      ),
      child: child,
    );

    if (isClickable || onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius ?? AppSpacing.radiusLG),
          child: card,
        ),
      );
    }

    return card;
  }
}
