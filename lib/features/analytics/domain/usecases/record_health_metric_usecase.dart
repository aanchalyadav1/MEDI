import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/analytics/domain/entities/health_metric.dart';
import 'package:medipulse_ai/features/analytics/domain/repositories/analytics_repository.dart';

class RecordHealthMetricUseCase {

  RecordHealthMetricUseCase(this.repository);
  final AnalyticsRepository repository;

  Future<Either<ApiException, HealthMetric>> call(HealthMetric metric) {
    return repository.recordMetric(metric);
  }
}
