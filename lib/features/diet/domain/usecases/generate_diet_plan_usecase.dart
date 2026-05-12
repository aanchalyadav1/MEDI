import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/diet/domain/entities/diet_plan.dart';
import 'package:medipulse_ai/features/diet/domain/repositories/diet_repository.dart';

class GenerateDietPlanUseCase {

  GenerateDietPlanUseCase(this.repository);
  final DietRepository repository;

  Future<Either<ApiException, DietPlan>> call(
    String profileId,
    String goal,
    int dailyCalories,
    List<String> restrictions,
  ) {
    return repository.generatePersonalizedDietPlan(
      profileId,
      goal,
      dailyCalories,
      restrictions,
    );
  }
}
