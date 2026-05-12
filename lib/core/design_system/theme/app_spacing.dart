import 'package:flutter/material.dart';

class AppSpacing {
  // Base spacing unit
  static const double base = 4.0;

  // Spacing scale
  static const double xs = base; // 4
  static const double sm = base * 2; // 8
  static const double md = base * 3; // 12
  static const double lg = base * 4; // 16
  static const double xl = base * 5; // 20
  static const double xxl = base * 6; // 24
  static const double xxxl = base * 8; // 32
  static const double huge = base * 10; // 40
  static const double massive = base * 12; // 48

  // Padding
  static const double paddingXS = xs;
  static const double paddingSM = sm;
  static const double paddingMD = md;
  static const double paddingLG = lg;
  static const double paddingXL = xl;
  static const double paddingXXL = xxl;

  // Margin
  static const double marginXS = xs;
  static const double marginSM = sm;
  static const double marginMD = md;
  static const double marginLG = lg;
  static const double marginXL = xl;
  static const double marginXXL = xxl;

  // Gap between elements
  static const double gapXS = xs;
  static const double gapSM = sm;
  static const double gapMD = md;
  static const double gapLG = lg;
  static const double gapXL = xl;
  static const double gapXXL = xxl;

  // Border radius
  static const double radiusXS = 4;
  static const double radiusSM = 8;
  static const double radiusMD = 12;
  static const double radiusLG = 16;
  static const double radiusXL = 20;
  static const double radiusXXL = 24;
  static const double radiusXXXL = 32;
  static const double radiusFull = 9999;

  // Icon sizes
  static const double iconXS = 16;
  static const double iconSM = 20;
  static const double iconMD = 24;
  static const double iconLG = 32;
  static const double iconXL = 48;
  static const double iconXXL = 64;

  // Button heights
  static const double buttonHeightSM = 36;
  static const double buttonHeightMD = 44;
  static const double buttonHeightLG = 52;
  static const double buttonHeightXL = 60;

  // Input heights
  static const double inputHeightSM = 40;
  static const double inputHeightMD = 48;
  static const double inputHeightLG = 56;

  // Card padding
  static const double cardPaddingSM = md;
  static const double cardPaddingMD = lg;
  static const double cardPaddingLG = xl;

  // Section spacing
  static const double sectionSpacingSM = xl;
  static const double sectionSpacingMD = xxl;
  static const double sectionSpacingLG = xxxl;

  // Screen padding
  static const double screenPaddingSM = lg;
  static const double screenPaddingMD = xl;
  static const double screenPaddingLG = xxl;

  // Avatar sizes
  static const double avatarXS = 32;
  static const double avatarSM = 40;
  static const double avatarMD = 48;
  static const double avatarLG = 64;
  static const double avatarXL = 96;

  // Elevation (for shadows)
  static const double elevationNone = 0;
  static const double elevationXS = 2;
  static const double elevationSM = 4;
  static const double elevationMD = 8;
  static const double elevationLG = 12;
  static const double elevationXL = 16;

  // Stroke widths
  static const double strokeWidthThin = 1;
  static const double strokeWidthRegular = 2;
  static const double strokeWidthThick = 3;

  // Accessibility-enhanced spacing (larger for elderly users)
  static const double accessiblePadding = lg;
  static const double accessibleButtonHeight = buttonHeightXL;
  static const double accessibleTouchTarget = 56;
}
