import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/exercise/domain/entities/exercise_plan.dart';
import 'package:medipulse_ai/features/exercise/domain/repositories/exercise_repository.dart';

class GeneratePersonalizedPlanUseCase {

  GeneratePersonalizedPlanUseCase(this.repository);
  final ExerciseRepository repository;

  Future<Either<ApiException, ExercisePlan>> call(
    String profileId,
    String goal,
    String difficulty,
    int weeklyFrequency,
  ) {
    return repository.generatePersonalizedPlan(
      profileId,
      goal,
      difficulty,
      weeklyFrequency,
    );
  }
}
