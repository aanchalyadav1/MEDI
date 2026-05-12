import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/adherence/domain/entities/adherence_summary.dart';
import 'package:medipulse_ai/features/adherence/domain/repositories/adherence_repository.dart';

class GetAdherenceSummaryUseCase {

  GetAdherenceSummaryUseCase(this.repository);
  final AdherenceRepository repository;

  Future<Either<ApiException, AdherenceSummary>> call(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  ) {
    return repository.getAdherenceSummary(profileId, startDate, endDate);
  }
}

class GetWeeklyAdherenceUseCase {

  GetWeeklyAdherenceUseCase(this.repository);
  final AdherenceRepository repository;

  Future<Either<ApiException, AdherenceSummary>> call(String profileId) {
    return repository.getWeeklyAdherence(profileId);
  }
}

class GetMonthlyAdherenceUseCase {

  GetMonthlyAdherenceUseCase(this.repository);
  final AdherenceRepository repository;

  Future<Either<ApiException, AdherenceSummary>> call(String profileId) {
    return repository.getMonthlyAdherence(profileId);
  }
}
