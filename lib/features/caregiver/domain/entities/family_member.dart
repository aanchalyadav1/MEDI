import 'package:equatable/equatable.dart';

class FamilyMember extends Equatable {

  const FamilyMember({
    required this.id,
    required this.familyId,
    required this.userId,
    required this.profileId,
    required this.relationship,
    required this.role,
    required this.isPrimary,
    required this.canReceiveAlerts,
    required this.canViewAdherence,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String familyId;
  final String userId;
  final String profileId;
  final String relationship;
  final String role;
  final bool isPrimary;
  final bool canReceiveAlerts;
  final bool canViewAdherence;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        familyId,
        userId,
        profileId,
        relationship,
        role,
        isPrimary,
        canReceiveAlerts,
        canViewAdherence,
        createdAt,
        updatedAt,
  ];

  bool get isParent => role == 'parent';
  bool get isSpouse => role == 'spouse';
  bool get isChild => role == 'child';
  bool get isSibling => role == 'sibling';
  bool get isOther => role == 'other';
  bool get isAdmin => role == 'admin';

  FamilyMember copyWith({
    String? id,
    String? familyId,
    String? userId,
    String? profileId,
    String? relationship,
    String? role,
    bool? isPrimary,
    bool? canReceiveAlerts,
    bool? canViewAdherence,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FamilyMember(
      id: id ?? this.id,
      familyId: familyId ?? this.familyId,
      userId: userId ?? this.userId,
      profileId: profileId ?? this.profileId,
      relationship: relationship ?? this.relationship,
      role: role ?? this.role,
      isPrimary: isPrimary ?? this.isPrimary,
      canReceiveAlerts: canReceiveAlerts ?? this.canReceiveAlerts,
      canViewAdherence: canViewAdherence ?? this.canViewAdherence,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
