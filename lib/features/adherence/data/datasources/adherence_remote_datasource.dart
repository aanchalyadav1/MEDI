import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/adherence/data/models/adherence_record_model.dart';
import 'package:medipulse_ai/features/adherence/data/models/streak_model.dart';

abstract class AdherenceRemoteDataSource {
  Future<AdherenceRecordModel> calculateAdherence(String profileId, DateTime date);
  Future<AdherenceRecordModel> getAdherenceRecord(String recordId);
  Future<List<AdherenceRecordModel>> getAdherenceRecords(String profileId,
      {DateTime? startDate, DateTime? endDate});
  Future<AdherenceRecordModel> updateAdherenceRecord(AdherenceRecordModel record);
  Future<StreakModel> getCurrentStreak(String profileId);
  Future<StreakModel> getLongestStreak(String profileId);
  Future<List<StreakModel>> getAllStreaks(String profileId);
  Future<StreakModel> startStreak(String profileId, String type);
  Future<StreakModel> breakStreak(String streakId);
}

class AdherenceRemoteDataSourceImpl implements AdherenceRemoteDataSource {

  AdherenceRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<AdherenceRecordModel> calculateAdherence(
    String profileId,
    DateTime date,
  ) async {
    try {
      final startOfDay = DateTime(date.year, date.month, date.day);
      final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

      // Get intakes for the day
      final intakesResponse = await supabaseClient
          .from('medicine_intakes')
          .select('*, medicines!inner(profile_id)')
          .eq('medicines.profile_id', profileId)
          .gte('scheduled_time', startOfDay.toIso8601String())
          .lte('scheduled_time', endOfDay.toIso8601String());

      final intakes = intakesResponse as List;

      final int scheduledDoses = intakes.length;
      int takenDoses = 0;
      int missedDoses = 0;
      int delayedDoses = 0;
      int skippedDoses = 0;

      for (final intake in intakes) {
        final status = intake['status'] as String;
        if (status == 'taken') {
          takenDoses++;
        } else if (status == 'missed') {
          missedDoses++;
        } else if (status == 'delayed') {
          delayedDoses++;
        } else if (status == 'skipped') {
          skippedDoses++;
        }
      }

      final adherencePercentage = scheduledDoses > 0
          ? (takenDoses / scheduledDoses) * 100
          : 0.0;

      // Get current streak
      final streak = await getCurrentStreak(profileId);
      final currentStreak = streak.days;
      final longestStreak = await _getLongestStreakCount(profileId);

      // Determine streak status
      String streakStatus = 'active';
      if (adherencePercentage < 50 && scheduledDoses > 0) {
        streakStatus = 'broken';
      }

      // Check if record already exists
      final existing = await supabaseClient
          .from('adherence_records')
          .select()
          .eq('profile_id', profileId)
          .eq('date', startOfDay.toIso8601String())
          .maybeSingle();

      AdherenceRecordModel record;

      if (existing != null) {
        record = AdherenceRecordModel.fromJson(existing as Map<String, dynamic>);
        record = record.copyWith(
          scheduledDoses: scheduledDoses,
          takenDoses: takenDoses,
          missedDoses: missedDoses,
          delayedDoses: delayedDoses,
          skippedDoses: skippedDoses,
          adherencePercentage: adherencePercentage,
          streakStatus: streakStatus,
          currentStreak: currentStreak,
          longestStreak: longestStreak,
        );
        final updated = await supabaseClient
            .from('adherence_records')
            .update(record.toJson())
            .eq('id', record.id)
            .select()
            .single();
        record = AdherenceRecordModel.fromJson(updated);
      } else {
        record = AdherenceRecordModel(
          id: '', // Will be set by database
          profileId: profileId,
          date: startOfDay,
          scheduledDoses: scheduledDoses,
          takenDoses: takenDoses,
          missedDoses: missedDoses,
          delayedDoses: delayedDoses,
          skippedDoses: skippedDoses,
          adherencePercentage: adherencePercentage,
          streakStatus: streakStatus,
          currentStreak: currentStreak,
          longestStreak: longestStreak,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        final created = await supabaseClient
            .from('adherence_records')
            .insert(record.toJson())
            .select()
            .single();
        record = AdherenceRecordModel.fromJson(created);
      }

      return record;
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  Future<int> _getLongestStreakCount(String profileId) async {
    try {
      final response = await supabaseClient
          .from('streaks')
          .select('days')
          .eq('profile_id', profileId)
          .order('days', ascending: false)
          .limit(1);

      if (response.isEmpty) return 0;
      return response.first['days'] as int;
    } catch (e) {
      return 0;
    }
  }

  @override
  Future<AdherenceRecordModel> getAdherenceRecord(String recordId) async {
    try {
      final response = await supabaseClient
          .from('adherence_records')
          .select()
          .eq('id', recordId)
          .single();

      return AdherenceRecordModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<AdherenceRecordModel>> getAdherenceRecords(String profileId,
      {DateTime? startDate, DateTime? endDate}) async {
    try {
      var query = supabaseClient
          .from('adherence_records')
          .select()
          .eq('profile_id', profileId);

      if (startDate != null) {
        query = query.gte('date', startDate.toIso8601String());
      }
      if (endDate != null) {
        query = query.lte('date', endDate.toIso8601String());
      }

      final response = await query.order('date', ascending: false);

      return response
          .map((e) => AdherenceRecordModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<AdherenceRecordModel> updateAdherenceRecord(
    AdherenceRecordModel record,
  ) async {
    try {
      final response = await supabaseClient
          .from('adherence_records')
          .update(record.toJson())
          .eq('id', record.id)
          .select()
          .single();

      return AdherenceRecordModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<StreakModel> getCurrentStreak(String profileId) async {
    try {
      final response = await supabaseClient
          .from('streaks')
          .select()
          .eq('profile_id', profileId)
          .eq('is_active', true)
          .order('start_date', ascending: false)
          .limit(1)
          .maybeSingle();

      if (response == null) {
        return StreakModel(
          id: '',
          profileId: profileId,
          startDate: DateTime.now(),
          days: 0,
          type: 'any',
          isActive: false,
          createdAt: DateTime.now(),
        );
      }

      return StreakModel.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<StreakModel> getLongestStreak(String profileId) async {
    try {
      final response = await supabaseClient
          .from('streaks')
          .select()
          .eq('profile_id', profileId)
          .order('days', ascending: false)
          .limit(1)
          .maybeSingle();

      if (response == null) {
        return StreakModel(
          id: '',
          profileId: profileId,
          startDate: DateTime.now(),
          days: 0,
          type: 'any',
          isActive: false,
          createdAt: DateTime.now(),
        );
      }

      return StreakModel.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<StreakModel>> getAllStreaks(String profileId) async {
    try {
      final response = await supabaseClient
          .from('streaks')
          .select()
          .eq('profile_id', profileId)
          .order('start_date', ascending: false);

      return response
          .map((e) => StreakModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<StreakModel> startStreak(String profileId, String type) async {
    try {
      // End any active streak
      await supabaseClient
          .from('streaks')
          .update({'is_active': false, 'end_date': DateTime.now().toIso8601String()})
          .eq('profile_id', profileId)
          .eq('is_active', true);

      final response = await supabaseClient.from('streaks').insert({
        'profile_id': profileId,
        'start_date': DateTime.now().toIso8601String(),
        'days': 1,
        'type': type,
        'is_active': true,
      }).select().single();

      return StreakModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<StreakModel> breakStreak(String streakId) async {
    try {
      final response = await supabaseClient
          .from('streaks')
          .update({
            'is_active': false,
            'end_date': DateTime.now().toIso8601String(),
          })
          .eq('id', streakId)
          .select()
          .single();

      return StreakModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
