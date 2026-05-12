import 'package:medipulse_ai/features/profile/domain/entities/medical_history.dart';

class MedicalHistoryModel extends MedicalHistory {

  factory MedicalHistoryModel.fromEntity(MedicalHistory history) {
    return MedicalHistoryModel(
      id: history.id,
      profileId: history.profileId,
      conditionName: history.conditionName,
      conditionType: history.conditionType,
      diagnosisDate: history.diagnosisDate,
      doctorName: history.doctorName,
      hospitalName: history.hospitalName,
      notes: history.notes,
      severity: history.severity,
      isActive: history.isActive,
      createdAt: history.createdAt,
      updatedAt: history.updatedAt,
    );
  }
  const MedicalHistoryModel({
    required super.id,
    required super.profileId,
    required super.conditionName,
    required super.conditionType,
    super.diagnosisDate,
    super.doctorName,
    super.hospitalName,
    super.notes,
    required super.severity,
    required super.isActive,
    required super.createdAt,
    required super.updatedAt,
  });

  factory MedicalHistoryModel.fromJson(Map<String, dynamic> json) {
    return MedicalHistoryModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      conditionName: json['condition_name'] as String,
      conditionType: json['condition_type'] as String,
      diagnosisDate: json['diagnosis_date'] != null
          ? DateTime.parse(json['diagnosis_date'] as String)
          : null,
      doctorName: json['doctor_name'] as String?,
      hospitalName: json['hospital_name'] as String?,
      notes: json['notes'] as String?,
      severity: json['severity'] as String? ?? 'moderate',
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'condition_name': conditionName,
      'condition_type': conditionType,
      'diagnosis_date': diagnosisDate?.toIso8601String(),
      'doctor_name': doctorName,
      'hospital_name': hospitalName,
      'notes': notes,
      'severity': severity,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  MedicalHistory toEntity() {
    return MedicalHistory(
      id: id,
      profileId: profileId,
      conditionName: conditionName,
      conditionType: conditionType,
      diagnosisDate: diagnosisDate,
      doctorName: doctorName,
      hospitalName: hospitalName,
      notes: notes,
      severity: severity,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
