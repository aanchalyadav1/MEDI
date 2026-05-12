import 'package:medipulse_ai/features/caregiver/domain/entities/family_member.dart';

class FamilyMemberModel extends FamilyMember {

  factory FamilyMemberModel.fromEntity(FamilyMember member) {
    return FamilyMemberModel(
      id: member.id,
      familyId: member.familyId,
      userId: member.userId,
      profileId: member.profileId,
      relationship: member.relationship,
      role: member.role,
      isPrimary: member.isPrimary,
      canReceiveAlerts: member.canReceiveAlerts,
      canViewAdherence: member.canViewAdherence,
      createdAt: member.createdAt,
      updatedAt: member.updatedAt,
    );
  }
  const FamilyMemberModel({
    required super.id,
    required super.familyId,
    required super.userId,
    required super.profileId,
    required super.relationship,
    required super.role,
    required super.isPrimary,
    required super.canReceiveAlerts,
    required super.canViewAdherence,
    required super.createdAt,
    required super.updatedAt,
  });

  factory FamilyMemberModel.fromJson(Map<String, dynamic> json) {
    return FamilyMemberModel(
      id: json['id'] as String,
      familyId: json['family_id'] as String,
      userId: json['user_id'] as String,
      profileId: json['profile_id'] as String,
      relationship: json['relationship'] as String,
      role: json['role'] as String? ?? 'member',
      isPrimary: json['is_primary'] as bool? ?? false,
      canReceiveAlerts: json['can_receive_alerts'] as bool? ?? true,
      canViewAdherence: json['can_view_adherence'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'family_id': familyId,
      'user_id': userId,
      'profile_id': profileId,
      'relationship': relationship,
      'role': role,
      'is_primary': isPrimary,
      'can_receive_alerts': canReceiveAlerts,
      'can_view_adherence': canViewAdherence,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  FamilyMember toEntity() {
    return FamilyMember(
      id: id,
      familyId: familyId,
      userId: userId,
      profileId: profileId,
      relationship: relationship,
      role: role,
      isPrimary: isPrimary,
      canReceiveAlerts: canReceiveAlerts,
      canViewAdherence: canViewAdherence,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
