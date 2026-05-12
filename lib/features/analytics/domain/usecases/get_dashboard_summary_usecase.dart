import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/analytics/domain/repositories/analytics_repository.dart';

class GetDashboardSummaryUseCase {

  GetDashboardSummaryUseCase(this.repository);
  final AnalyticsRepository repository;

  Future<Either<ApiException, Map<String, dynamic>>> call(String profileId) {
    return repository.getDashboardSummary(profileId);
  }
}
