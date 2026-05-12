import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Dark Healthcare Theme
  static const Color primary = Color(0xFF0066CC);
  static const Color primaryDark = Color(0xFF004C99);
  static const Color primaryLight = Color(0xFF3385E6);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF00C4B4);
  static const Color secondaryDark = Color(0xFF009688);
  static const Color secondaryLight = Color(0xFF33E5D6);
  
  // Accent Colors
  static const Color accent = Color(0xFFFF6B6B);
  static const Color accentDark = Color(0xFFE55555);
  static const Color accentLight = Color(0xFFFF8585);
  
  // Background Colors
  static const Color background = Color(0xFF0A0E27);
  static const Color backgroundLight = Color(0xFF1A1F3A);
  static const Color surface = Color(0xFF141937);
  static const Color surfaceLight = Color(0xFF1E2452);
  
  // Card Colors - Glassmorphism
  static const Color cardBackground = Color(0x1AFFFFFF);
  static const Color cardBorder = Color(0x33FFFFFF);
  
  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B8D1);
  static const Color textTertiary = Color(0xFF6B7595);
  static const Color textHint = Color(0xFF4A5578);
  
  // Status Colors
  static const Color success = Color(0xFF00C853);
  static const Color successLight = Color(0xFF69F0AE);
  static const Color warning = Color(0xFFFFAB00);
  static const Color warningLight = Color(0xFFFFD54F);
  static const Color error = Color(0xFFFF1744);
  static const Color errorLight = Color(0xFFFF8A80);
  static const Color info = Color(0xFF2196F3);
  static const Color infoLight = Color(0xFF64B5F6);
  
  // Gradient Colors
  static const List<Color> primaryGradient = [
    Color(0xFF0066CC),
    Color(0xFF00C4B4),
  ];
  
  static const List<Color> secondaryGradient = [
    Color(0xFF00C4B4),
    Color(0xFF00E5FF),
  ];
  
  static const List<Color> accentGradient = [
    Color(0xFFFF6B6B),
    Color(0xFFFFB74D),
  ];
  
  static const List<Color> darkGradient = [
    Color(0xFF0A0E27),
    Color(0xFF1A1F3A),
  ];
  
  static const List<Color> glassGradient = [
    Color(0x1AFFFFFF),
    Color(0x0DFFFFFF),
  ];
  
  // Medicine Status Colors
  static const Color taken = Color(0xFF00C853);
  static const Color missed = Color(0xFFFF1744);
  static const Color delayed = Color(0xFFFFAB00);
  static const Color skipped = Color(0xFF9E9E9E);
  static const Color pending = Color(0xFF2196F3);
  
  // Role Colors
  static const Color patientRole = Color(0xFF0066CC);
  static const Color caregiverRole = Color(0xFF00C4B4);
  static const String doctorRole = '#9C27B0';
  static const String nurseRole = '#E91E63';
  static const String organizationRole = '#FF9800';
  
  // Shadow Colors
  static const Color shadow = Color(0x1A000000);
  static const Color shadowLight = Color(0x0D000000);
  
  // Overlay Colors
  static const Color overlay = Color(0x80000000);
  static const Color overlayLight = Color(0x40000000);
  
  // Border Colors
  static const Color border = Color(0x1AFFFFFF);
  static const Color borderLight = Color(0x0DFFFFFF);
  static const Color borderDark = Color(0x33FFFFFF);
  
  // Disabled Colors
  static const Color disabled = Color(0xFF4A5578);
  static const Color disabledBackground = Color(0xFF0A0E27);
  
  // Divider Colors
  static const Color divider = Color(0x1AFFFFFF);
  
  // Focus Colors
  static const Color focus = Color(0xFF00C4B4);
  static const Color focusError = Color(0xFFFF1744);
  
  // Chart Colors
  static const List<Color> chartColors = [
    Color(0xFF0066CC),
    Color(0xFF00C4B4),
    Color(0xFFFF6B6B),
    Color(0xFFFFAB00),
    Color(0xFF9C27B0),
    Color(0xFFE91E63),
    Color(0xFF00C853),
    Color(0xFF2196F3),
  ];
  
  // Accessibility Colors - High Contrast
  static const Color highContrastBackground = Color(0xFF000000);
  static const Color highContrastText = Color(0xFFFFFFFF);
  static const Color highContrastPrimary = Color(0xFFFFFFFF);
  
  // Elderly-Friendly Colors
  static const Color elderlyBackground = Color(0xFF1A1F3A);
  static const Color elderlyText = Color(0xFFFFFFFF);
  static const Color elderlyPrimary = Color(0xFF0066CC);
  static const Color elderlyAccent = Color(0xFFFF6B6B);
}

class AppColorScheme {
  static ColorScheme get darkColorScheme => const ColorScheme.dark(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    surface: AppColors.surface,
    error: AppColors.error,
    onPrimary: AppColors.textPrimary,
    onSecondary: AppColors.textPrimary,
    onSurface: AppColors.textPrimary,
    onError: AppColors.textPrimary,
  );
  
  static ColorScheme get lightColorScheme => const ColorScheme.light(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    surface: Color(0xFFF5F5F5),
    error: AppColors.error,
    onPrimary: AppColors.textPrimary,
    onSecondary: AppColors.textPrimary,
    onSurface: Color(0xFF1A1F3A),
    onError: AppColors.textPrimary,
  );
}
