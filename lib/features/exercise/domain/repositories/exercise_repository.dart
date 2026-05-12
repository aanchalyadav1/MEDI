import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/exercise/domain/entities/exercise.dart';
import 'package:medipulse_ai/features/exercise/domain/entities/exercise_plan.dart';
import 'package:medipulse_ai/features/exercise/domain/entities/exercise_session.dart';

abstract class ExerciseRepository {
  // Exercises
  Future<Either<ApiException, List<Exercise>>> getExercises({
    String? category,
    String? difficulty,
    String? muscleGroup,
  });

  Future<Either<ApiException, Exercise>> getExercise(String exerciseId);

  Future<Either<ApiException, List<Exercise>>> getRecommendedExercises(
    String profileId,
  );

  // Exercise Plans
  Future<Either<ApiException, ExercisePlan>> createPlan(ExercisePlan plan);

  Future<Either<ApiException, ExercisePlan>> updatePlan(ExercisePlan plan);

  Future<Either<ApiException, ExercisePlan>> getPlan(String planId);

  Future<Either<ApiException, List<ExercisePlan>>> getPlans(String profileId);

  Future<Either<ApiException, void>> deletePlan(String planId);

  Future<Either<ApiException, ExercisePlan>> activatePlan(String planId);

  Future<Either<ApiException, ExercisePlan>> deactivatePlan(String planId);

  // Exercise Sessions
  Future<Either<ApiException, ExerciseSession>> scheduleSession(
    ExerciseSession session,
  );

  Future<Either<ApiException, ExerciseSession>> startSession(String sessionId);

  Future<Either<ApiException, ExerciseSession>> completeSession(
    String sessionId,
    int durationMinutes,
    int caloriesBurned,
    int? intensityRating,
    int? satisfactionRating,
    String? notes,
  );

  Future<Either<ApiException, ExerciseSession>> skipSession(String sessionId);

  Future<Either<ApiException, List<ExerciseSession>>> getSessions(
    String profileId, {
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<ApiException, List<ExerciseSession>>> getUpcomingSessions(
    String profileId,
  );

  Future<Either<ApiException, List<ExerciseSession>>> getSessionHistory(
    String profileId,
  );

  // Recommendations
  Future<Either<ApiException, ExercisePlan>> generatePersonalizedPlan(
    String profileId,
    String goal,
    String difficulty,
    int weeklyFrequency,
  );

  Future<Either<ApiException, List<Exercise>>> getExercisesByGoal(
    String goal,
    String difficulty,
  );

  // Analytics
  Future<Either<ApiException, Map<String, dynamic>>> getExerciseStats(
    String profileId,
  );

  Future<Either<ApiException, Map<String, dynamic>>> getWeeklyProgress(
    String profileId,
  );
}
