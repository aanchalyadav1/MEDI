import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/analytics/data/models/health_metric_model.dart';

abstract class AnalyticsLocalDataSource {
  Future<void> cacheMetric(HealthMetricModel metric);
  Future<HealthMetricModel?> getCachedMetric(String metricId);
  Future<void> cacheMetrics(List<HealthMetricModel> metrics);
  Future<List<HealthMetricModel>> getCachedMetrics(String profileId);
  Future<void> clearCachedMetric(String metricId);
  Future<void> clearAllCachedMetrics(String profileId);
}

class AnalyticsLocalDataSourceImpl implements AnalyticsLocalDataSource {

  AnalyticsLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _analyticsBoxName = 'analytics_cache';
  static const String _metricPrefix = 'health_metric_';
  static const String _profileMetricsPrefix = 'profile_metrics_';

  @override
  Future<void> cacheMetric(HealthMetricModel metric) async {
    try {
      final box = await hive.openBox(_analyticsBoxName);
      await box.put('$_metricPrefix${metric.id}', metric.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<HealthMetricModel?> getCachedMetric(String metricId) async {
    try {
      final box = await hive.openBox(_analyticsBoxName);
      final metricData = box.get('$_metricPrefix$metricId');
      if (metricData == null) return null;
      return HealthMetricModel.fromJson(metricData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheMetrics(List<HealthMetricModel> metrics) async {
    try {
      final box = await hive.openBox(_analyticsBoxName);
      final profileId = metrics.first.profileId;
      final metricIds = metrics.map((m) => m.id).toList();
      await box.put('$_profileMetricsPrefix$profileId', metricIds);
      
      for (final metric in metrics) {
        await cacheMetric(metric);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<HealthMetricModel>> getCachedMetrics(String profileId) async {
    try {
      final box = await hive.openBox(_analyticsBoxName);
      final metricIds = box.get('$_profileMetricsPrefix$profileId') as List?;
      if (metricIds == null) return [];
      
      final metrics = <HealthMetricModel>[];
      for (final metricId in metricIds) {
        final metric = await getCachedMetric(metricId as String);
        if (metric != null) {
          metrics.add(metric);
        }
      }
      return metrics;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedMetric(String metricId) async {
    try {
      final box = await hive.openBox(_analyticsBoxName);
      await box.delete('$_metricPrefix$metricId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedMetrics(String profileId) async {
    try {
      final box = await hive.openBox(_analyticsBoxName);
      final metricIds = box.get('$_profileMetricsPrefix$profileId') as List?;
      if (metricIds != null) {
        for (final metricId in metricIds) {
          await box.delete('$_metricPrefix$metricId');
        }
        await box.delete('$_profileMetricsPrefix$profileId');
      }
    } catch (e) {
      rethrow;
    }
  }
}
