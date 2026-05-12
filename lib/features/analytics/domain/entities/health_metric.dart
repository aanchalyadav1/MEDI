import 'package:equatable/equatable.dart';

class HealthMetric extends Equatable {

  const HealthMetric({
    required this.id,
    required this.profileId,
    required this.metricType,
    required this.value,
    required this.unit,
    required this.recordedAt,
    this.metadata,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String metricType;
  final double value;
  final String unit;
  final DateTime recordedAt;
  final Map<String, dynamic>? metadata;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        metricType,
        value,
        unit,
        recordedAt,
        metadata,
        createdAt,
        updatedAt,
  ];

  bool get isWeight => metricType == 'weight';
  bool get isBloodPressure => metricType == 'blood_pressure';
  bool get isHeartRate => metricType == 'heart_rate';
  bool get isBloodSugar => metricType == 'blood_sugar';
  bool get isTemperature => metricType == 'temperature';
  bool get isSteps => metricType == 'steps';
  bool get isSleep => metricType == 'sleep';

  HealthMetric copyWith({
    String? id,
    String? profileId,
    String? metricType,
    double? value,
    String? unit,
    DateTime? recordedAt,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HealthMetric(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      metricType: metricType ?? this.metricType,
      value: value ?? this.value,
      unit: unit ?? this.unit,
      recordedAt: recordedAt ?? this.recordedAt,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
