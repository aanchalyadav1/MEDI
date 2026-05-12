import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/diet/domain/entities/meal.dart';
import 'package:medipulse_ai/features/diet/domain/repositories/diet_repository.dart';

class GetMealsUseCase {

  GetMealsUseCase(this.repository);
  final DietRepository repository;

  Future<Either<ApiException, List<Meal>>> call({
    String? type,
    List<String>? tags,
    List<String>? excludeAllergens,
  }) {
    return repository.getMeals(
      type: type,
      tags: tags,
      excludeAllergens: excludeAllergens,
    );
  }
}
