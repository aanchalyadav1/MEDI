import 'package:medipulse_ai/features/caregiver/domain/entities/caregiver_link.dart';

class CaregiverLinkModel extends CaregiverLink {

  factory CaregiverLinkModel.fromEntity(CaregiverLink link) {
    return CaregiverLinkModel(
      id: link.id,
      patientProfileId: link.patientProfileId,
      caregiverUserId: link.caregiverUserId,
      relationship: link.relationship,
      permissionLevel: link.permissionLevel,
      status: link.status,
      startDate: link.startDate,
      endDate: link.endDate,
      canViewMedicines: link.canViewMedicines,
      canEditMedicines: link.canEditMedicines,
      canViewAdherence: link.canViewAdherence,
      canReceiveAlerts: link.canReceiveAlerts,
      canManageReminders: link.canManageReminders,
      notes: link.notes,
      createdAt: link.createdAt,
      updatedAt: link.updatedAt,
    );
  }
  const CaregiverLinkModel({
    required super.id,
    required super.patientProfileId,
    required super.caregiverUserId,
    required super.relationship,
    required super.permissionLevel,
    required super.status,
    super.startDate,
    super.endDate,
    required super.canViewMedicines,
    required super.canEditMedicines,
    required super.canViewAdherence,
    required super.canReceiveAlerts,
    required super.canManageReminders,
    super.notes,
    required super.createdAt,
    required super.updatedAt,
  });

  factory CaregiverLinkModel.fromJson(Map<String, dynamic> json) {
    return CaregiverLinkModel(
      id: json['id'] as String,
      patientProfileId: json['patient_profile_id'] as String,
      caregiverUserId: json['caregiver_user_id'] as String,
      relationship: json['relationship'] as String,
      permissionLevel: json['permission_level'] as String,
      status: json['status'] as String? ?? 'pending',
      startDate: json['start_date'] != null
          ? DateTime.parse(json['start_date'] as String)
          : null,
      endDate: json['end_date'] != null
          ? DateTime.parse(json['end_date'] as String)
          : null,
      canViewMedicines: json['can_view_medicines'] as bool? ?? true,
      canEditMedicines: json['can_edit_medicines'] as bool? ?? false,
      canViewAdherence: json['can_view_adherence'] as bool? ?? true,
      canReceiveAlerts: json['can_receive_alerts'] as bool? ?? true,
      canManageReminders: json['can_manage_reminders'] as bool? ?? false,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patient_profile_id': patientProfileId,
      'caregiver_user_id': caregiverUserId,
      'relationship': relationship,
      'permission_level': permissionLevel,
      'status': status,
      'start_date': startDate?.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'can_view_medicines': canViewMedicines,
      'can_edit_medicines': canEditMedicines,
      'can_view_adherence': canViewAdherence,
      'can_receive_alerts': canReceiveAlerts,
      'can_manage_reminders': canManageReminders,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  CaregiverLink toEntity() {
    return CaregiverLink(
      id: id,
      patientProfileId: patientProfileId,
      caregiverUserId: caregiverUserId,
      relationship: relationship,
      permissionLevel: permissionLevel,
      status: status,
      startDate: startDate,
      endDate: endDate,
      canViewMedicines: canViewMedicines,
      canEditMedicines: canEditMedicines,
      canViewAdherence: canViewAdherence,
      canReceiveAlerts: canReceiveAlerts,
      canManageReminders: canManageReminders,
      notes: notes,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
