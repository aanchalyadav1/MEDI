import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/exercise/data/datasources/exercise_local_datasource.dart';
import 'package:medipulse_ai/features/exercise/data/datasources/exercise_remote_datasource.dart';
import 'package:medipulse_ai/features/exercise/data/models/exercise_model.dart';
import 'package:medipulse_ai/features/exercise/data/models/exercise_plan_model.dart';
import 'package:medipulse_ai/features/exercise/data/models/exercise_session_model.dart';
import 'package:medipulse_ai/features/exercise/domain/entities/exercise.dart';
import 'package:medipulse_ai/features/exercise/domain/entities/exercise_plan.dart';
import 'package:medipulse_ai/features/exercise/domain/entities/exercise_session.dart';
import 'package:medipulse_ai/features/exercise/domain/repositories/exercise_repository.dart';

class ExerciseRepositoryImpl implements ExerciseRepository {

  ExerciseRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final ExerciseRemoteDataSource remoteDataSource;
  final ExerciseLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, List<Exercise>>> getExercises({
    String? category,
    String? difficulty,
    String? muscleGroup,
  }) async {
    try {
      final exercises = await remoteDataSource.getExercises(
        category: category,
        difficulty: difficulty,
        muscleGroup: muscleGroup,
      );
      await localDataSource.cacheExercises(exercises);
      return Right(exercises.map((e) => e.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Exercise>> getExercise(String exerciseId) async {
    try {
      final cachedExercise = await localDataSource.getCachedExercise(exerciseId);
      if (cachedExercise != null) {
        return Right(cachedExercise.toEntity());
      }

      final exercise = await remoteDataSource.getExercise(exerciseId);
      await localDataSource.cacheExercise(exercise);
      return Right(exercise.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Exercise>>> getRecommendedExercises(
    String profileId,
  ) async {
    try {
      final exercises = await remoteDataSource.getRecommendedExercises(profileId);
      return Right(exercises.map((e) => e.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ExercisePlan>> createPlan(ExercisePlan plan) async {
    try {
      final planModel = ExercisePlanModel.fromEntity(plan);
      final createdPlan = await remoteDataSource.createPlan(planModel);
      await localDataSource.cachePlan(createdPlan);
      return Right(createdPlan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ExercisePlan>> updatePlan(ExercisePlan plan) async {
    try {
      final planModel = ExercisePlanModel.fromEntity(plan);
      final updatedPlan = await remoteDataSource.updatePlan(planModel);
      await localDataSource.cachePlan(updatedPlan);
      return Right(updatedPlan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ExercisePlan>> getPlan(String planId) async {
    try {
      final cachedPlan = await localDataSource.getCachedPlan(planId);
      if (cachedPlan != null) {
        return Right(cachedPlan.toEntity());
      }

      final plan = await remoteDataSource.getPlan(planId);
      await localDataSource.cachePlan(plan);
      return Right(plan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<ExercisePlan>>> getPlans(String profileId) async {
    try {
      final plans = await remoteDataSource.getPlans(profileId);
      await localDataSource.cachePlans(plans);
      return Right(plans.map((p) => p.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deletePlan(String planId) async {
    try {
      await remoteDataSource.deletePlan(planId);
      await localDataSource.clearCachedPlan(planId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ExercisePlan>> activatePlan(String planId) async {
    try {
      final plan = await remoteDataSource.activatePlan(planId);
      await localDataSource.cachePlan(plan);
      return Right(plan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ExercisePlan>> deactivatePlan(String planId) async {
    try {
      final plan = await remoteDataSource.deactivatePlan(planId);
      await localDataSource.cachePlan(plan);
      return Right(plan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ExerciseSession>> scheduleSession(
    ExerciseSession session,
  ) async {
    try {
      final sessionModel = ExerciseSessionModel.fromEntity(session);
      final scheduledSession = await remoteDataSource.scheduleSession(sessionModel);
      return Right(scheduledSession.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ExerciseSession>> startSession(String sessionId) async {
    try {
      final session = await remoteDataSource.startSession(sessionId);
      return Right(session.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ExerciseSession>> completeSession(
    String sessionId,
    int durationMinutes,
    int caloriesBurned,
    int? intensityRating,
    int? satisfactionRating,
    String? notes,
  ) async {
    try {
      final session = await remoteDataSource.completeSession(
        sessionId,
        durationMinutes,
        caloriesBurned,
        intensityRating,
        satisfactionRating,
        notes,
      );
      return Right(session.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ExerciseSession>> skipSession(String sessionId) async {
    try {
      final session = await remoteDataSource.skipSession(sessionId);
      return Right(session.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<ExerciseSession>>> getSessions(
    String profileId, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final sessions = await remoteDataSource.getSessions(profileId,
          startDate: startDate, endDate: endDate);
      return Right(sessions.map((s) => s.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<ExerciseSession>>> getUpcomingSessions(
    String profileId,
  ) async {
    try {
      final sessions = await remoteDataSource.getUpcomingSessions(profileId);
      return Right(sessions.map((s) => s.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<ExerciseSession>>> getSessionHistory(
    String profileId,
  ) async {
    try {
      final sessions = await remoteDataSource.getSessionHistory(profileId);
      return Right(sessions.map((s) => s.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ExercisePlan>> generatePersonalizedPlan(
    String profileId,
    String goal,
    String difficulty,
    int weeklyFrequency,
  ) async {
    try {
      final plan = await remoteDataSource.generatePersonalizedPlan(
        profileId,
        goal,
        difficulty,
        weeklyFrequency,
      );
      await localDataSource.cachePlan(plan);
      return Right(plan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Exercise>>> getExercisesByGoal(
    String goal,
    String difficulty,
  ) async {
    try {
      final exercises = await remoteDataSource.getExercisesByGoal(goal, difficulty);
      return Right(exercises.map((e) => e.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getExerciseStats(
    String profileId,
  ) async {
    try {
      final stats = await remoteDataSource.getExerciseStats(profileId);
      return Right(stats);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getWeeklyProgress(
    String profileId,
  ) async {
    try {
      final progress = await remoteDataSource.getWeeklyProgress(profileId);
      return Right(progress);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
