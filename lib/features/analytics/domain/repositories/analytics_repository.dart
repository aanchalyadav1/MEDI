import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/analytics/domain/entities/analytics_report.dart';
import 'package:medipulse_ai/features/analytics/domain/entities/health_metric.dart';

abstract class AnalyticsRepository {
  // Health Metrics
  Future<Either<ApiException, HealthMetric>> recordMetric(HealthMetric metric);

  Future<Either<ApiException, HealthMetric>> getMetric(String metricId);

  Future<Either<ApiException, List<HealthMetric>>> getMetrics(
    String profileId, {
    String? metricType,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<ApiException, void>> deleteMetric(String metricId);

  // Analytics Reports
  Future<Either<ApiException, AnalyticsReport>> generateReport(
    String profileId,
    String reportType,
    DateTime startDate,
    DateTime endDate,
  );

  Future<Either<ApiException, AnalyticsReport>> getReport(String reportId);

  Future<Either<ApiException, List<AnalyticsReport>>> getReports(
    String profileId,
  );

  Future<Either<ApiException, void>> deleteReport(String reportId);

  // Dashboard Analytics
  Future<Either<ApiException, Map<String, dynamic>>> getDashboardSummary(
    String profileId,
  );

  Future<Either<ApiException, Map<String, dynamic>>> getMedicineAdherence(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  );

  Future<Either<ApiException, Map<String, dynamic>>> getExerciseStats(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  );

  Future<Either<ApiException, Map<String, dynamic>>> getDietStats(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  );

  Future<Either<ApiException, Map<String, dynamic>>> getHealthTrends(
    String profileId,
    String metricType,
    DateTime startDate,
    DateTime endDate,
  );

  // Export
  Future<Either<ApiException, String>> exportReport(
    String reportId,
    String format,
  );
}
