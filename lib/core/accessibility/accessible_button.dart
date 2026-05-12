import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/accessibility/accessibility_service.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';

class AccessibleButton extends StatelessWidget {

  const AccessibleButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.isPrimary = true,
    this.isDanger = false,
    this.semanticsHint,
  });
  final String label;
  final VoidCallback? onPressed;
  final Widget? icon;
  final bool isPrimary;
  final bool isDanger;
  final String? semanticsHint;

  @override
  Widget build(BuildContext context) {
    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: isDanger
          ? Colors.red
          : (isPrimary ? Theme.of(context).colorScheme.primary : Colors.grey),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingXL,
        vertical: AppSpacing.paddingLG,
      ),
      minimumSize: const Size(
        AppSpacing.accessibleTouchTarget,
        AppSpacing.accessibleTouchTarget,
      ),
    );

    return Semantics(
      button: true,
      label: label,
      hint: semanticsHint,
      enabled: onPressed != null,
      child: ElevatedButton(
        style: buttonStyle,
        onPressed: onPressed,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              icon!,
              const SizedBox(width: AppSpacing.gapSM),
            ],
            Text(
              label,
              style: AccessibilityService.applyAccessibilityStyles(
                Theme.of(context).textTheme.button!,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
