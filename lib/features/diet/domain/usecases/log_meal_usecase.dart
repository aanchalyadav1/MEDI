import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/diet/domain/entities/meal_log.dart';
import 'package:medipulse_ai/features/diet/domain/repositories/diet_repository.dart';

class LogMealUseCase {

  LogMealUseCase(this.repository);
  final DietRepository repository;

  Future<Either<ApiException, MealLog>> call(MealLog log) {
    return repository.logMeal(log);
  }
}
