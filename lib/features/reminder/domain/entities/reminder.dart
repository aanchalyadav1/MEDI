import 'package:equatable/equatable.dart';

class Reminder extends Equatable {

  const Reminder({
    required this.id,
    this.medicineId,
    required this.profileId,
    required this.reminderType,
    required this.title,
    this.description,
    required this.scheduledTime,
    this.repeatPattern,
    required this.escalationLevel,
    required this.maxEscalationLevel,
    required this.isActive,
    required this.acknowledged,
    this.acknowledgedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String? medicineId;
  final String profileId;
  final String reminderType;
  final String title;
  final String? description;
  final DateTime scheduledTime;
  final String? repeatPattern;
  final int escalationLevel;
  final int maxEscalationLevel;
  final bool isActive;
  final bool acknowledged;
  final DateTime? acknowledgedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        medicineId,
        profileId,
        reminderType,
        title,
        description,
        scheduledTime,
        repeatPattern,
        escalationLevel,
        maxEscalationLevel,
        isActive,
        acknowledged,
        acknowledgedAt,
        createdAt,
        updatedAt,
      ];

  bool get isOverdue => DateTime.now().isAfter(scheduledTime) && !acknowledged;
  bool get canEscalate => escalationLevel < maxEscalationLevel;
  bool get isMedicineReminder => reminderType == 'medicine';
  bool get isAppointmentReminder => reminderType == 'appointment';
  bool get isRefillReminder => reminderType == 'refill';
  bool get isCustomReminder => reminderType == 'custom';

  Reminder copyWith({
    String? id,
    String? medicineId,
    String? profileId,
    String? reminderType,
    String? title,
    String? description,
    DateTime? scheduledTime,
    String? repeatPattern,
    int? escalationLevel,
    int? maxEscalationLevel,
    bool? isActive,
    bool? acknowledged,
    DateTime? acknowledgedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Reminder(
      id: id ?? this.id,
      medicineId: medicineId ?? this.medicineId,
      profileId: profileId ?? this.profileId,
      reminderType: reminderType ?? this.reminderType,
      title: title ?? this.title,
      description: description ?? this.description,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      repeatPattern: repeatPattern ?? this.repeatPattern,
      escalationLevel: escalationLevel ?? this.escalationLevel,
      maxEscalationLevel: maxEscalationLevel ?? this.maxEscalationLevel,
      isActive: isActive ?? this.isActive,
      acknowledged: acknowledged ?? this.acknowledged,
      acknowledgedAt: acknowledgedAt ?? this.acknowledgedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
