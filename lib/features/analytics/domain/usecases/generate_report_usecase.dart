import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/analytics/domain/entities/analytics_report.dart';
import 'package:medipulse_ai/features/analytics/domain/repositories/analytics_repository.dart';

class GenerateReportUseCase {

  GenerateReportUseCase(this.repository);
  final AnalyticsRepository repository;

  Future<Either<ApiException, AnalyticsReport>> call(
    String profileId,
    String reportType,
    DateTime startDate,
    DateTime endDate,
  ) {
    return repository.generateReport(profileId, reportType, startDate, endDate);
  }
}
