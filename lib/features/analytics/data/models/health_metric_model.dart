import 'package:medipulse_ai/features/analytics/domain/entities/health_metric.dart';

class HealthMetricModel extends HealthMetric {

  factory HealthMetricModel.fromEntity(HealthMetric metric) {
    return HealthMetricModel(
      id: metric.id,
      profileId: metric.profileId,
      metricType: metric.metricType,
      value: metric.value,
      unit: metric.unit,
      recordedAt: metric.recordedAt,
      metadata: metric.metadata,
      createdAt: metric.createdAt,
      updatedAt: metric.updatedAt,
    );
  }
  const HealthMetricModel({
    required super.id,
    required super.profileId,
    required super.metricType,
    required super.value,
    required super.unit,
    required super.recordedAt,
    super.metadata,
    required super.createdAt,
    required super.updatedAt,
  });

  factory HealthMetricModel.fromJson(Map<String, dynamic> json) {
    return HealthMetricModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      metricType: json['metric_type'] as String,
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
      recordedAt: DateTime.parse(json['recorded_at'] as String),
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'metric_type': metricType,
      'value': value,
      'unit': unit,
      'recorded_at': recordedAt.toIso8601String(),
      'metadata': metadata,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  HealthMetric toEntity() {
    return HealthMetric(
      id: id,
      profileId: profileId,
      metricType: metricType,
      value: value,
      unit: unit,
      recordedAt: recordedAt,
      metadata: metadata,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
