import 'package:equatable/equatable.dart';

class MedicalHistory extends Equatable {

  const MedicalHistory({
    required this.id,
    required this.profileId,
    required this.conditionName,
    required this.conditionType,
    this.diagnosisDate,
    this.doctorName,
    this.hospitalName,
    this.notes,
    required this.severity,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String conditionName;
  final String conditionType;
  final DateTime? diagnosisDate;
  final String? doctorName;
  final String? hospitalName;
  final String? notes;
  final String severity;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        conditionName,
        conditionType,
        diagnosisDate,
        doctorName,
        hospitalName,
        notes,
        severity,
        isActive,
        createdAt,
        updatedAt,
      ];

  MedicalHistory copyWith({
    String? id,
    String? profileId,
    String? conditionName,
    String? conditionType,
    DateTime? diagnosisDate,
    String? doctorName,
    String? hospitalName,
    String? notes,
    String? severity,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MedicalHistory(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      conditionName: conditionName ?? this.conditionName,
      conditionType: conditionType ?? this.conditionType,
      diagnosisDate: diagnosisDate ?? this.diagnosisDate,
      doctorName: doctorName ?? this.doctorName,
      hospitalName: hospitalName ?? this.hospitalName,
      notes: notes ?? this.notes,
      severity: severity ?? this.severity,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
