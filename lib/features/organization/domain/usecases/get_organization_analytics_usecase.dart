import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/organization/domain/repositories/organization_repository.dart';

class GetOrganizationAnalyticsUseCase {

  GetOrganizationAnalyticsUseCase(this.repository);
  final OrganizationRepository repository;

  Future<Either<ApiException, Map<String, dynamic>>> call(String orgId) {
    return repository.getOrganizationAnalytics(orgId);
  }
}

class GetPatientStatsUseCase {

  GetPatientStatsUseCase(this.repository);
  final OrganizationRepository repository;

  Future<Either<ApiException, Map<String, dynamic>>> call(String orgId) {
    return repository.getPatientStats(orgId);
  }
}

class GetStaffStatsUseCase {

  GetStaffStatsUseCase(this.repository);
  final OrganizationRepository repository;

  Future<Either<ApiException, Map<String, dynamic>>> call(String orgId) {
    return repository.getStaffStats(orgId);
  }
}
