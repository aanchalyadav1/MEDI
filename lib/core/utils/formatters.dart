import 'package:intl/intl.dart';

class Formatters {
  // Date Formatters
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }
  
  static String formatDateLong(DateTime date) {
    return DateFormat('dd MMMM yyyy').format(date);
  }
  
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
  }
  
  static String formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('hh:mm a').format(dt);
  }
  
  static String formatTimeFromDateTime(DateTime dateTime) {
    return DateFormat('hh:mm a').format(dateTime);
  }
  
  static String formatRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    }
  }
  
  // Number Formatters
  static String formatNumber(int number) {
    return NumberFormat.compact().format(number);
  }
  
  static String formatCurrency(double amount) {
    return NumberFormat.currency(symbol: '₹', decimalDigits: 2).format(amount);
  }
  
  static String formatPercentage(double percentage) {
    return '${percentage.toStringAsFixed(1)}%';
  }
  
  // Phone Formatters
  static String formatPhoneNumber(String phone) {
    if (phone.length == 10) {
      return '+91 $phone';
    } else if (phone.startsWith('+91') && phone.length == 13) {
      return '${phone.substring(0, 3)} ${phone.substring(3)}';
    }
    return phone;
  }
  
  // Medicine Formatters
  static String formatDosage(String dosage, String unit) {
    return '$dosage$unit';
  }
  
  static String formatMedicineSchedule(List<String> timings) {
    if (timings.isEmpty) return 'No schedule';
    if (timings.length == 1) return timings.first;
    if (timings.length == 2) return '${timings.first} & ${timings.last}';
    return '${timings.take(2).join(', ')} +${timings.length - 2} more';
  }
  
  // Adherence Formatters
  static String formatAdherencePercentage(double percentage) {
    return '${percentage.toStringAsFixed(1)}%';
  }
  
  static String formatStreak(int streak) {
    if (streak == 0) return 'No streak';
    if (streak == 1) return '1 day';
    return '$streak days';
  }
  
  // XP Formatters
  static String formatXP(int xp) {
    return NumberFormat.compact().format(xp);
  }
  
  // Name Formatters
  static String formatFullName(String firstName, String lastName) {
    return '$firstName $lastName'.trim();
  }
  
  static String formatInitials(String firstName, String lastName) {
    final firstInitial = firstName.isNotEmpty ? firstName[0].toUpperCase() : '';
    final lastInitial = lastName.isNotEmpty ? lastName[0].toUpperCase() : '';
    return '$firstInitial$lastInitial';
  }
  
  // Address Formatters
  static String formatAddress(String address, String city, String state, String pincode) {
    return '$address, $city, $state - $pincode';
  }
  
  // Duration Formatters
  static String formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else if (duration.inMinutes > 0) {
      return '${duration.inMinutes}m';
    } else {
      return '${duration.inSeconds}s';
    }
  }
  
  // File Size Formatters
  static String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    } else {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
    }
  }
  
  // Truncate Text
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }
  
  // Capitalize
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }
  
  // Title Case
  static String titleCase(String text) {
    return text.split(' ')
        .map((word) => capitalize(word))
        .join(' ');
  }
  
  // Mask Sensitive Data
  static String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;
    final username = parts[0];
    final domain = parts[1];
    if (username.length <= 2) return email;
    return '${username[0]}${'*' * (username.length - 2)}${username[username.length - 1]}@$domain';
  }
  
  static String maskPhone(String phone) {
    if (phone.length < 4) return phone;
    return '${phone.substring(0, 3)}${'*' * (phone.length - 4)}${phone.substring(phone.length - 1)}';
  }
}

class TextInputFormatters {
  // Phone Input Formatter
  static String formatPhoneInput(String value) {
    // Remove all non-digit characters
    final digits = value.replaceAll(RegExp(r'[^\d]'), '');
    
    // Limit to 10 digits
    if (digits.length > 10) {
      return digits.substring(0, 10);
    }
    
    return digits;
  }
  
  // OTP Input Formatter
  static String formatOTPInput(String value) {
    // Remove all non-digit characters
    final digits = value.replaceAll(RegExp(r'[^\d]'), '');
    
    // Limit to 6 digits
    if (digits.length > 6) {
      return digits.substring(0, 6);
    }
    
    return digits;
  }
  
  // Pincode Input Formatter
  static String formatPincodeInput(String value) {
    // Remove all non-digit characters
    final digits = value.replaceAll(RegExp(r'[^\d]'), '');
    
    // Limit to 6 digits
    if (digits.length > 6) {
      return digits.substring(0, 6);
    }
    
    return digits;
  }
  
  // Name Input Formatter (letters and spaces only)
  static String formatNameInput(String value) {
    // Remove all non-letter and non-space characters
    return value.replaceAll(RegExp(r'[^a-zA-Z\s]'), '');
  }
  
  // Dosage Input Formatter
  static String formatDosageInput(String value) {
    // Allow digits, decimal point, and common units
    return value.replaceAll(RegExp(r'[^\d.\s]'), '');
  }
}
