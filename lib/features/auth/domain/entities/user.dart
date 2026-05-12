import 'package:equatable/equatable.dart';

class User extends Equatable {

  const User({
    required this.id,
    required this.email,
    this.phone,
    required this.fullName,
    this.avatarUrl,
    required this.role,
    required this.isVerified,
    required this.createdAt,
    this.lastLogin,
    required this.isActive,
    required this.language,
    required this.timezone,
  });
  final String id;
  final String email;
  final String? phone;
  final String fullName;
  final String? avatarUrl;
  final String role;
  final bool isVerified;
  final DateTime createdAt;
  final DateTime? lastLogin;
  final bool isActive;
  final String language;
  final String timezone;

  @override
  List<Object?> get props => [
        id,
        email,
        phone,
        fullName,
        avatarUrl,
        role,
        isVerified,
        createdAt,
        lastLogin,
        isActive,
        language,
        timezone,
      ];

  User copyWith({
    String? id,
    String? email,
    String? phone,
    String? fullName,
    String? avatarUrl,
    String? role,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? lastLogin,
    bool? isActive,
    String? language,
    String? timezone,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      fullName: fullName ?? this.fullName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role ?? this.role,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
      isActive: isActive ?? this.isActive,
      language: language ?? this.language,
      timezone: timezone ?? this.timezone,
    );
  }

  bool get isPatient => role == 'patient';
  bool get isCaregiver => role == 'caregiver';
  bool get isFamilyMember => role == 'family_member';
  bool get isDoctor => role == 'doctor';
  bool get isNurse => role == 'nurse';
  bool get isOrganizationAdmin => role == 'organization_admin';
  bool get isStaff => isDoctor || isNurse;
}
