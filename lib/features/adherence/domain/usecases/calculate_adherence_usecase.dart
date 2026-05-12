import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/adherence/domain/entities/adherence_record.dart';
import 'package:medipulse_ai/features/adherence/domain/repositories/adherence_repository.dart';

class CalculateAdherenceUseCase {

  CalculateAdherenceUseCase(this.repository);
  final AdherenceRepository repository;

  Future<Either<ApiException, AdherenceRecord>> call(
    String profileId,
    DateTime date,
  ) {
    return repository.calculateAdherence(profileId, date);
  }
}
