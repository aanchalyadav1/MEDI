import 'package:equatable/equatable.dart';

class OrganizationPatient extends Equatable {

  const OrganizationPatient({
    required this.id,
    required this.organizationId,
    required this.profileId,
    this.assignedDoctorId,
    this.assignedNurseId,
    required this.admissionStatus,
    this.admissionDate,
    this.dischargeDate,
    this.roomNumber,
    this.bedNumber,
    this.medicalRecordNumber,
    this.insuranceProvider,
    this.insurancePolicyNumber,
    required this.additionalInfo,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String organizationId;
  final String profileId;
  final String? assignedDoctorId;
  final String? assignedNurseId;
  final String admissionStatus;
  final DateTime? admissionDate;
  final DateTime? dischargeDate;
  final String? roomNumber;
  final String? bedNumber;
  final String? medicalRecordNumber;
  final String? insuranceProvider;
  final String? insurancePolicyNumber;
  final Map<String, dynamic> additionalInfo;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        organizationId,
        profileId,
        assignedDoctorId,
        assignedNurseId,
        admissionStatus,
        admissionDate,
        dischargeDate,
        roomNumber,
        bedNumber,
        medicalRecordNumber,
        insuranceProvider,
        insurancePolicyNumber,
        additionalInfo,
        createdAt,
        updatedAt,
  ];

  bool get isAdmitted => admissionStatus == 'admitted';
  bool get isOutpatient => admissionStatus == 'outpatient';
  bool get isDischarged => admissionStatus == 'discharged';
  bool get isPending => admissionStatus == 'pending';
  bool get hasInsurance => insuranceProvider != null && insuranceProvider!.isNotEmpty;
  bool get isActive => isAdmitted || isOutpatient;

  OrganizationPatient copyWith({
    String? id,
    String? organizationId,
    String? profileId,
    String? assignedDoctorId,
    String? assignedNurseId,
    String? admissionStatus,
    DateTime? admissionDate,
    DateTime? dischargeDate,
    String? roomNumber,
    String? bedNumber,
    String? medicalRecordNumber,
    String? insuranceProvider,
    String? insurancePolicyNumber,
    Map<String, dynamic>? additionalInfo,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrganizationPatient(
      id: id ?? this.id,
      organizationId: organizationId ?? this.organizationId,
      profileId: profileId ?? this.profileId,
      assignedDoctorId: assignedDoctorId ?? this.assignedDoctorId,
      assignedNurseId: assignedNurseId ?? this.assignedNurseId,
      admissionStatus: admissionStatus ?? this.admissionStatus,
      admissionDate: admissionDate ?? this.admissionDate,
      dischargeDate: dischargeDate ?? this.dischargeDate,
      roomNumber: roomNumber ?? this.roomNumber,
      bedNumber: bedNumber ?? this.bedNumber,
      medicalRecordNumber: medicalRecordNumber ?? this.medicalRecordNumber,
      insuranceProvider: insuranceProvider ?? this.insuranceProvider,
      insurancePolicyNumber: insurancePolicyNumber ?? this.insurancePolicyNumber,
      additionalInfo: additionalInfo ?? this.additionalInfo,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
