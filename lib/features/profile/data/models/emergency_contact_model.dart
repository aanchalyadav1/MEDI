import 'package:medipulse_ai/features/profile/domain/entities/emergency_contact.dart';

class EmergencyContactModel extends EmergencyContact {

  factory EmergencyContactModel.fromEntity(EmergencyContact contact) {
    return EmergencyContactModel(
      id: contact.id,
      profileId: contact.profileId,
      contactName: contact.contactName,
      relationship: contact.relationship,
      phone: contact.phone,
      alternatePhone: contact.alternatePhone,
      email: contact.email,
      address: contact.address,
      isPrimary: contact.isPrimary,
      priority: contact.priority,
      createdAt: contact.createdAt,
      updatedAt: contact.updatedAt,
    );
  }
  const EmergencyContactModel({
    required super.id,
    required super.profileId,
    required super.contactName,
    required super.relationship,
    required super.phone,
    super.alternatePhone,
    super.email,
    super.address,
    required super.isPrimary,
    required super.priority,
    required super.createdAt,
    required super.updatedAt,
  });

  factory EmergencyContactModel.fromJson(Map<String, dynamic> json) {
    return EmergencyContactModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      contactName: json['contact_name'] as String,
      relationship: json['relationship'] as String,
      phone: json['phone'] as String,
      alternatePhone: json['alternate_phone'] as String?,
      email: json['email'] as String?,
      address: json['address'] as String?,
      isPrimary: json['is_primary'] as bool? ?? false,
      priority: json['priority'] as int? ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'contact_name': contactName,
      'relationship': relationship,
      'phone': phone,
      'alternate_phone': alternatePhone,
      'email': email,
      'address': address,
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
      contactName: contactName,
      relationship: relationship,
      phone: phone,
      alternatePhone: alternatePhone,
      email: email,
      address: address,
      isPrimary: isPrimary,
      priority: priority,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
