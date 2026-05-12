import 'package:equatable/equatable.dart';

class MedicineIntake extends Equatable {

  const MedicineIntake({
    required this.id,
    required this.medicineId,
    this.timingId,
    required this.scheduledTime,
    this.actualTime,
    required this.status,
    this.notes,
    this.loggedBy,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
  });
  final String id;
  final String medicineId;
  final String? timingId;
  final DateTime scheduledTime;
  final DateTime? actualTime;
  final String status;
  final String? notes;
  final String? loggedBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String syncStatus;

  @override
  List<Object?> get props => [
        id,
        medicineId,
        timingId,
        scheduledTime,
        actualTime,
        status,
        notes,
        loggedBy,
        createdAt,
        updatedAt,
        syncStatus,
  ];

  bool get isTaken => status == 'taken';
  bool get isMissed => status == 'missed';
  bool get isDelayed => status == 'delayed';
  bool get isSkipped => status == 'skipped';
  bool get isPending => status == 'pending';

  Duration? get delay {
    if (actualTime == null || scheduledTime.isAfter(actualTime!)) return null;
    return actualTime!.difference(scheduledTime);
  }

  bool get isOnTime {
    if (actualTime == null) return false;
    final delayMinutes = actualTime!.difference(scheduledTime).inMinutes.abs();
    return delayMinutes <= 30;
  }

  MedicineIntake copyWith({
    String? id,
    String? medicineId,
    String? timingId,
    DateTime? scheduledTime,
    DateTime? actualTime,
    String? status,
    String? notes,
    String? loggedBy,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? syncStatus,
  }) {
    return MedicineIntake(
      id: id ?? this.id,
      medicineId: medicineId ?? this.medicineId,
      timingId: timingId ?? this.timingId,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      actualTime: actualTime ?? this.actualTime,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      loggedBy: loggedBy ?? this.loggedBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }
}
