import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/reminder/data/models/reminder_escalation_model.dart';
import 'package:medipulse_ai/features/reminder/data/models/reminder_model.dart';

abstract class ReminderRemoteDataSource {
  Future<ReminderModel> scheduleReminder(ReminderModel reminder);
  Future<ReminderModel> updateReminder(ReminderModel reminder);
  Future<ReminderModel> getReminder(String reminderId);
  Future<List<ReminderModel>> getReminders(String profileId);
  Future<List<ReminderModel>> getActiveReminders(String profileId);
  Future<List<ReminderModel>> getPendingReminders(String profileId);
  Future<void> cancelReminder(String reminderId);
  Future<ReminderModel> acknowledgeReminder(String reminderId);
  Future<ReminderModel> escalateReminder(String reminderId);
  Future<ReminderModel> snoozeReminder(String reminderId, int minutes);
  Future<List<ReminderEscalationModel>> getEscalations(String reminderId);
  Future<void> triggerEscalation(ReminderEscalationModel escalation);
  Future<List<ReminderModel>> getTodayReminders(String profileId);
  Future<List<ReminderModel>> getUpcomingReminders(String profileId, int hours);
}

class ReminderRemoteDataSourceImpl implements ReminderRemoteDataSource {

  ReminderRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<ReminderModel> scheduleReminder(ReminderModel reminder) async {
    try {
      final response = await supabaseClient.from('reminders').insert({
        'medicine_id': reminder.medicineId,
        'profile_id': reminder.profileId,
        'reminder_type': reminder.reminderType,
        'title': reminder.title,
        'description': reminder.description,
        'scheduled_time': reminder.scheduledTime.toIso8601String(),
        'repeat_pattern': reminder.repeatPattern,
        'escalation_level': reminder.escalationLevel,
        'max_escalation_level': reminder.maxEscalationLevel,
        'is_active': reminder.isActive,
        'acknowledged': reminder.acknowledged,
      }).select().single();

      return ReminderModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ReminderModel> updateReminder(ReminderModel reminder) async {
    try {
      final response = await supabaseClient
          .from('reminders')
          .update({
            'title': reminder.title,
            'description': reminder.description,
            'scheduled_time': reminder.scheduledTime.toIso8601String(),
            'repeat_pattern': reminder.repeatPattern,
            'escalation_level': reminder.escalationLevel,
            'max_escalation_level': reminder.maxEscalationLevel,
            'is_active': reminder.isActive,
            'acknowledged': reminder.acknowledged,
            'acknowledged_at': reminder.acknowledgedAt?.toIso8601String(),
          })
          .eq('id', reminder.id)
          .select()
          .single();

      return ReminderModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ReminderModel> getReminder(String reminderId) async {
    try {
      final response = await supabaseClient
          .from('reminders')
          .select()
          .eq('id', reminderId)
          .single();

      return ReminderModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ReminderModel>> getReminders(String profileId) async {
    try {
      final response = await supabaseClient
          .from('reminders')
          .select()
          .eq('profile_id', profileId)
          .order('scheduled_time', ascending: true);

      return response
          .map((e) => ReminderModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ReminderModel>> getActiveReminders(String profileId) async {
    try {
      final response = await supabaseClient
          .from('reminders')
          .select()
          .eq('profile_id', profileId)
          .eq('is_active', true)
          .eq('acknowledged', false)
          .order('scheduled_time', ascending: true);

      return response
          .map((e) => ReminderModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ReminderModel>> getPendingReminders(String profileId) async {
    try {
      final now = DateTime.now();
      final response = await supabaseClient
          .from('reminders')
          .select()
          .eq('profile_id', profileId)
          .eq('is_active', true)
          .eq('acknowledged', false)
          .lte('scheduled_time', now.toIso8601String())
          .order('scheduled_time', ascending: true);

      return response
          .map((e) => ReminderModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> cancelReminder(String reminderId) async {
    try {
      await supabaseClient
          .from('reminders')
          .update({'is_active': false})
          .eq('id', reminderId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ReminderModel> acknowledgeReminder(String reminderId) async {
    try {
      final response = await supabaseClient
          .from('reminders')
          .update({
            'acknowledged': true,
            'acknowledged_at': DateTime.now().toIso8601String(),
          })
          .eq('id', reminderId)
          .select()
          .single();

      return ReminderModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ReminderModel> escalateReminder(String reminderId) async {
    try {
      final reminder = await getReminder(reminderId);
      if (reminder.escalationLevel >= reminder.maxEscalationLevel) {
        throw const ApiException(
          message: 'Maximum escalation level reached',
          statusCode: 400,
        );
      }

      final response = await supabaseClient
          .from('reminders')
          .update({'escalation_level': reminder.escalationLevel + 1})
          .eq('id', reminderId)
          .select()
          .single();

      return ReminderModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ReminderModel> snoozeReminder(String reminderId, int minutes) async {
    try {
      final reminder = await getReminder(reminderId);
      final newScheduledTime = reminder.scheduledTime.add(Duration(minutes: minutes));

      final response = await supabaseClient
          .from('reminders')
          .update({
            'scheduled_time': newScheduledTime.toIso8601String(),
            'escalation_level': 0,
          })
          .eq('id', reminderId)
          .select()
          .single();

      return ReminderModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ReminderEscalationModel>> getEscalations(String reminderId) async {
    try {
      final response = await supabaseClient
          .from('reminder_escalations')
          .select()
          .eq('reminder_id', reminderId)
          .order('escalation_level', ascending: true);

      return response
          .map((e) =>
              ReminderEscalationModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> triggerEscalation(ReminderEscalationModel escalation) async {
    try {
      await supabaseClient.from('reminder_escalations').insert({
        'reminder_id': escalation.reminderId,
        'escalation_level': escalation.escalationLevel,
        'escalation_type': escalation.escalationType,
        'target_user_id': escalation.targetUserId,
        'triggered_at': DateTime.now().toIso8601String(),
        'status': 'triggered',
      });
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ReminderModel>> getTodayReminders(String profileId) async {
    try {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

      final response = await supabaseClient
          .from('reminders')
          .select()
          .eq('profile_id', profileId)
          .eq('is_active', true)
          .gte('scheduled_time', startOfDay.toIso8601String())
          .lte('scheduled_time', endOfDay.toIso8601String())
          .order('scheduled_time', ascending: true);

      return response
          .map((e) => ReminderModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ReminderModel>> getUpcomingReminders(
      String profileId, int hours) async {
    try {
      final now = DateTime.now();
      final endTime = now.add(Duration(hours: hours));

      final response = await supabaseClient
          .from('reminders')
          .select()
          .eq('profile_id', profileId)
          .eq('is_active', true)
          .eq('acknowledged', false)
          .gte('scheduled_time', now.toIso8601String())
          .lte('scheduled_time', endTime.toIso8601String())
          .order('scheduled_time', ascending: true);

      return response
          .map((e) => ReminderModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
