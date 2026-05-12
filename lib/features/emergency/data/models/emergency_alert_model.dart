import 'package:medipulse_ai/features/emergency/domain/entities/emergency_alert.dart';

class EmergencyAlertModel extends EmergencyAlert {

  factory EmergencyAlertModel.fromEntity(EmergencyAlert alert) {
    return EmergencyAlertModel(
      id: alert.id,
      profileId: alert.profileId,
      alertType: alert.alertType,
      severity: alert.severity,
      description: alert.description,
      latitude: alert.latitude,
      longitude: alert.longitude,
      locationAddress: alert.locationAddress,
      status: alert.status,
      triggeredAt: alert.triggeredAt,
      resolvedAt: alert.resolvedAt,
      notifiedContacts: alert.notifiedContacts,
      additionalInfo: alert.additionalInfo,
      createdAt: alert.createdAt,
      updatedAt: alert.updatedAt,
    );
  }
  const EmergencyAlertModel({
    required super.id,
    required super.profileId,
    required super.alertType,
    required super.severity,
    required super.description,
    super.latitude,
    super.longitude,
    super.locationAddress,
    required super.status,
    required super.triggeredAt,
    super.resolvedAt,
    required super.notifiedContacts,
    super.additionalInfo,
    required super.createdAt,
    required super.updatedAt,
  });

  factory EmergencyAlertModel.fromJson(Map<String, dynamic> json) {
    return EmergencyAlertModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      alertType: json['alert_type'] as String,
      severity: json['severity'] as String,
      description: json['description'] as String,
      latitude: json['latitude'] as double?,
      longitude: json['longitude'] as double?,
      locationAddress: json['location_address'] as String?,
      status: json['status'] as String,
      triggeredAt: DateTime.parse(json['triggered_at'] as String),
      resolvedAt: json['resolved_at'] != null
          ? DateTime.parse(json['resolved_at'] as String)
          : null,
      notifiedContacts: (json['notified_contacts'] as List).cast<String>(),
      additionalInfo: json['additional_info'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'alert_type': alertType,
      'severity': severity,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'location_address': locationAddress,
      'status': status,
      'triggered_at': triggeredAt.toIso8601String(),
      'resolved_at': resolvedAt?.toIso8601String(),
      'notified_contacts': notifiedContacts,
      'additional_info': additionalInfo,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  EmergencyAlert toEntity() {
    return EmergencyAlert(
      id: id,
      profileId: profileId,
      alertType: alertType,
      severity: severity,
      description: description,
      latitude: latitude,
      longitude: longitude,
      locationAddress: locationAddress,
      status: status,
      triggeredAt: triggeredAt,
      resolvedAt: resolvedAt,
      notifiedContacts: notifiedContacts,
      additionalInfo: additionalInfo,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
