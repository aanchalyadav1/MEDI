import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AccessibilityService {
  static const double defaultTextScale = 1.0;
  static const double minTextScale = 0.8;
  static const double maxTextScale = 2.0;

  static double _textScale = defaultTextScale;
  static bool _highContrast = false;
  static bool _reduceMotion = false;
  static bool _screenReaderEnabled = false;

  static double get textScale => _textScale;
  static bool get highContrast => _highContrast;
  static bool get reduceMotion => _reduceMotion;
  static bool get screenReaderEnabled => _screenReaderEnabled;

  static Future<void> initialize() async {
    // Check system accessibility settings
    final mediaQueryData = MediaQueryData.fromWindow(WidgetsBinding.instance.window);
    _reduceMotion = mediaQueryData.disableAnimations;
    _textScale = mediaQueryData.textScaleFactor.clamp(minTextScale, maxTextScale);
    
    // Check for screen reader (TalkBack/VoiceOver)
    // This is a simplified check - in production, use platform channels
    _screenReaderEnabled = false;
  }

  static void setTextScale(double scale) {
    _textScale = scale.clamp(minTextScale, maxTextScale);
  }

  static void toggleHighContrast() {
    _highContrast = !_highContrast;
  }

  static void toggleReduceMotion() {
    _reduceMotion = !_reduceMotion;
  }

  static void announceForAccessibility(String message) {
    if (_screenReaderEnabled) {
      // Use platform channel to announce to screen reader
      // For now, we'll use a simple implementation
      debugPrint('Accessibility announcement: $message');
    }
  }

  static TextStyle applyAccessibilityStyles(TextStyle baseStyle) {
    return baseStyle.copyWith(
      fontSize: baseStyle.fontSize! * _textScale,
    );
  }

  static ThemeData applyAccessibilityTheme(ThemeData theme) {
    if (_highContrast) {
      return theme.copyWith(
        colorScheme: theme.colorScheme.copyWith(
          primary: Colors.black,
          secondary: Colors.black,
          surface: Colors.white,
          onSurface: Colors.black,
        ),
        textTheme: theme.textTheme.apply(
          bodyColor: Colors.black,
          displayColor: Colors.black,
        ),
      );
    }
    return theme;
  }
}
