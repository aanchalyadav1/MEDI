import 'package:medipulse_ai/features/emergency/domain/entities/emergency_contact.dart';

class EmergencyContactModel extends EmergencyContact {

  factory EmergencyContactModel.fromEntity(EmergencyContact contact) {
    return EmergencyContactModel(
      id: contact.id,
      profileId: contact.profileId,
      name: contact.name,
      relationship: contact.relationship,
      phoneNumber: contact.phoneNumber,
      email: contact.email,
      isPrimary: contact.isPrimary,
      priority: contact.priority,
      createdAt: contact.createdAt,
      updatedAt: contact.updatedAt,
    );
  }
  const EmergencyContactModel({
    required super.id,
    required super.profileId,
    required super.name,
    required super.relationship,
    required super.phoneNumber,
    super.email,
    required super.isPrimary,
    required super.priority,
    required super.createdAt,
    required super.updatedAt,
  });

  factory EmergencyContactModel.fromJson(Map<String, dynamic> json) {
    return EmergencyContactModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      name: json['name'] as String,
      relationship: json['relationship'] as String,
      phoneNumber: json['phone_number'] as String,
      email: json['email'] as String?,
      isPrimary: json['is_primary'] as bool? ?? false,
      priority: json['priority'] as int? ?? 3,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'name': name,
      'relationship': relationship,
      'phone_number': phoneNumber,
      'email': email,
      'is_primary': isPrimary,
      'priority': priority,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  EmergencyContact toEntity() {
    return EmergencyContact(
      id: id,
      profileId: profileId,
      name: name,
      relationship: relationship,
      phoneNumber: phoneNumber,
      email: email,
      isPrimary: isPrimary,
      priority: priority,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
