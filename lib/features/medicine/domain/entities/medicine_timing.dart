import 'package:equatable/equatable.dart';

class MedicineTiming extends Equatable {

  const MedicineTiming({
    required this.id,
    required this.medicineId,
    required this.timingType,
    this.daysOfWeek,
    required this.time,
    required this.reminderEnabled,
    required this.reminderMinutesBefore,
    required this.voiceReminderEnabled,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String medicineId;
  final String timingType;
  final String? daysOfWeek;
  final String time;
  final bool reminderEnabled;
  final int reminderMinutesBefore;
  final bool voiceReminderEnabled;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        medicineId,
        timingType,
        daysOfWeek,
        time,
        reminderEnabled,
        reminderMinutesBefore,
        voiceReminderEnabled,
        createdAt,
        updatedAt,
  ];

  List<int> get days {
    if (daysOfWeek == null || daysOfWeek!.isEmpty) return [1, 2, 3, 4, 5, 6, 7];
    return daysOfWeek!.split(',').map((e) => int.parse(e.trim())).toList();
  }

  bool get isDaily => timingType == 'daily';
  bool get isWeekly => timingType == 'weekly';
  bool get isSpecific => timingType == 'specific';
  bool get isAsNeeded => timingType == 'as_needed';

  MedicineTiming copyWith({
    String? id,
    String? medicineId,
    String? timingType,
    String? daysOfWeek,
    String? time,
    bool? reminderEnabled,
    int? reminderMinutesBefore,
    bool? voiceReminderEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MedicineTiming(
      id: id ?? this.id,
      medicineId: medicineId ?? this.medicineId,
      timingType: timingType ?? this.timingType,
      daysOfWeek: daysOfWeek ?? this.daysOfWeek,
      time: time ?? this.time,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      reminderMinutesBefore: reminderMinutesBefore ?? this.reminderMinutesBefore,
      voiceReminderEnabled: voiceReminderEnabled ?? this.voiceReminderEnabled,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
