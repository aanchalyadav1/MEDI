import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/exercise/domain/entities/exercise.dart';
import 'package:medipulse_ai/features/exercise/domain/repositories/exercise_repository.dart';

class GetExercisesUseCase {

  GetExercisesUseCase(this.repository);
  final ExerciseRepository repository;

  Future<Either<ApiException, List<Exercise>>> call({
    String? category,
    String? difficulty,
    String? muscleGroup,
  }) {
    return repository.getExercises(
      category: category,
      difficulty: difficulty,
      muscleGroup: muscleGroup,
    );
  }
}
