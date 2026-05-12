import 'package:equatable/equatable.dart';

class EmergencyContact extends Equatable {

  const EmergencyContact({
    required this.id,
    required this.profileId,
    required this.contactName,
    required this.relationship,
    required this.phone,
    this.alternatePhone,
    this.email,
    this.address,
    required this.isPrimary,
    required this.priority,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String contactName;
  final String relationship;
  final String phone;
  final String? alternatePhone;
  final String? email;
  final String? address;
  final bool isPrimary;
  final int priority;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        contactName,
        relationship,
        phone,
        alternatePhone,
        email,
        address,
        isPrimary,
        priority,
        createdAt,
        updatedAt,
  ];

  EmergencyContact copyWith({
    String? id,
    String? profileId,
    String? contactName,
    String? relationship,
    String? phone,
    String? alternatePhone,
    String? email,
    String? address,
    bool? isPrimary,
    int? priority,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EmergencyContact(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      contactName: contactName ?? this.contactName,
      relationship: relationship ?? this.relationship,
      phone: phone ?? this.phone,
      alternatePhone: alternatePhone ?? this.alternatePhone,
      email: email ?? this.email,
      address: address ?? this.address,
      isPrimary: isPrimary ?? this.isPrimary,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
