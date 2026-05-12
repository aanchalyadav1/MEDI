import 'package:medipulse_ai/features/organization/domain/entities/organization_member.dart';

class OrganizationMemberModel extends OrganizationMember {

  factory OrganizationMemberModel.fromEntity(OrganizationMember member) {
    return OrganizationMemberModel(
      id: member.id,
      organizationId: member.organizationId,
      userId: member.userId,
      profileId: member.profileId,
      role: member.role,
      department: member.department,
      designation: member.designation,
      isActive: member.isActive,
      joinedAt: member.joinedAt,
      leftAt: member.leftAt,
      permissions: member.permissions,
      createdAt: member.createdAt,
      updatedAt: member.updatedAt,
    );
  }
  const OrganizationMemberModel({
    required super.id,
    required super.organizationId,
    required super.userId,
    required super.profileId,
    required super.role,
    super.department,
    super.designation,
    required super.isActive,
    required super.joinedAt,
    super.leftAt,
    required super.permissions,
    required super.createdAt,
    required super.updatedAt,
  });

  factory OrganizationMemberModel.fromJson(Map<String, dynamic> json) {
    return OrganizationMemberModel(
      id: json['id'] as String,
      organizationId: json['organization_id'] as String,
      userId: json['user_id'] as String,
      profileId: json['profile_id'] as String,
      role: json['role'] as String,
      department: json['department'] as String?,
      designation: json['designation'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      joinedAt: DateTime.parse(json['joined_at'] as String),
      leftAt: json['left_at'] != null
          ? DateTime.parse(json['left_at'] as String)
          : null,
      permissions: json['permissions'] as Map<String, dynamic>? ?? {},
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'organization_id': organizationId,
      'user_id': userId,
      'profile_id': profileId,
      'role': role,
      'department': department,
      'designation': designation,
      'is_active': isActive,
      'joined_at': joinedAt.toIso8601String(),
      'left_at': leftAt?.toIso8601String(),
      'permissions': permissions,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  OrganizationMember toEntity() {
    return OrganizationMember(
      id: id,
      organizationId: organizationId,
      userId: userId,
      profileId: profileId,
      role: role,
      department: department,
      designation: designation,
      isActive: isActive,
      joinedAt: joinedAt,
      leftAt: leftAt,
      permissions: permissions,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
