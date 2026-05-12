import 'package:medipulse_ai/features/profile/data/models/emergency_contact_model.dart';
import 'package:medipulse_ai/features/profile/data/models/medical_history_model.dart';
import 'package:medipulse_ai/features/profile/domain/entities/emergency_contact.dart';
import 'package:medipulse_ai/features/profile/domain/entities/medical_history.dart';
import 'package:medipulse_ai/features/profile/domain/entities/patient_profile.dart';

class PatientProfileModel extends PatientProfile {

  factory PatientProfileModel.fromEntity(PatientProfile profile) {
    return PatientProfileModel(
      id: profile.id,
      userId: profile.userId,
      profileType: profile.profileType,
      firstName: profile.firstName,
      lastName: profile.lastName,
      dateOfBirth: profile.dateOfBirth,
      gender: profile.gender,
      bloodType: profile.bloodType,
      height: profile.height,
      weight: profile.weight,
      address: profile.address,
      city: profile.city,
      state: profile.state,
      country: profile.country,
      pincode: profile.pincode,
      profileImageUrl: profile.profileImageUrl,
      isPrimary: profile.isPrimary,
      medicalHistory: profile.medicalHistory
          .map((h) => MedicalHistoryModel.fromEntity(h))
          .toList(),
      allergies: profile.allergies,
      emergencyContacts: profile.emergencyContacts
          .map((e) => EmergencyContactModel.fromEntity(e))
          .toList(),
      createdAt: profile.createdAt,
      updatedAt: profile.updatedAt,
    );
  }
  const PatientProfileModel({
    required super.id,
    required super.userId,
    required super.profileType,
    required super.firstName,
    required super.lastName,
    super.dateOfBirth,
    super.gender,
    super.bloodType,
    super.height,
    super.weight,
    super.address,
    super.city,
    super.state,
    super.country,
    super.pincode,
    super.profileImageUrl,
    required super.isPrimary,
    required super.medicalHistory,
    required super.allergies,
    required super.emergencyContacts,
    required super.createdAt,
    required super.updatedAt,
  });

  factory PatientProfileModel.fromJson(Map<String, dynamic> json) {
    return PatientProfileModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      profileType: json['profile_type'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      dateOfBirth: json['date_of_birth'] != null
          ? DateTime.parse(json['date_of_birth'] as String)
          : null,
      gender: json['gender'] as String?,
      bloodType: json['blood_type'] as String?,
      height: json['height'] != null
          ? (json['height'] as num).toDouble()
          : null,
      weight: json['weight'] != null
          ? (json['weight'] as num).toDouble()
          : null,
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String? ?? 'India',
      pincode: json['pincode'] as String?,
      profileImageUrl: json['profile_image_url'] as String?,
      isPrimary: json['is_primary'] as bool? ?? false,
      medicalHistory: json['medical_history'] != null
          ? (json['medical_history'] as List)
              .map((e) => MedicalHistoryModel.fromJson(e as Map<String, dynamic>))
              .toList()
          : [],
      allergies:
          (json['allergies'] as List?)?.map((e) => e as String).toList() ?? [],
      emergencyContacts: json['emergency_contacts'] != null
          ? (json['emergency_contacts'] as List)
              .map((e) =>
                  EmergencyContactModel.fromJson(e as Map<String, dynamic>))
              .toList()
          : [],
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'profile_type': profileType,
      'first_name': firstName,
      'last_name': lastName,
      'date_of_birth': dateOfBirth?.toIso8601String(),
      'gender': gender,
      'blood_type': bloodType,
      'height': height,
      'weight': weight,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'pincode': pincode,
      'profile_image_url': profileImageUrl,
      'is_primary': isPrimary,
      'medical_history': medicalHistory
          .map((h) => (h as MedicalHistoryModel).toJson())
          .toList(),
      'allergies': allergies,
      'emergency_contacts': emergencyContacts
          .map((e) => (e as EmergencyContactModel).toJson())
          .toList(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  PatientProfile toEntity() {
    return PatientProfile(
      id: id,
      userId: userId,
      profileType: profileType,
      firstName: firstName,
      lastName: lastName,
      dateOfBirth: dateOfBirth,
      gender: gender,
      bloodType: bloodType,
      height: height,
      weight: weight,
      address: address,
      city: city,
      state: state,
      country: country,
      pincode: pincode,
      profileImageUrl: profileImageUrl,
      isPrimary: isPrimary,
      medicalHistory: medicalHistory.map((h) => h.toEntity()).toList(),
      allergies: allergies,
      emergencyContacts: emergencyContacts.map((e) => e.toEntity()).toList(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
