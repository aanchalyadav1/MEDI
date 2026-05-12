import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppDecorations {
  // Card Decorations - Glassmorphism
  static BoxDecoration get glassCard => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: AppColors.glassGradient,
    ),
    borderRadius: BorderRadius.circular(16),
    border: Border.all(
      color: AppColors.cardBorder,
      width: 1,
    ),
    boxShadow: [
      BoxShadow(
        color: AppColors.shadow,
        blurRadius: 20,
        offset: const Offset(0, 4),
      ),
    ],
  );
  
  static BoxDecoration get glassCardLight => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: AppColors.glassGradient,
    ),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(
      color: AppColors.borderLight,
      width: 1,
    ),
    boxShadow: [
      BoxShadow(
        color: AppColors.shadowLight,
        blurRadius: 10,
        offset: const Offset(0, 2),
      ),
    ],
  );
  
  // Primary Button Decoration
  static BoxDecoration primaryButton({bool isDisabled = false}) => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDisabled ? [AppColors.disabled, AppColors.disabled] : AppColors.primaryGradient,
    ),
    borderRadius: BorderRadius.circular(12),
    boxShadow: isDisabled
        ? null
        : [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
  );
  
  // Secondary Button Decoration
  static BoxDecoration secondaryButton({bool isDisabled = false}) => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDisabled ? [AppColors.disabled, AppColors.disabled] : AppColors.secondaryGradient,
    ),
    borderRadius: BorderRadius.circular(12),
    boxShadow: isDisabled
        ? null
        : [
            BoxShadow(
              color: AppColors.secondary.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
  );
  
  // Outline Button Decoration
  static BoxDecoration outlineButton({bool isDisabled = false}) => BoxDecoration(
    color: Colors.transparent,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(
      color: isDisabled ? AppColors.disabled : AppColors.primary,
      width: 2,
    ),
  );
  
  // Input Field Decoration
  static InputDecoration inputDecoration({
    String? hintText,
    String? labelText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool isError = false,
  }) {
    return InputDecoration(
      hintText: hintText,
      labelText: labelText,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: AppColors.surfaceLight,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: isError ? AppColors.error : AppColors.border,
          width: 1,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: isError ? AppColors.error : AppColors.border,
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: isError ? AppColors.focusError : AppColors.focus,
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.error,
          width: 2,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.focusError,
          width: 2,
        ),
      ),
      hintStyle: const TextStyle(
        color: AppColors.textHint,
        fontSize: 14,
      ),
      labelStyle: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 14,
      ),
    );
  }
  
  // Status Badge Decorations
  static BoxDecoration statusBadge(String status) {
    Color backgroundColor;
    Color borderColor;
    
    switch (status.toLowerCase()) {
      case 'taken':
        backgroundColor = AppColors.success.withOpacity(0.2);
        borderColor = AppColors.success;
        break;
      case 'missed':
        backgroundColor = AppColors.error.withOpacity(0.2);
        borderColor = AppColors.error;
        break;
      case 'delayed':
        backgroundColor = AppColors.warning.withOpacity(0.2);
        borderColor = AppColors.warning;
        break;
      case 'skipped':
        backgroundColor = AppColors.textTertiary.withOpacity(0.2);
        borderColor = AppColors.textTertiary;
        break;
      case 'pending':
      default:
        backgroundColor = AppColors.info.withOpacity(0.2);
        borderColor = AppColors.info;
    }
    
    return BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(
        color: borderColor,
        width: 1,
      ),
    );
  }
  
  // Role Badge Decorations
  static BoxDecoration roleBadge(String role) {
    Color backgroundColor;
    Color borderColor;
    
    switch (role.toLowerCase()) {
      case 'patient':
        backgroundColor = AppColors.patientRole.withOpacity(0.2);
        borderColor = AppColors.patientRole;
        break;
      case 'caregiver':
        backgroundColor = AppColors.caregiverRole.withOpacity(0.2);
        borderColor = AppColors.caregiverRole;
        break;
      case 'doctor':
        backgroundColor = const Color(0xFF9C27B0).withOpacity(0.2);
        borderColor = const Color(0xFF9C27B0);
        break;
      case 'nurse':
        backgroundColor = const Color(0xFFE91E63).withOpacity(0.2);
        borderColor = const Color(0xFFE91E63);
        break;
      case 'organization_admin':
        backgroundColor = const Color(0xFFFF9800).withOpacity(0.2);
        borderColor = const Color(0xFFFF9800);
        break;
      default:
        backgroundColor = AppColors.textTertiary.withOpacity(0.2);
        borderColor = AppColors.textTertiary;
    }
    
    return BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(
        color: borderColor,
        width: 1,
      ),
    );
  }
  
  // SOS Button Decoration
  static BoxDecoration sosButton => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: AppColors.accentGradient,
    ),
    shape: BoxShape.circle,
    boxShadow: [
      BoxShadow(
        color: AppColors.accent.withOpacity(0.5),
        blurRadius: 20,
        offset: const Offset(0, 8),
      ),
    ],
  );
  
  // Floating Action Button Decoration
  static BoxDecoration fab => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: AppColors.primaryGradient,
    ),
    shape: BoxShape.circle,
    boxShadow: [
      BoxShadow(
        color: AppColors.primary.withOpacity(0.4),
        blurRadius: 16,
        offset: const Offset(0, 4),
      ),
    ],
  );
  
  // Bottom Sheet Decoration
  static BoxDecoration bottomSheet => BoxDecoration(
    color: AppColors.surface,
    borderRadius: const BorderRadius.vertical(
      top: Radius.circular(24),
    ),
    boxShadow: [
      BoxShadow(
        color: AppColors.shadow,
        blurRadius: 20,
        offset: const Offset(0, -4),
      ),
    ],
  );
  
  // Modal Decoration
  static BoxDecoration modal => BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(24),
    border: Border.all(
      color: AppColors.border,
      width: 1,
    ),
    boxShadow: [
      BoxShadow(
        color: AppColors.shadow,
        blurRadius: 30,
        offset: const Offset(0, 10),
      ),
    ],
  );
  
  // Chip Decoration
  static BoxDecoration chip({bool isSelected = false}) => BoxDecoration(
    color: isSelected ? AppColors.primary.withOpacity(0.2) : AppColors.surfaceLight,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(
      color: isSelected ? AppColors.primary : AppColors.border,
      width: 1,
    ),
  );
  
  // Avatar Decoration
  static BoxDecoration avatar => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: AppColors.primaryGradient,
    ),
    shape: BoxShape.circle,
    border: Border.all(
      color: AppColors.border,
      width: 2,
    ),
  );
  
  // Elderly-Friendly Card (Larger touch targets)
  static BoxDecoration elderlyCard => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: AppColors.glassGradient,
    ),
    borderRadius: BorderRadius.circular(20),
    border: Border.all(
      color: AppColors.borderDark,
      width: 2,
    ),
    boxShadow: [
      BoxShadow(
        color: AppColors.shadow,
        blurRadius: 24,
        offset: const Offset(0, 6),
      ),
    ],
  );
  
  // Elderly-Friendly Button
  static BoxDecoration elderlyButton({bool isDisabled = false}) => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDisabled ? [AppColors.disabled, AppColors.disabled] : AppColors.primaryGradient,
    ),
    borderRadius: BorderRadius.circular(16),
    boxShadow: isDisabled
        ? null
        : [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.4),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
  );
}
