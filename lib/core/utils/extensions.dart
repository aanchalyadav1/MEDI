import 'package:flutter/material.dart';

extension StringExtension on String {
  // Capitalize first letter
  String get capitalize {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }
  
  // Title case
  String get titleCase {
    return split(' ').map((word) => word.capitalize).join(' ');
  }
  
  // Check if string is a valid email
  bool get isValidEmail {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(this);
  }
  
  // Check if string is a valid phone number (Indian format)
  bool get isValidPhone {
    final phoneRegex = RegExp(r'^(\+91)?[6-9]\d{9}$');
    return phoneRegex.hasMatch(this);
  }
  
  // Check if string is numeric
  bool get isNumeric {
    return double.tryParse(this) != null;
  }
  
  // Truncate string
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}$suffix';
  }
  
  // Remove all whitespace
  String get removeWhitespace {
    return replaceAll(RegExp(r'\s'), '');
  }
  
  // Mask email
  String get maskEmail {
    final parts = split('@');
    if (parts.length != 2) return this;
    final username = parts[0];
    final domain = parts[1];
    if (username.length <= 2) return this;
    return '${username[0]}${'*' * (username.length - 2)}${username[username.length - 1]}@$domain';
  }
  
  // Mask phone
  String get maskPhone {
    if (length < 4) return this;
    return '${substring(0, 3)}${'*' * (length - 4)}${substring(length - 1)}';
  }
}

extension IntExtension on int {
  // Format with commas
  String get formatWithCommas {
    return toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
  }
  
  // Convert to duration in seconds
  Duration get seconds => Duration(seconds: this);
  
  // Convert to duration in minutes
  Duration get minutes => Duration(minutes: this);
  
  // Convert to duration in hours
  Duration get hours => Duration(hours: this);
  
  // Convert to duration in days
  Duration get days => Duration(days: this);
  
  // Check if number is even
  bool get isEven => this % 2 == 0;
  
  // Check if number is odd
  bool get isOdd => this % 2 != 0;
  
  // Get ordinal suffix (1st, 2nd, 3rd, etc.)
  String get ordinalSuffix {
    if (this >= 11 && this <= 13) return 'th';
    switch (this % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }
  
  // Convert to ordinal string (1st, 2nd, 3rd, etc.)
  String get toOrdinal => '$this$ordinalSuffix';
}

extension DoubleExtension on double {
  // Round to decimal places
  double roundTo(int decimalPlaces) {
    final factor = pow(10, decimalPlaces).toDouble();
    return (this * factor).round() / factor;
  }
  
  // Check if number is approximately equal to another
  bool isApproximately(double other, {double tolerance = 0.0001}) {
    return (this - other).abs() < tolerance;
  }
  
  num pow(num exponent) {
    return num.parse(toString()).pow(exponent.toInt());
  }
}

extension DateTimeExtension on DateTime {
  // Check if date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
  
  // Check if date is tomorrow
  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && month == tomorrow.month && day == tomorrow.day;
  }
  
  // Check if date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }
  
  // Get start of day
  DateTime get startOfDay {
    return DateTime(year, month, day);
  }
  
  // Get end of day
  DateTime get endOfDay {
    return DateTime(year, month, day, 23, 59, 59, 999);
  }
  
  // Get start of week (Monday)
  DateTime get startOfWeek {
    final day = weekday;
    return startOfDay.subtract(Duration(days: day - 1));
  }
  
  // Get end of week (Sunday)
  DateTime get endOfWeek {
    final day = weekday;
    return endOfDay.add(Duration(days: 7 - day));
  }
  
  // Get start of month
  DateTime get startOfMonth {
    return DateTime(year, month, 1);
  }
  
  // Get end of month
  DateTime get endOfMonth {
    return DateTime(year, month + 1, 0, 23, 59, 59, 999);
  }
  
  // Add days
  DateTime addDays(int days) {
    return add(Duration(days: days));
  }
  
  // Subtract days
  DateTime subtractDays(int days) {
    return subtract(Duration(days: days));
  }
  
  // Get days between two dates
  int daysBetween(DateTime other) {
    final from = startOfDay;
    final to = other.startOfDay;
    return (to.difference(from).inHours / 24).round();
  }
  
  // Check if date is in the past
  bool get isPast {
    return isBefore(DateTime.now());
  }
  
  // Check if date is in the future
  bool get isFuture {
    return isAfter(DateTime.now());
  }
}

extension ListExtension<T> on List<T> {
  // Check if list is null or empty
  bool get isNullOrEmpty => isEmpty;
  
  // Check if list is not null and not empty
  bool get isNotNullOrNotEmpty => isNotEmpty;
  
  // Get first element or null if empty
  T? get firstOrNull {
    if (isEmpty) return null;
    return first;
  }
  
  // Get last element or null if empty
  T? get lastOrNull {
    if (isEmpty) return null;
    return last;
  }
  
  // Chunk list into smaller lists
  List<List<T>> chunked(int chunkSize) {
    final chunks = <List<T>>[];
    for (var i = 0; i < length; i += chunkSize) {
      final end = (i + chunkSize < length) ? i + chunkSize : length;
      chunks.add(sublist(i, end));
    }
    return chunks;
  }
  
  // Remove duplicates
  List<T> distinct() {
    final seen = <T>{};
    return where((element) => seen.add(element)).toList();
  }
  
  // Split list at index
  List<List<T>> splitAt(int index) {
    if (index <= 0) return [[], this];
    if (index >= length) return [this, []];
    return [sublist(0, index), sublist(index)];
  }
}

extension ColorExtension on Color {
  // Convert color to hex string
  String toHex({bool leadingHashSign = true}) {
    final buffer = StringBuffer();
    if (leadingHashSign) buffer.write('#');
    buffer.write(value.toRadixString(16).padLeft(8, '0'));
    return buffer.toString();
  }
  
  // Lighten color
  Color lighten([double amount = 0.1]) {
    final hsl = HSLColor.fromColor(this);
    return hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0)).toColor();
  }
  
  // Darken color
  Color darken([double amount = 0.1]) {
    final hsl = HSLColor.fromColor(this);
    return hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0)).toColor();
  }
  
  // Get contrasting text color (black or white)
  Color get contrastingTextColor {
    final luminance = computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}

extension BuildContextExtension on BuildContext {
  // Get theme
  ThemeData get theme => Theme.of(this);
  
  // Get media query
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  
  // Get screen size
  Size get screenSize => mediaQuery.size;
  
  // Get screen width
  double get screenWidth => screenSize.width;
  
  // Get screen height
  double get screenHeight => screenSize.height;
  
  // Get padding
  EdgeInsets get padding => mediaQuery.padding;
  
  // Check if keyboard is visible
  bool get isKeyboardVisible => mediaQuery.viewInsets.bottom > 0;
  
  // Get keyboard height
  double get keyboardHeight => mediaQuery.viewInsets.bottom;
  
  // Check if device is tablet
  bool get isTablet => screenWidth >= 768;
  
  // Check if device is mobile
  bool get isMobile => screenWidth < 768;
  
  // Get text theme
  TextTheme get textTheme => theme.textTheme;
  
  // Get color scheme
  ColorScheme get colorScheme => theme.colorScheme;
  
  // Show snackbar
  void showSnackBar(
    String message, {
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 3),
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        action: action,
        duration: duration,
      ),
    );
  }
  
  // Hide keyboard
  void hideKeyboard() {
    FocusScope.of(this).unfocus();
  }
  
  // Push named route
  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);
  }
  
  // Push replacement named route
  Future<T?> pushReplacementNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushReplacementNamed<T>(routeName, arguments: arguments);
  }
  
  // Pop route
  void pop<T>([T? result]) {
    Navigator.of(this).pop(result);
  }
  
  // Pop until route
  void popUntil(String routeName) {
    Navigator.of(this).popUntil(ModalRoute.withName(routeName));
  }
}
