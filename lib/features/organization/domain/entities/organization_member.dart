import 'package:equatable/equatable.dart';

class OrganizationMember extends Equatable {

  const OrganizationMember({
    required this.id,
    required this.organizationId,
    required this.userId,
    required this.profileId,
    required this.role,
    this.department,
    this.designation,
    required this.isActive,
    required this.joinedAt,
    this.leftAt,
    required this.permissions,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String organizationId;
  final String userId;
  final String profileId;
  final String role;
  final String? department;
  final String? designation;
  final bool isActive;
  final DateTime joinedAt;
  final DateTime? leftAt;
  final Map<String, dynamic> permissions;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        organizationId,
        userId,
        profileId,
        role,
        department,
        designation,
        isActive,
        joinedAt,
        leftAt,
        permissions,
        createdAt,
        updatedAt,
  ];

  bool get isAdmin => role == 'admin';
  bool get isDoctor => role == 'doctor';
  bool get isNurse => role == 'nurse';
  bool get isStaff => role == 'staff';
  bool get isManager => role == 'manager';
  bool get hasLeft => leftAt != null;
  bool get canManagePatients => permissions['manage_patients'] == true;
  bool get canViewAnalytics => permissions['view_analytics'] == true;
  bool get canManageStaff => permissions['manage_staff'] == true;
  bool get canPrescribeMedicines => permissions['prescribe_medicines'] == true;

  OrganizationMember copyWith({
    String? id,
    String? organizationId,
    String? userId,
    String? profileId,
    String? role,
    String? department,
    String? designation,
    bool? isActive,
    DateTime? joinedAt,
    DateTime? leftAt,
    Map<String, dynamic>? permissions,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrganizationMember(
      id: id ?? this.id,
      organizationId: organizationId ?? this.organizationId,
      userId: userId ?? this.userId,
      profileId: profileId ?? this.profileId,
      role: role ?? this.role,
      department: department ?? this.department,
      designation: designation ?? this.designation,
      isActive: isActive ?? this.isActive,
      joinedAt: joinedAt ?? this.joinedAt,
      leftAt: leftAt ?? this.leftAt,
      permissions: permissions ?? this.permissions,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
