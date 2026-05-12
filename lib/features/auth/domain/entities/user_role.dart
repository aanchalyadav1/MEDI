import 'package:equatable/equatable.dart';

class UserRole extends Equatable {

  const UserRole({
    required this.id,
    required this.name,
    required this.description,
    required this.permissions,
    required this.createdAt,
  });
  final String id;
  final String name;
  final String description;
  final List<String> permissions;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, name, description, permissions, createdAt];

  UserRole copyWith({
    String? id,
    String? name,
    String? description,
    List<String>? permissions,
    DateTime? createdAt,
  }) {
    return UserRole(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      permissions: permissions ?? this.permissions,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  static const patient = UserRole(
    id: 'patient',
    name: 'Patient',
    description: 'Can manage own profiles and medicines',
    permissions: [
      'read_own_profile',
      'update_own_profile',
      'create_own_medicine',
      'read_own_medicine',
      'update_own_medicine',
      'delete_own_medicine',
      'record_own_intake',
      'read_own_adherence',
    ],
    createdAt: null,
  );

  static const caregiver = UserRole(
    id: 'caregiver',
    name: 'Caregiver',
    description: 'Can manage linked patients with permissions',
    permissions: [
      'read_linked_profiles',
      'update_linked_profiles',
      'create_linked_medicine',
      'read_linked_medicine',
      'update_linked_medicine',
      'delete_linked_medicine',
      'record_linked_intake',
      'read_linked_adherence',
      'send_caregiver_request',
      'accept_caregiver_request',
    ],
    createdAt: null,
  );

  static const familyMember = UserRole(
    id: 'family_member',
    name: 'Family Member',
    description: 'Can view family member profiles with limited access',
    permissions: [
      'read_family_profiles',
      'read_family_medicine',
      'read_family_adherence',
      'receive_family_alerts',
    ],
    createdAt: null,
  );

  static const doctor = UserRole(
    id: 'doctor',
    name: 'Doctor',
    description: 'Can manage patients within organization',
    permissions: [
      'read_org_profiles',
      'update_org_profiles',
      'create_org_medicine',
      'read_org_medicine',
      'update_org_medicine',
      'delete_org_medicine',
      'read_org_adherence',
      'prescribe_medicine',
      'view_org_analytics',
    ],
    createdAt: null,
  );

  static const nurse = UserRole(
    id: 'nurse',
    name: 'Nurse',
    description: 'Can assist patients within organization',
    permissions: [
      'read_org_profiles',
      'update_org_profiles',
      'read_org_medicine',
      'record_org_intake',
      'read_org_adherence',
      'view_org_analytics',
    ],
    createdAt: null,
  );

  static const organizationAdmin = UserRole(
    id: 'organization_admin',
    name: 'Organization Admin',
    description: 'Full access to organization management',
    permissions: [
      'manage_organization',
      'manage_org_staff',
      'assign_org_patients',
      'read_org_profiles',
      'update_org_profiles',
      'create_org_medicine',
      'read_org_medicine',
      'update_org_medicine',
      'delete_org_medicine',
      'read_org_adherence',
      'view_org_analytics',
      'manage_org_settings',
    ],
    createdAt: null,
  );

  static List<UserRole> getAllRoles() => [
        patient,
        caregiver,
        familyMember,
        doctor,
        nurse,
        organizationAdmin,
      ];

  static UserRole? getRoleById(String id) {
    try {
      return getAllRoles().firstWhere((role) => role.id == id);
    } catch (e) {
      return null;
    }
  }
}
