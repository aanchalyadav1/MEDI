import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/adherence/domain/repositories/adherence_repository.dart';

class GetAdherenceInsightsUseCase {

  GetAdherenceInsightsUseCase(this.repository);
  final AdherenceRepository repository;

  Future<Either<ApiException, Map<String, dynamic>>> call(String profileId) {
    return repository.getAdherenceInsights(profileId);
  }
}
