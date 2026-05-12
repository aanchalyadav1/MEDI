import 'package:equatable/equatable.dart';

class EmergencyContact extends Equatable {

  const EmergencyContact({
    required this.id,
    required this.profileId,
    required this.name,
    required this.relationship,
    required this.phoneNumber,
    this.email,
    required this.isPrimary,
    required this.priority,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String name;
  final String relationship;
  final String phoneNumber;
  final String? email;
  final bool isPrimary;
  final int priority;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        name,
        relationship,
        phoneNumber,
        email,
        isPrimary,
        priority,
        createdAt,
        updatedAt,
  ];

  bool get isFamily => relationship == 'family';
  bool get isFriend => relationship == 'friend';
  bool get isDoctor => relationship == 'doctor';
  bool get isNeighbor => relationship == 'neighbor';
  bool get isHighPriority => priority <= 2;

  EmergencyContact copyWith({
    String? id,
    String? profileId,
    String? name,
    String? relationship,
    String? phoneNumber,
    String? email,
    bool? isPrimary,
    int? priority,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EmergencyContact(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      name: name ?? this.name,
      relationship: relationship ?? this.relationship,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      isPrimary: isPrimary ?? this.isPrimary,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
