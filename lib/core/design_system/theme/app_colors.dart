import 'package:flutter/material.dart';

class AppColors {
  // Primary Healthcare Palette
  static const Color primary = Color(0xFF00B4D8);
  static const Color primaryDark = Color(0xFF0088A8);
  static const Color primaryLight = Color(0xFF4DD4E8);

  // Secondary Palette
  static const Color secondary = Color(0xFF6C5CE7);
  static const Color secondaryDark = Color(0xFF4834D4);
  static const Color secondaryLight = Color(0xFFA29BFE);

  // Accent Colors
  static const Color accent = Color(0xFF00CEC9);
  static const Color accentDark = Color(0xFF008B87);
  static const Color accentLight = Color(0xFF66EFEA);

  // Success/Health
  static const Color success = Color(0xFF00B894);
  static const Color successDark = Color(0xFF007A63);
  static const Color successLight = Color(0xFF55EFC4);

  // Warning/Alert
  static const Color warning = Color(0xFFFD79A8);
  static const Color warningDark = Color(0xFFE84393);
  static const Color warningLight = Color(0xFFFEA2C4);

  // Error/Danger
  static const Color error = Color(0xFFD63031);
  static const Color errorDark = Color(0xFFB71C1C);
  static const Color errorLight = Color(0xFFFF6B6B);

  // Info
  static const Color info = Color(0xFF0984E3);
  static const Color infoDark = Color(0xFF0056B3);
  static const Color infoLight = Color(0xFF74B9FF);

  // Neutral Palette - Dark Theme
  static const Color background = Color(0xFF0A0E27);
  static const Color surface = Color(0xFF1A1F3A);
  static const Color surfaceLight = Color(0xFF252B55);
  static const Color card = Color(0xFF1A1F3A);
  static const Color cardLight = Color(0xFF252B55);

  // Text Colors - Dark Theme
  static const Color textPrimary = Color(0xFFE0E6ED);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textTertiary = Color(0xFF64748B);
  static const Color textDisabled = Color(0xFF475569);

  // Neutral Palette - Light Theme
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceLight = Color(0xFFF1F5F9);

  // Text Colors - Light Theme
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);
  static const Color lightTextTertiary = Color(0xFF64748B);
  static const Color lightTextDisabled = Color(0xFF94A3B8);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [success, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warningGradient = LinearGradient(
    colors: [warning, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glassGradient = LinearGradient(
    colors: [Color(0x1AFFFFFF), Color(0x0AFFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Shadows
  static const List<BoxShadow> softShadow = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 20,
      offset: Offset(0, 10),
    ),
  ];

  static const List<BoxShadow> mediumShadow = [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 30,
      offset: Offset(0, 15),
    ),
  ];

  static const List<BoxShadow> strongShadow = [
    BoxShadow(
      color: Color(0x4D000000),
      blurRadius: 40,
      offset: Offset(0, 20),
    ),
  ];

  static List<BoxShadow> glowShadow(Color color) => [
    BoxShadow(
      color: color.withOpacity(0.3),
      blurRadius: 20,
      offset: Offset(0, 0),
      spreadRadius: 5,
    ),
  ];

  // Overlay Colors
  static const Color overlay = Color(0x80000000);
  static const Color overlayLight = Color(0x40000000);
  static const Color glassOverlay = Color(0x1AFFFFFF);
}
