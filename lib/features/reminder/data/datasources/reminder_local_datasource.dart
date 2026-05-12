import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/reminder/data/models/reminder_model.dart';

abstract class ReminderLocalDataSource {
  Future<void> cacheReminder(ReminderModel reminder);
  Future<ReminderModel?> getCachedReminder(String reminderId);
  Future<void> cacheReminders(List<ReminderModel> reminders);
  Future<List<ReminderModel>> getCachedReminders(String profileId);
  Future<void> clearCachedReminder(String reminderId);
  Future<void> clearAllCachedReminders();
}

class ReminderLocalDataSourceImpl implements ReminderLocalDataSource {

  ReminderLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _remindersBoxName = 'reminders_cache';
  static const String _reminderPrefix = 'reminder_';
  static const String _userRemindersPrefix = 'user_reminders_';

  @override
  Future<void> cacheReminder(ReminderModel reminder) async {
    try {
      final box = await hive.openBox(_remindersBoxName);
      await box.put('$_reminderPrefix${reminder.id}', reminder.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ReminderModel?> getCachedReminder(String reminderId) async {
    try {
      final box = await hive.openBox(_remindersBoxName);
      final reminderData = box.get('$_reminderPrefix$reminderId');
      if (reminderData == null) return null;
      return ReminderModel.fromJson(reminderData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheReminders(List<ReminderModel> reminders) async {
    try {
      final box = await hive.openBox(_remindersBoxName);
      final profileId = reminders.first.profileId;
      final reminderIds = reminders.map((r) => r.id).toList();
      await box.put('$_userRemindersPrefix$profileId', reminderIds);
      
      for (final reminder in reminders) {
        await cacheReminder(reminder);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<ReminderModel>> getCachedReminders(String profileId) async {
    try {
      final box = await hive.openBox(_remindersBoxName);
      final reminderIds = box.get('$_userRemindersPrefix$profileId') as List?;
      if (reminderIds == null) return [];
      
      final reminders = <ReminderModel>[];
      for (final reminderId in reminderIds) {
        final reminder = await getCachedReminder(reminderId as String);
        if (reminder != null) {
          reminders.add(reminder);
        }
      }
      return reminders;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedReminder(String reminderId) async {
    try {
      final box = await hive.openBox(_remindersBoxName);
      await box.delete('$_reminderPrefix$reminderId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedReminders() async {
    try {
      final box = await hive.openBox(_remindersBoxName);
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }
}
