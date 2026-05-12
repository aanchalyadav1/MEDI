import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/accessibility/accessibility_service.dart';

class AccessibleText extends StatelessWidget {

  const AccessibleText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.semanticsLabel,
  });
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final textStyle = style ?? Theme.of(context).textTheme.bodyLarge!;
    final accessibleStyle = AccessibilityService.applyAccessibilityStyles(textStyle);

    return Semantics(
      label: semanticsLabel ?? text,
      child: Text(
        text,
        style: accessibleStyle,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      ),
    );
  }
}

class AccessibleHeading extends StatelessWidget {

  const AccessibleHeading(
    this.text, {
    super.key,
    required this.level,
    this.style,
  });
  final String text;
  final int level;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final defaultStyle = switch (level) {
      1 => Theme.of(context).textTheme.headlineLarge,
      2 => Theme.of(context).textTheme.headlineMedium,
      3 => Theme.of(context).textTheme.headlineSmall,
      4 => Theme.of(context).textTheme.titleLarge,
      5 => Theme.of(context).textTheme.titleMedium,
      6 => Theme.of(context).textTheme.titleSmall,
      _ => Theme.of(context).textTheme.titleMedium,
    };

    final textStyle = style ?? defaultStyle;
    final accessibleStyle = AccessibilityService.applyAccessibilityStyles(textStyle);

    return Semantics(
      header: true,
      label: text,
      child: Text(
        text,
        style: accessibleStyle,
      ),
    );
  }
}
