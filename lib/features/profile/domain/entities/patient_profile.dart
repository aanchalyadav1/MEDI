import 'package:equatable/equatable.dart';
import 'package:medipulse_ai/features/profile/domain/entities/emergency_contact.dart';
import 'package:medipulse_ai/features/profile/domain/entities/medical_history.dart';

class PatientProfile extends Equatable {

  const PatientProfile({
    required this.id,
    required this.userId,
    required this.profileType,
    required this.firstName,
    required this.lastName,
    this.dateOfBirth,
    this.gender,
    this.bloodType,
    this.height,
    this.weight,
    this.address,
    this.city,
    this.state,
    this.country,
    this.pincode,
    this.profileImageUrl,
    required this.isPrimary,
    required this.medicalHistory,
    required this.allergies,
    required this.emergencyContacts,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String userId;
  final String profileType;
  final String firstName;
  final String lastName;
  final DateTime? dateOfBirth;
  final String? gender;
  final String? bloodType;
  final double? height;
  final double? weight;
  final String? address;
  final String? city;
  final String? state;
  final String? country;
  final String? pincode;
  final String? profileImageUrl;
  final bool isPrimary;
  final List<MedicalHistory> medicalHistory;
  final List<String> allergies;
  final List<EmergencyContact> emergencyContacts;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        userId,
        profileType,
        firstName,
        lastName,
        dateOfBirth,
        gender,
        bloodType,
        height,
        weight,
        address,
        city,
        state,
        country,
        pincode,
        profileImageUrl,
        isPrimary,
        medicalHistory,
        allergies,
        emergencyContacts,
        createdAt,
        updatedAt,
      ];

  String get fullName => '$firstName $lastName';

  int? get age {
    if (dateOfBirth == null) return null;
    final now = DateTime.now();
    int age = now.year - dateOfBirth!.year;
    if (now.month < dateOfBirth!.month ||
        (now.month == dateOfBirth!.month && now.day < dateOfBirth!.day)) {
      age--;
    }
    return age;
  }

  bool get isElderly => profileType == 'elderly';
  bool get isChild => profileType == 'child';
  bool get isAdult => profileType == 'patient';

  PatientProfile copyWith({
    String? id,
    String? userId,
    String? profileType,
    String? firstName,
    String? lastName,
    DateTime? dateOfBirth,
    String? gender,
    String? bloodType,
    double? height,
    double? weight,
    String? address,
    String? city,
    String? state,
    String? country,
    String? pincode,
    String? profileImageUrl,
    bool? isPrimary,
    List<MedicalHistory>? medicalHistory,
    List<String>? allergies,
    List<EmergencyContact>? emergencyContacts,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PatientProfile(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      profileType: profileType ?? this.profileType,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      bloodType: bloodType ?? this.bloodType,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      pincode: pincode ?? this.pincode,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      isPrimary: isPrimary ?? this.isPrimary,
      medicalHistory: medicalHistory ?? this.medicalHistory,
      allergies: allergies ?? this.allergies,
      emergencyContacts: emergencyContacts ?? this.emergencyContacts,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
