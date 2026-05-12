import 'package:medipulse_ai/features/organization/domain/entities/organization_patient.dart';

class OrganizationPatientModel extends OrganizationPatient {

  factory OrganizationPatientModel.fromEntity(OrganizationPatient patient) {
    return OrganizationPatientModel(
      id: patient.id,
      organizationId: patient.organizationId,
      profileId: patient.profileId,
      assignedDoctorId: patient.assignedDoctorId,
      assignedNurseId: patient.assignedNurseId,
      admissionStatus: patient.admissionStatus,
      admissionDate: patient.admissionDate,
      dischargeDate: patient.dischargeDate,
      roomNumber: patient.roomNumber,
      bedNumber: patient.bedNumber,
      medicalRecordNumber: patient.medicalRecordNumber,
      insuranceProvider: patient.insuranceProvider,
      insurancePolicyNumber: patient.insurancePolicyNumber,
      additionalInfo: patient.additionalInfo,
      createdAt: patient.createdAt,
      updatedAt: patient.updatedAt,
    );
  }
  const OrganizationPatientModel({
    required super.id,
    required super.organizationId,
    required super.profileId,
    super.assignedDoctorId,
    super.assignedNurseId,
    required super.admissionStatus,
    super.admissionDate,
    super.dischargeDate,
    super.roomNumber,
    super.bedNumber,
    super.medicalRecordNumber,
    super.insuranceProvider,
    super.insurancePolicyNumber,
    required super.additionalInfo,
    required super.createdAt,
    required super.updatedAt,
  });

  factory OrganizationPatientModel.fromJson(Map<String, dynamic> json) {
    return OrganizationPatientModel(
      id: json['id'] as String,
      organizationId: json['organization_id'] as String,
      profileId: json['profile_id'] as String,
      assignedDoctorId: json['assigned_doctor_id'] as String?,
      assignedNurseId: json['assigned_nurse_id'] as String?,
      admissionStatus: json['admission_status'] as String? ?? 'pending',
      admissionDate: json['admission_date'] != null
          ? DateTime.parse(json['admission_date'] as String)
          : null,
      dischargeDate: json['discharge_date'] != null
          ? DateTime.parse(json['discharge_date'] as String)
          : null,
      roomNumber: json['room_number'] as String?,
      bedNumber: json['bed_number'] as String?,
      medicalRecordNumber: json['medical_record_number'] as String?,
      insuranceProvider: json['insurance_provider'] as String?,
      insurancePolicyNumber: json['insurance_policy_number'] as String?,
      additionalInfo: json['additional_info'] as Map<String, dynamic>? ?? {},
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'organization_id': organizationId,
      'profile_id': profileId,
      'assigned_doctor_id': assignedDoctorId,
      'assigned_nurse_id': assignedNurseId,
      'admission_status': admissionStatus,
      'admission_date': admissionDate?.toIso8601String(),
      'discharge_date': dischargeDate?.toIso8601String(),
      'room_number': roomNumber,
      'bed_number': bedNumber,
      'medical_record_number': medicalRecordNumber,
      'insurance_provider': insuranceProvider,
      'insurance_policy_number': insurancePolicyNumber,
      'additional_info': additionalInfo,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  OrganizationPatient toEntity() {
    return OrganizationPatient(
      id: id,
      organizationId: organizationId,
      profileId: profileId,
      assignedDoctorId: assignedDoctorId,
      assignedNurseId: assignedNurseId,
      admissionStatus: admissionStatus,
      admissionDate: admissionDate,
      dischargeDate: dischargeDate,
      roomNumber: roomNumber,
      bedNumber: bedNumber,
      medicalRecordNumber: medicalRecordNumber,
      insuranceProvider: insuranceProvider,
      insurancePolicyNumber: insurancePolicyNumber,
      additionalInfo: additionalInfo,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
