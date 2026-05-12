import 'package:equatable/equatable.dart';

class EmergencyAlert extends Equatable {

  const EmergencyAlert({
    required this.id,
    required this.profileId,
    required this.alertType,
    required this.severity,
    required this.description,
    this.latitude,
    this.longitude,
    this.locationAddress,
    required this.status,
    required this.triggeredAt,
    this.resolvedAt,
    required this.notifiedContacts,
    this.additionalInfo,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String alertType;
  final String severity;
  final String description;
  final double? latitude;
  final double? longitude;
  final String? locationAddress;
  final String status;
  final DateTime triggeredAt;
  final DateTime? resolvedAt;
  final List<String> notifiedContacts;
  final Map<String, dynamic>? additionalInfo;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        alertType,
        severity,
        description,
        latitude,
        longitude,
        locationAddress,
        status,
        triggeredAt,
        resolvedAt,
        notifiedContacts,
        additionalInfo,
        createdAt,
        updatedAt,
  ];

  bool get isMedical => alertType == 'medical';
  bool get isFall => alertType == 'fall';
  bool get isSOS => alertType == 'sos';
  bool get isMedication => alertType == 'medication';
  bool get isLow => severity == 'low';
  bool get isMedium => severity == 'medium';
  bool get isHigh => severity == 'high';
  bool get isCritical => severity == 'critical';
  bool get isActive => status == 'active';
  bool get isResolved => status == 'resolved';
  bool get isCancelled => status == 'cancelled';
  bool get hasLocation => latitude != null && longitude != null;
  bool get isResolvedRecently {
    if (resolvedAt == null) return false;
    final hoursSinceResolution = DateTime.now().difference(resolvedAt!).inHours;
    return hoursSinceResolution < 24;
  }

  EmergencyAlert copyWith({
    String? id,
    String? profileId,
    String? alertType,
    String? severity,
    String? description,
    double? latitude,
    double? longitude,
    String? locationAddress,
    String? status,
    DateTime? triggeredAt,
    DateTime? resolvedAt,
    List<String>? notifiedContacts,
    Map<String, dynamic>? additionalInfo,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EmergencyAlert(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      alertType: alertType ?? this.alertType,
      severity: severity ?? this.severity,
      description: description ?? this.description,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationAddress: locationAddress ?? this.locationAddress,
      status: status ?? this.status,
      triggeredAt: triggeredAt ?? this.triggeredAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      notifiedContacts: notifiedContacts ?? this.notifiedContacts,
      additionalInfo: additionalInfo ?? this.additionalInfo,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
