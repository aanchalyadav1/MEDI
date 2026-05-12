import 'package:medipulse_ai/features/reminder/domain/entities/reminder.dart';

class ReminderModel extends Reminder {

  factory ReminderModel.fromEntity(Reminder reminder) {
    return ReminderModel(
      id: reminder.id,
      medicineId: reminder.medicineId,
      profileId: reminder.profileId,
      reminderType: reminder.reminderType,
      title: reminder.title,
      description: reminder.description,
      scheduledTime: reminder.scheduledTime,
      repeatPattern: reminder.repeatPattern,
      escalationLevel: reminder.escalationLevel,
      maxEscalationLevel: reminder.maxEscalationLevel,
      isActive: reminder.isActive,
      acknowledged: reminder.acknowledged,
      acknowledgedAt: reminder.acknowledgedAt,
      createdAt: reminder.createdAt,
      updatedAt: reminder.updatedAt,
    );
  }
  const ReminderModel({
    required super.id,
    super.medicineId,
    required super.profileId,
    required super.reminderType,
    required super.title,
    super.description,
    required super.scheduledTime,
    super.repeatPattern,
    required super.escalationLevel,
    required super.maxEscalationLevel,
    required super.isActive,
    required super.acknowledged,
    super.acknowledgedAt,
    required super.createdAt,
    required super.updatedAt,
  });

  factory ReminderModel.fromJson(Map<String, dynamic> json) {
    return ReminderModel(
      id: json['id'] as String,
      medicineId: json['medicine_id'] as String?,
      profileId: json['profile_id'] as String,
      reminderType: json['reminder_type'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      scheduledTime: DateTime.parse(json['scheduled_time'] as String),
      repeatPattern: json['repeat_pattern'] as String?,
      escalationLevel: json['escalation_level'] as int? ?? 0,
      maxEscalationLevel: json['max_escalation_level'] as int? ?? 4,
      isActive: json['is_active'] as bool? ?? true,
      acknowledged: json['acknowledged'] as bool? ?? false,
      acknowledgedAt: json['acknowledged_at'] != null
          ? DateTime.parse(json['acknowledged_at'] as String)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'medicine_id': medicineId,
      'profile_id': profileId,
      'reminder_type': reminderType,
      'title': title,
      'description': description,
      'scheduled_time': scheduledTime.toIso8601String(),
      'repeat_pattern': repeatPattern,
      'escalation_level': escalationLevel,
      'max_escalation_level': maxEscalationLevel,
      'is_active': isActive,
      'acknowledged': acknowledged,
      'acknowledged_at': acknowledgedAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  Reminder toEntity() {
    return Reminder(
      id: id,
      medicineId: medicineId,
      profileId: profileId,
      reminderType: reminderType,
      title: title,
      description: description,
      scheduledTime: scheduledTime,
      repeatPattern: repeatPattern,
      escalationLevel: escalationLevel,
      maxEscalationLevel: maxEscalationLevel,
      isActive: isActive,
      acknowledged: acknowledged,
      acknowledgedAt: acknowledgedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
