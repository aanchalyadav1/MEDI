import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/medicine/data/models/medicine_intake_model.dart';
import 'package:medipulse_ai/features/medicine/data/models/medicine_model.dart';
import 'package:medipulse_ai/features/medicine/data/models/medicine_timing_model.dart';

abstract class MedicineRemoteDataSource {
  Future<MedicineModel> addMedicine(MedicineModel medicine);
  Future<MedicineModel> updateMedicine(MedicineModel medicine);
  Future<MedicineModel> getMedicine(String medicineId);
  Future<List<MedicineModel>> getMedicines(String profileId);
  Future<List<MedicineModel>> getActiveMedicines(String profileId);
  Future<void> deleteMedicine(String medicineId);
  Future<MedicineModel> updateStock(String medicineId, int newStock);
  Future<MedicineTimingModel> addTiming(MedicineTimingModel timing);
  Future<MedicineTimingModel> updateTiming(MedicineTimingModel timing);
  Future<List<MedicineTimingModel>> getTimings(String medicineId);
  Future<void> deleteTiming(String timingId);
  Future<MedicineIntakeModel> recordIntake(MedicineIntakeModel intake);
  Future<MedicineIntakeModel> updateIntake(MedicineIntakeModel intake);
  Future<List<MedicineIntakeModel>> getIntakes(String medicineId,
      {DateTime? startDate, DateTime? endDate});
  Future<List<MedicineIntakeModel>> getIntakesByDate(String profileId, DateTime date);
  Future<List<MedicineIntakeModel>> getPendingIntakes(String profileId);
  Future<List<MedicineIntakeModel>> getTodayIntakes(String profileId);
  Future<void> deleteIntake(String intakeId);
  Future<List<MedicineModel>> getMedicinesNeedingRefill(String profileId);
  Future<void> markRefilled(String medicineId, int newQuantity);
}

class MedicineRemoteDataSourceImpl implements MedicineRemoteDataSource {

  MedicineRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<MedicineModel> addMedicine(MedicineModel medicine) async {
    try {
      final response = await supabaseClient.from('medicines').insert({
        'profile_id': medicine.profileId,
        'medicine_name': medicine.medicineName,
        'generic_name': medicine.genericName,
        'brand_name': medicine.brandName,
        'medicine_type': medicine.medicineType,
        'dosage': medicine.dosage,
        'dosage_unit': medicine.dosageUnit,
        'strength': medicine.strength,
        'instructions': medicine.instructions,
        'prescribed_by': medicine.prescribedBy,
        'prescription_date': medicine.prescriptionDate?.toIso8601String(),
        'start_date': medicine.startDate.toIso8601String(),
        'end_date': medicine.endDate?.toIso8601String(),
        'total_quantity': medicine.totalQuantity,
        'current_stock': medicine.currentStock,
        'refill_threshold': medicine.refillThreshold,
        'medicine_image_url': medicine.medicineImageUrl,
        'is_active': medicine.isActive,
        'notes': medicine.notes,
        'sync_status': 'synced',
      }).select().single();

      return MedicineModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MedicineModel> updateMedicine(MedicineModel medicine) async {
    try {
      final response = await supabaseClient
          .from('medicines')
          .update({
            'medicine_name': medicine.medicineName,
            'generic_name': medicine.genericName,
            'brand_name': medicine.brandName,
            'medicine_type': medicine.medicineType,
            'dosage': medicine.dosage,
            'dosage_unit': medicine.dosageUnit,
            'strength': medicine.strength,
            'instructions': medicine.instructions,
            'prescribed_by': medicine.prescribedBy,
            'prescription_date': medicine.prescriptionDate?.toIso8601String(),
            'start_date': medicine.startDate.toIso8601String(),
            'end_date': medicine.endDate?.toIso8601String(),
            'total_quantity': medicine.totalQuantity,
            'current_stock': medicine.currentStock,
            'refill_threshold': medicine.refillThreshold,
            'medicine_image_url': medicine.medicineImageUrl,
            'is_active': medicine.isActive,
            'notes': medicine.notes,
            'sync_status': 'synced',
          })
          .eq('id', medicine.id)
          .select()
          .single();

      return MedicineModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MedicineModel> getMedicine(String medicineId) async {
    try {
      final response = await supabaseClient
          .from('medicines')
          .select()
          .eq('id', medicineId)
          .single();

      return MedicineModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MedicineModel>> getMedicines(String profileId) async {
    try {
      final response = await supabaseClient
          .from('medicines')
          .select()
          .eq('profile_id', profileId)
          .order('created_at', ascending: false);

      return response
          .map((e) => MedicineModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MedicineModel>> getActiveMedicines(String profileId) async {
    try {
      final response = await supabaseClient
          .from('medicines')
          .select()
          .eq('profile_id', profileId)
          .eq('is_active', true)
          .order('created_at', ascending: false);

      return response
          .map((e) => MedicineModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteMedicine(String medicineId) async {
    try {
      await supabaseClient.from('medicines').delete().eq('id', medicineId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MedicineModel> updateStock(String medicineId, int newStock) async {
    try {
      final response = await supabaseClient
          .from('medicines')
          .update({'current_stock': newStock, 'sync_status': 'synced'})
          .eq('id', medicineId)
          .select()
          .single();

      return MedicineModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MedicineTimingModel> addTiming(MedicineTimingModel timing) async {
    try {
      final response = await supabaseClient.from('medicine_timings').insert({
        'medicine_id': timing.medicineId,
        'timing_type': timing.timingType,
        'days_of_week': timing.daysOfWeek,
        'time': timing.time,
        'reminder_enabled': timing.reminderEnabled,
        'reminder_minutes_before': timing.reminderMinutesBefore,
        'voice_reminder_enabled': timing.voiceReminderEnabled,
      }).select().single();

      return MedicineTimingModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MedicineTimingModel> updateTiming(MedicineTimingModel timing) async {
    try {
      final response = await supabaseClient
          .from('medicine_timings')
          .update({
            'timing_type': timing.timingType,
            'days_of_week': timing.daysOfWeek,
            'time': timing.time,
            'reminder_enabled': timing.reminderEnabled,
            'reminder_minutes_before': timing.reminderMinutesBefore,
            'voice_reminder_enabled': timing.voiceReminderEnabled,
          })
          .eq('id', timing.id)
          .select()
          .single();

      return MedicineTimingModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MedicineTimingModel>> getTimings(String medicineId) async {
    try {
      final response = await supabaseClient
          .from('medicine_timings')
          .select()
          .eq('medicine_id', medicineId)
          .order('time', ascending: true);

      return response
          .map((e) => MedicineTimingModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteTiming(String timingId) async {
    try {
      await supabaseClient.from('medicine_timings').delete().eq('id', timingId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MedicineIntakeModel> recordIntake(MedicineIntakeModel intake) async {
    try {
      final response = await supabaseClient.from('medicine_intakes').insert({
        'medicine_id': intake.medicineId,
        'timing_id': intake.timingId,
        'scheduled_time': intake.scheduledTime.toIso8601String(),
        'actual_time': intake.actualTime?.toIso8601String(),
        'status': intake.status,
        'notes': intake.notes,
        'logged_by': intake.loggedBy,
        'sync_status': 'synced',
      }).select().single();

      return MedicineIntakeModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MedicineIntakeModel> updateIntake(MedicineIntakeModel intake) async {
    try {
      final response = await supabaseClient
          .from('medicine_intakes')
          .update({
            'actual_time': intake.actualTime?.toIso8601String(),
            'status': intake.status,
            'notes': intake.notes,
            'sync_status': 'synced',
          })
          .eq('id', intake.id)
          .select()
          .single();

      return MedicineIntakeModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MedicineIntakeModel>> getIntakes(String medicineId,
      {DateTime? startDate, DateTime? endDate}) async {
    try {
      var query = supabaseClient
          .from('medicine_intakes')
          .select()
          .eq('medicine_id', medicineId);

      if (startDate != null) {
        query = query.gte('scheduled_time', startDate.toIso8601String());
      }
      if (endDate != null) {
        query = query.lte('scheduled_time', endDate.toIso8601String());
      }

      final response = await query.order('scheduled_time', ascending: false);

      return response
          .map((e) => MedicineIntakeModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MedicineIntakeModel>> getIntakesByDate(
      String profileId, DateTime date) async {
    try {
      final startOfDay = DateTime(date.year, date.month, date.day);
      final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

      final response = await supabaseClient
          .from('medicine_intakes')
          .select('*, medicines!inner(profile_id)')
          .gte('scheduled_time', startOfDay.toIso8601String())
          .lte('scheduled_time', endOfDay.toIso8601String())
          .eq('medicines.profile_id', profileId)
          .order('scheduled_time', ascending: true);

      return response
          .map((e) => MedicineIntakeModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MedicineIntakeModel>> getPendingIntakes(String profileId) async {
    try {
      final now = DateTime.now();
      final response = await supabaseClient
          .from('medicine_intakes')
          .select('*, medicines!inner(profile_id)')
          .eq('status', 'pending')
          .eq('medicines.profile_id', profileId)
          .lte('scheduled_time', now.toIso8601String())
          .order('scheduled_time', ascending: true);

      return response
          .map((e) => MedicineIntakeModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MedicineIntakeModel>> getTodayIntakes(String profileId) async {
    try {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

      final response = await supabaseClient
          .from('medicine_intakes')
          .select('*, medicines!inner(profile_id)')
          .gte('scheduled_time', startOfDay.toIso8601String())
          .lte('scheduled_time', endOfDay.toIso8601String())
          .eq('medicines.profile_id', profileId)
          .order('scheduled_time', ascending: true);

      return response
          .map((e) => MedicineIntakeModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteIntake(String intakeId) async {
    try {
      await supabaseClient.from('medicine_intakes').delete().eq('id', intakeId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MedicineModel>> getMedicinesNeedingRefill(String profileId) async {
    try {
      final response = await supabaseClient
          .from('medicines')
          .select()
          .eq('profile_id', profileId)
          .eq('is_active', true)
          .lte('current_stock', supabaseClient.raw('refill_threshold'))
          .order('current_stock', ascending: true);

      return response
          .map((e) => MedicineModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> markRefilled(String medicineId, int newQuantity) async {
    try {
      await supabaseClient
          .from('medicines')
          .update({'current_stock': newQuantity, 'sync_status': 'synced'})
          .eq('id', medicineId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
