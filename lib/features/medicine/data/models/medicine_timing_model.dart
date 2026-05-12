import 'package:medipulse_ai/features/medicine/domain/entities/medicine_timing.dart';

class MedicineTimingModel extends MedicineTiming {

  factory MedicineTimingModel.fromEntity(MedicineTiming timing) {
    return MedicineTimingModel(
      id: timing.id,
      medicineId: timing.medicineId,
      timingType: timing.timingType,
      daysOfWeek: timing.daysOfWeek,
      time: timing.time,
      reminderEnabled: timing.reminderEnabled,
      reminderMinutesBefore: timing.reminderMinutesBefore,
      voiceReminderEnabled: timing.voiceReminderEnabled,
      createdAt: timing.createdAt,
      updatedAt: timing.updatedAt,
    );
  }
  const MedicineTimingModel({
    required super.id,
    required super.medicineId,
    required super.timingType,
    super.daysOfWeek,
    required super.time,
    required super.reminderEnabled,
    required super.reminderMinutesBefore,
    required super.voiceReminderEnabled,
    required super.createdAt,
    required super.updatedAt,
  });

  factory MedicineTimingModel.fromJson(Map<String, dynamic> json) {
    return MedicineTimingModel(
      id: json['id'] as String,
      medicineId: json['medicine_id'] as String,
      timingType: json['timing_type'] as String,
      daysOfWeek: json['days_of_week'] as String?,
      time: json['time'] as String,
      reminderEnabled: json['reminder_enabled'] as bool? ?? true,
      reminderMinutesBefore: json['reminder_minutes_before'] as int? ?? 15,
      voiceReminderEnabled: json['voice_reminder_enabled'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'medicine_id': medicineId,
      'timing_type': timingType,
      'days_of_week': daysOfWeek,
      'time': time,
      'reminder_enabled': reminderEnabled,
      'reminder_minutes_before': reminderMinutesBefore,
      'voice_reminder_enabled': voiceReminderEnabled,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  MedicineTiming toEntity() {
    return MedicineTiming(
      id: id,
      medicineId: medicineId,
      timingType: timingType,
      daysOfWeek: daysOfWeek,
      time: time,
      reminderEnabled: reminderEnabled,
      reminderMinutesBefore: reminderMinutesBefore,
      voiceReminderEnabled: voiceReminderEnabled,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
