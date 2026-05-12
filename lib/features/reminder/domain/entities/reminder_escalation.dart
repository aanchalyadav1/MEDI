import 'package:equatable/equatable.dart';

class ReminderEscalation extends Equatable {

  const ReminderEscalation({
    required this.id,
    required this.reminderId,
    required this.escalationLevel,
    required this.escalationType,
    this.targetUserId,
    this.triggeredAt,
    required this.status,
    required this.createdAt,
  });
  final String id;
  final String reminderId;
  final int escalationLevel;
  final String escalationType;
  final String? targetUserId;
  final DateTime? triggeredAt;
  final String status;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
        id,
        reminderId,
        escalationLevel,
        escalationType,
        targetUserId,
        triggeredAt,
        status,
        createdAt,
      ];

  bool get isPending => status == 'pending';
  bool get isTriggered => status == 'triggered';
  bool get isAcknowledged => status == 'acknowledged';
  bool get isNotification => escalationType == 'notification';
  bool get isAlarm => escalationType == 'alarm';
  bool get isVoice => escalationType == 'voice';
  bool get isFamily => escalationType == 'family';
  bool get isCaregiver => escalationType == 'caregiver';

  ReminderEscalation copyWith({
    String? id,
    String? reminderId,
    int? escalationLevel,
    String? escalationType,
    String? targetUserId,
    DateTime? triggeredAt,
    String? status,
    DateTime? createdAt,
  }) {
    return ReminderEscalation(
      id: id ?? this.id,
      reminderId: reminderId ?? this.reminderId,
      escalationLevel: escalationLevel ?? this.escalationLevel,
      escalationType: escalationType ?? this.escalationType,
      targetUserId: targetUserId ?? this.targetUserId,
      triggeredAt: triggeredAt ?? this.triggeredAt,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
