import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/exercise/domain/entities/exercise_session.dart';
import 'package:medipulse_ai/features/exercise/domain/repositories/exercise_repository.dart';

class ScheduleExerciseSessionUseCase {

  ScheduleExerciseSessionUseCase(this.repository);
  final ExerciseRepository repository;

  Future<Either<ApiException, ExerciseSession>> call(ExerciseSession session) {
    return repository.scheduleSession(session);
  }
}
