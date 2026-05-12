import 'package:medipulse_ai/features/reminder/domain/entities/reminder_escalation.dart';

class ReminderEscalationModel extends ReminderEscalation {

  factory ReminderEscalationModel.fromEntity(ReminderEscalation escalation) {
    return ReminderEscalationModel(
      id: escalation.id,
      reminderId: escalation.reminderId,
      escalationLevel: escalation.escalationLevel,
      escalationType: escalation.escalationType,
      targetUserId: escalation.targetUserId,
      triggeredAt: escalation.triggeredAt,
      status: escalation.status,
      createdAt: escalation.createdAt,
    );
  }
  const ReminderEscalationModel({
    required super.id,
    required super.reminderId,
    required super.escalationLevel,
    required super.escalationType,
    super.targetUserId,
    super.triggeredAt,
    required super.status,
    required super.createdAt,
  });

  factory ReminderEscalationModel.fromJson(Map<String, dynamic> json) {
    return ReminderEscalationModel(
      id: json['id'] as String,
      reminderId: json['reminder_id'] as String,
      escalationLevel: json['escalation_level'] as int,
      escalationType: json['escalation_type'] as String,
      targetUserId: json['target_user_id'] as String?,
      triggeredAt: json['triggered_at'] != null
          ? DateTime.parse(json['triggered_at'] as String)
          : null,
      status: json['status'] as String? ?? 'pending',
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'reminder_id': reminderId,
      'escalation_level': escalationLevel,
      'escalation_type': escalationType,
      'target_user_id': targetUserId,
      'triggered_at': triggeredAt?.toIso8601String(),
      'status': status,
      'created_at': createdAt.toIso8601String(),
    };
  }

  @override
  ReminderEscalation toEntity() {
    return ReminderEscalation(
      id: id,
      reminderId: reminderId,
      escalationLevel: escalationLevel,
      escalationType: escalationType,
      targetUserId: targetUserId,
      triggeredAt: triggeredAt,
      status: status,
      createdAt: createdAt,
    );
  }
}
