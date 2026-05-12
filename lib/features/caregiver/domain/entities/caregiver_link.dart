import 'package:equatable/equatable.dart';

class CaregiverLink extends Equatable {

  const CaregiverLink({
    required this.id,
    required this.patientProfileId,
    required this.caregiverUserId,
    required this.relationship,
    required this.permissionLevel,
    required this.status,
    this.startDate,
    this.endDate,
    required this.canViewMedicines,
    required this.canEditMedicines,
    required this.canViewAdherence,
    required this.canReceiveAlerts,
    required this.canManageReminders,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String patientProfileId;
  final String caregiverUserId;
  final String relationship;
  final String permissionLevel;
  final String status;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool canViewMedicines;
  final bool canEditMedicines;
  final bool canViewAdherence;
  final bool canReceiveAlerts;
  final bool canManageReminders;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        patientProfileId,
        caregiverUserId,
        relationship,
        permissionLevel,
        status,
        startDate,
        endDate,
        canViewMedicines,
        canEditMedicines,
        canViewAdherence,
        canReceiveAlerts,
        canManageReminders,
        notes,
        createdAt,
        updatedAt,
      ];

  bool get isPending => status == 'pending';
  bool get isActive => status == 'active';
  bool get isRejected => status == 'rejected';
  bool get isExpired => status == 'expired';
  bool get isCancelled => status == 'cancelled';
  bool get isFullAccess => permissionLevel == 'full';
  bool get isLimitedAccess => permissionLevel == 'limited';
  bool get isReadOnly => permissionLevel == 'read_only';
  bool get isPrimary => permissionLevel == 'primary';

  CaregiverLink copyWith({
    String? id,
    String? patientProfileId,
    String? caregiverUserId,
    String? relationship,
    String? permissionLevel,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
    bool? canViewMedicines,
    bool? canEditMedicines,
    bool? canViewAdherence,
    bool? canReceiveAlerts,
    bool? canManageReminders,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CaregiverLink(
      id: id ?? this.id,
      patientProfileId: patientProfileId ?? this.patientProfileId,
      caregiverUserId: caregiverUserId ?? this.caregiverUserId,
      relationship: relationship ?? this.relationship,
      permissionLevel: permissionLevel ?? this.permissionLevel,
      status: status ?? this.status,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      canViewMedicines: canViewMedicines ?? this.canViewMedicines,
      canEditMedicines: canEditMedicines ?? this.canEditMedicines,
      canViewAdherence: canViewAdherence ?? this.canViewAdherence,
      canReceiveAlerts: canReceiveAlerts ?? this.canReceiveAlerts,
      canManageReminders: canManageReminders ?? this.canManageReminders,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
