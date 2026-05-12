import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/design_system/theme/app_colors.dart';
import 'package:medipulse_ai/core/design_system/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';

class AppTheme {
  // Dark Theme (Primary)
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: _darkColorScheme,
      scaffoldBackgroundColor: AppColors.background,
      canvasColor: AppColors.surface,
      cardColor: AppColors.card,
      dividerColor: AppColors.textTertiary.withOpacity(0.12),
      
      // Typography
      textTheme: _darkTextTheme,
      
      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.titleLarge,
      ),
      
      // Card
      cardTheme: CardTheme(
        color: AppColors.card,
        elevation: AppSpacing.elevationSM,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLG),
        ),
        margin: const EdgeInsets.all(AppSpacing.marginSM),
      ),
      
      // Elevated Button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: AppSpacing.elevationSM,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.paddingXL,
            vertical: AppSpacing.paddingMD,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          ),
          textStyle: AppTextStyles.button,
        ),
      ),
      
      // Text Button
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.paddingLG,
            vertical: AppSpacing.paddingSM,
          ),
          textStyle: AppTextStyles.titleMedium,
        ),
      ),
      
      // Outlined Button
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 2),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.paddingXL,
            vertical: AppSpacing.paddingMD,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          ),
          textStyle: AppTextStyles.button,
        ),
      ),
      
      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingMD,
          vertical: AppSpacing.paddingMD,
        ),
        hintStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.textTertiary,
        ),
        labelStyle: AppTextStyles.labelMedium.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
      
      // Floating Action Button
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: AppSpacing.elevationMD,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXL),
        ),
      ),
      
      // Bottom Navigation Bar
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textTertiary,
        type: BottomNavigationBarType.fixed,
        elevation: AppSpacing.elevationMD,
        selectedLabelStyle: AppTextStyles.labelMedium,
        unselectedLabelStyle: AppTextStyles.labelMedium,
      ),
      
      // Dialog
      dialogTheme: DialogTheme(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXL),
        ),
        elevation: AppSpacing.elevationLG,
      ),
      
      // SnackBar
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surfaceLight,
        contentTextStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.textPrimary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      
      // Chip
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surfaceLight,
        selectedColor: AppColors.primary.withOpacity(0.2),
        labelStyle: AppTextStyles.labelMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSM),
        ),
      ),
    );
  }

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: _lightColorScheme,
      scaffoldBackgroundColor: AppColors.lightBackground,
      canvasColor: AppColors.lightSurface,
      cardColor: Colors.white,
      dividerColor: AppColors.lightTextTertiary.withOpacity(0.12),
      
      textTheme: _lightTextTheme,
      
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.lightSurface,
        foregroundColor: AppColors.lightTextPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.titleLarge,
      ),
      
      cardTheme: CardTheme(
        color: Colors.white,
        elevation: AppSpacing.elevationSM,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLG),
        ),
        margin: const EdgeInsets.all(AppSpacing.marginSM),
      ),
      
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: AppSpacing.elevationSM,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.paddingXL,
            vertical: AppSpacing.paddingMD,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          ),
          textStyle: AppTextStyles.button,
        ),
      ),
    );
  }

  // Dark Color Scheme
  static const ColorScheme _darkColorScheme = ColorScheme.dark(
    primary: AppColors.primary,
    onPrimary: Colors.white,
    secondary: AppColors.secondary,
    onSecondary: Colors.white,
    error: AppColors.error,
    onError: Colors.white,
    surface: AppColors.surface,
    onSurface: AppColors.textPrimary,
    outline: AppColors.textTertiary,
  );

  // Light Color Scheme
  static const ColorScheme _lightColorScheme = ColorScheme.light(
    primary: AppColors.primary,
    onPrimary: Colors.white,
    secondary: AppColors.secondary,
    onSecondary: Colors.white,
    error: AppColors.error,
    onError: Colors.white,
    surface: AppColors.lightSurface,
    onSurface: AppColors.lightTextPrimary,
    outline: AppColors.lightTextTertiary,
  );

  // Dark Text Theme
  static TextTheme get _darkTextTheme => TextTheme(
    displayLarge: AppTextStyles.displayLarge.copyWith(
      color: AppColors.textPrimary,
    ),
    displayMedium: AppTextStyles.displayMedium.copyWith(
      color: AppColors.textPrimary,
    ),
    displaySmall: AppTextStyles.displaySmall.copyWith(
      color: AppColors.textPrimary,
    ),
    headlineLarge: AppTextStyles.headlineLarge.copyWith(
      color: AppColors.textPrimary,
    ),
    headlineMedium: AppTextStyles.headlineMedium.copyWith(
      color: AppColors.textPrimary,
    ),
    headlineSmall: AppTextStyles.headlineSmall.copyWith(
      color: AppColors.textPrimary,
    ),
    titleLarge: AppTextStyles.titleLarge.copyWith(
      color: AppColors.textPrimary,
    ),
    titleMedium: AppTextStyles.titleMedium.copyWith(
      color: AppColors.textPrimary,
    ),
    titleSmall: AppTextStyles.titleSmall.copyWith(
      color: AppColors.textPrimary,
    ),
    bodyLarge: AppTextStyles.bodyLarge.copyWith(
      color: AppColors.textPrimary,
    ),
    bodyMedium: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.textPrimary,
    ),
    bodySmall: AppTextStyles.bodySmall.copyWith(
      color: AppColors.textSecondary,
    ),
    labelLarge: AppTextStyles.labelLarge.copyWith(
      color: AppColors.textPrimary,
    ),
    labelMedium: AppTextStyles.labelMedium.copyWith(
      color: AppColors.textSecondary,
    ),
    labelSmall: AppTextStyles.labelSmall.copyWith(
      color: AppColors.textTertiary,
    ),
  );

  // Light Text Theme
  static TextTheme get _lightTextTheme => TextTheme(
    displayLarge: AppTextStyles.displayLarge.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    displayMedium: AppTextStyles.displayMedium.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    displaySmall: AppTextStyles.displaySmall.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    headlineLarge: AppTextStyles.headlineLarge.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    headlineMedium: AppTextStyles.headlineMedium.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    headlineSmall: AppTextStyles.headlineSmall.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    titleLarge: AppTextStyles.titleLarge.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    titleMedium: AppTextStyles.titleMedium.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    titleSmall: AppTextStyles.titleSmall.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    bodyLarge: AppTextStyles.bodyLarge.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    bodyMedium: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    bodySmall: AppTextStyles.bodySmall.copyWith(
      color: AppColors.lightTextSecondary,
    ),
    labelLarge: AppTextStyles.labelLarge.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    labelMedium: AppTextStyles.labelMedium.copyWith(
      color: AppColors.lightTextSecondary,
    ),
    labelSmall: AppTextStyles.labelSmall.copyWith(
      color: AppColors.lightTextTertiary,
    ),
  );
}
