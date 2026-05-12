import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;

class DateUtils {
  static bool initialized = false;
  
  // Initialize timezone database
  static void initializeTimezone() {
    if (!initialized) {
      tz_data.initializeTimeZones();
      initialized = true;
    }
  }
  
  // Get current date in local timezone
  static DateTime now() {
    initializeTimezone();
    return tz.TZDateTime.now(tz.local);
  }
  
  // Get start of day
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
  
  // Get end of day
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }
  
  // Get start of week (Monday)
  static DateTime startOfWeek(DateTime date) {
    final day = date.weekday;
    return startOfDay(date.subtract(Duration(days: day - 1)));
  }
  
  // Get end of week (Sunday)
  static DateTime endOfWeek(DateTime date) {
    final day = date.weekday;
    return endOfDay(date.add(Duration(days: 7 - day)));
  }
  
  // Get start of month
  static DateTime startOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }
  
  // Get end of month
  static DateTime endOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0, 23, 59, 59, 999);
  }
  
  // Get start of year
  static DateTime startOfYear(DateTime date) {
    return DateTime(date.year, 1, 1);
  }
  
  // Get end of year
  static DateTime endOfYear(DateTime date) {
    return DateTime(date.year, 12, 31, 23, 59, 59, 999);
  }
  
  // Check if two dates are same day
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
  
  // Check if date is today
  static bool isToday(DateTime date) {
    return isSameDay(date, now());
  }
  
  // Check if date is tomorrow
  static bool isTomorrow(DateTime date) {
    final tomorrow = now().add(const Duration(days: 1));
    return isSameDay(date, tomorrow);
  }
  
  // Check if date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = now().subtract(const Duration(days: 1));
    return isSameDay(date, yesterday);
  }
  
  // Get days between two dates
  static int daysBetween(DateTime from, DateTime to) {
    from = startOfDay(from);
    to = startOfDay(to);
    return (to.difference(from).inHours / 24).round();
  }
  
  // Add days to date
  static DateTime addDays(DateTime date, int days) {
    return date.add(Duration(days: days));
  }
  
  // Subtract days from date
  static DateTime subtractDays(DateTime date, int days) {
    return date.subtract(Duration(days: days));
  }
  
  // Get age from date of birth
  static int getAge(DateTime dateOfBirth) {
    final now = DateUtils.now();
    int age = now.year - dateOfBirth.year;
    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }
  
  // Check if date is in the past
  static bool isPast(DateTime date) {
    return date.isBefore(now());
  }
  
  // Check if date is in the future
  static bool isFuture(DateTime date) {
    return date.isAfter(now());
  }
  
  // Get next occurrence of a weekday
  static DateTime nextOccurrenceOfDay(int weekday) {
    final now = DateUtils.now();
    final currentDay = now.weekday;
    int daysToAdd = weekday - currentDay;
    if (daysToAdd <= 0) {
      daysToAdd += 7;
    }
    return startOfDay(now.add(Duration(days: daysToAdd)));
  }
  
  // Get all dates between two dates
  static List<DateTime> getDatesInRange(DateTime start, DateTime end) {
    final List<DateTime> dates = [];
    DateTime current = startOfDay(start);
    final endDate = startOfDay(end);
    
    while (current.isBefore(endDate) || isSameDay(current, endDate)) {
      dates.add(current);
      current = current.add(const Duration(days: 1));
    }
    
    return dates;
  }
  
  // Get dates for a specific weekday in a range
  static List<DateTime> getDatesForWeekdayInRange(
    int weekday,
    DateTime start,
    DateTime end,
  ) {
    final allDates = getDatesInRange(start, end);
    return allDates.where((date) => date.weekday == weekday).toList();
  }
  
  // Parse time string to TimeOfDay
  static TimeOfDay parseTime(String timeString) {
    final parts = timeString.split(':');
    if (parts.length != 2) {
      return const TimeOfDay(hour: 0, minute: 0);
    }
    final hour = int.tryParse(parts[0]) ?? 0;
    final minute = int.tryParse(parts[1]) ?? 0;
    return TimeOfDay(hour: hour, minute: minute);
  }
  
  // Convert TimeOfDay to DateTime
  static DateTime timeOfDayToDateTime(TimeOfDay time, [DateTime? date]) {
    date = date ?? now();
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }
  
  // Convert DateTime to TimeOfDay
  static TimeOfDay dateTimeToTimeOfDay(DateTime dateTime) {
    return TimeOfDay(hour: dateTime.hour, minute: dateTime.minute);
  }
  
  // Get medicine intake times for a day
  static List<DateTime> getMedicineTimesForDay(
    List<String> times,
    DateTime date,
  ) {
    return times.map((time) {
      final timeOfDay = parseTime(time);
      return timeOfDayToDateTime(timeOfDay, date);
    }).toList();
  }
  
  // Check if time is within reminder window
  static bool isWithinReminderWindow(
    DateTime scheduledTime,
    DateTime currentTime,
    int minutesBefore,
  ) {
    final windowStart = scheduledTime.subtract(Duration(minutes: minutesBefore));
    final windowEnd = scheduledTime.add(const Duration(minutes: 30));
    return currentTime.isAfter(windowStart) && currentTime.isBefore(windowEnd);
  }
  
  // Get next reminder time
  static DateTime? getNextReminderTime(List<DateTime> scheduledTimes) {
    final now = DateUtils.now();
    final futureTimes = scheduledTimes.where((time) => time.isAfter(now)).toList();
    if (futureTimes.isEmpty) return null;
    futureTimes.sort((a, b) => a.compareTo(b));
    return futureTimes.first;
  }
  
  // Format duration in human readable format
  static String formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else if (duration.inMinutes > 0) {
      return '${duration.inMinutes}m';
    } else {
      return '${duration.inSeconds}s';
    }
  }
  
  // Get streak dates
  static List<DateTime> getStreakDates(DateTime startDate, int streakLength) {
    final List<DateTime> dates = [];
    for (int i = 0; i < streakLength; i++) {
      dates.add(startDate.subtract(Duration(days: i)));
    }
    return dates;
  }
  
  // Check if streak is broken
  static bool isStreakBroken(DateTime lastActivityDate, int maxGapDays) {
    final daysSinceLastActivity = daysBetween(lastActivityDate, now());
    return daysSinceLastActivity > maxGapDays;
  }
}
