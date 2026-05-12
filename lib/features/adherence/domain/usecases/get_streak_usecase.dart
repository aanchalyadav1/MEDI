import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/adherence/domain/entities/streak.dart';
import 'package:medipulse_ai/features/adherence/domain/repositories/adherence_repository.dart';

class GetCurrentStreakUseCase {

  GetCurrentStreakUseCase(this.repository);
  final AdherenceRepository repository;

  Future<Either<ApiException, Streak>> call(String profileId) {
    return repository.getCurrentStreak(profileId);
  }
}

class GetLongestStreakUseCase {

  GetLongestStreakUseCase(this.repository);
  final AdherenceRepository repository;

  Future<Either<ApiException, Streak>> call(String profileId) {
    return repository.getLongestStreak(profileId);
  }
}
