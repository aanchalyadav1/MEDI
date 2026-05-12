import 'package:medipulse_ai/features/medicine/domain/entities/medicine_intake.dart';

class MedicineIntakeModel extends MedicineIntake {

  factory MedicineIntakeModel.fromEntity(MedicineIntake intake) {
    return MedicineIntakeModel(
      id: intake.id,
      medicineId: intake.medicineId,
      timingId: intake.timingId,
      scheduledTime: intake.scheduledTime,
      actualTime: intake.actualTime,
      status: intake.status,
      notes: intake.notes,
      loggedBy: intake.loggedBy,
      createdAt: intake.createdAt,
      updatedAt: intake.updatedAt,
      syncStatus: intake.syncStatus,
    );
  }
  const MedicineIntakeModel({
    required super.id,
    required super.medicineId,
    super.timingId,
    required super.scheduledTime,
    super.actualTime,
    required super.status,
    super.notes,
    super.loggedBy,
    required super.createdAt,
    required super.updatedAt,
    required super.syncStatus,
  });

  factory MedicineIntakeModel.fromJson(Map<String, dynamic> json) {
    return MedicineIntakeModel(
      id: json['id'] as String,
      medicineId: json['medicine_id'] as String,
      timingId: json['timing_id'] as String?,
      scheduledTime: DateTime.parse(json['scheduled_time'] as String),
      actualTime: json['actual_time'] != null
          ? DateTime.parse(json['actual_time'] as String)
          : null,
      status: json['status'] as String,
      notes: json['notes'] as String?,
      loggedBy: json['logged_by'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      syncStatus: json['sync_status'] as String? ?? 'synced',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'medicine_id': medicineId,
      'timing_id': timingId,
      'scheduled_time': scheduledTime.toIso8601String(),
      'actual_time': actualTime?.toIso8601String(),
      'status': status,
      'notes': notes,
      'logged_by': loggedBy,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'sync_status': syncStatus,
    };
  }

  @override
  MedicineIntake toEntity() {
    return MedicineIntake(
      id: id,
      medicineId: medicineId,
      timingId: timingId,
      scheduledTime: scheduledTime,
      actualTime: actualTime,
      status: status,
      notes: notes,
      loggedBy: loggedBy,
      createdAt: createdAt,
      updatedAt: updatedAt,
      syncStatus: syncStatus,
    );
  }
}
