import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/diet/data/datasources/diet_local_datasource.dart';
import 'package:medipulse_ai/features/diet/data/datasources/diet_remote_datasource.dart';
import 'package:medipulse_ai/features/diet/data/models/diet_plan_model.dart';
import 'package:medipulse_ai/features/diet/data/models/meal_log_model.dart';
import 'package:medipulse_ai/features/diet/data/models/meal_model.dart';
import 'package:medipulse_ai/features/diet/domain/entities/diet_plan.dart';
import 'package:medipulse_ai/features/diet/domain/entities/meal.dart';
import 'package:medipulse_ai/features/diet/domain/entities/meal_log.dart';
import 'package:medipulse_ai/features/diet/domain/repositories/diet_repository.dart';

class DietRepositoryImpl implements DietRepository {

  DietRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final DietRemoteDataSource remoteDataSource;
  final DietLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, List<Meal>>> getMeals({
    String? type,
    List<String>? tags,
    List<String>? excludeAllergens,
  }) async {
    try {
      final meals = await remoteDataSource.getMeals(
        type: type,
        tags: tags,
        excludeAllergens: excludeAllergens,
      );
      await localDataSource.cacheMeals(meals);
      return Right(meals.map((m) => m.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Meal>> getMeal(String mealId) async {
    try {
      final cachedMeal = await localDataSource.getCachedMeal(mealId);
      if (cachedMeal != null) {
        return Right(cachedMeal.toEntity());
      }

      final meal = await remoteDataSource.getMeal(mealId);
      await localDataSource.cacheMeal(meal);
      return Right(meal.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Meal>>> getRecommendedMeasures(
    String profileId,
  ) async {
    try {
      final meals = await remoteDataSource.getRecommendedMeals(profileId);
      return Right(meals.map((m) => m.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Meal>>> getRecommendedMeals(
    String profileId,
  ) async {
    try {
      final meals = await remoteDataSource.getRecommendedMeals(profileId);
      return Right(meals.map((m) => m.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, DietPlan>> createDietPlan(DietPlan plan) async {
    try {
      final planModel = DietPlanModel.fromEntity(plan);
      final createdPlan = await remoteDataSource.createDietPlan(planModel);
      await localDataSource.cacheDietPlan(createdPlan);
      return Right(createdPlan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, DietPlan>> updateDietPlan(DietPlan plan) async {
    try {
      final planModel = DietPlanModel.fromEntity(plan);
      final updatedPlan = await remoteDataSource.updateDietPlan(planModel);
      await localDataSource.cacheDietPlan(updatedPlan);
      return Right(updatedPlan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, DietPlan>> getDietPlan(String planId) async {
    try {
      final cachedPlan = await localDataSource.getCachedDietPlan(planId);
      if (cachedPlan != null) {
        return Right(cachedPlan.toEntity());
      }

      final plan = await remoteDataSource.getDietPlan(planId);
      await localDataSource.cacheDietPlan(plan);
      return Right(plan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<DietPlan>>> getDietPlans(String profileId) async {
    try {
      final plans = await remoteDataSource.getDietPlans(profileId);
      await localDataSource.cacheDietPlans(plans);
      return Right(plans.map((p) => p.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteDietPlan(String planId) async {
    try {
      await remoteDataSource.deleteDietPlan(planId);
      await localDataSource.clearCachedDietPlan(planId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, DietPlan>> activateDietPlan(String planId) async {
    try {
      final plan = await remoteDataSource.activateDietPlan(planId);
      await localDataSource.cacheDietPlan(plan);
      return Right(plan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, DietPlan>> deactivateDietPlan(String planId) async {
    try {
      final plan = await remoteDataSource.deactivateDietPlan(planId);
      await localDataSource.cacheDietPlan(plan);
      return Right(plan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, MealLog>> logMeal(MealLog log) async {
    try {
      final logModel = MealLogModel.fromEntity(log);
      final loggedMeal = await remoteDataSource.logMeal(logModel);
      return Right(loggedMeal.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, MealLog>> updateMealLog(MealLog log) async {
    try {
      final logModel = MealLogModel.fromEntity(log);
      final updatedLog = await remoteDataSource.updateMealLog(logModel);
      return Right(updatedLog.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, MealLog>> getMealLog(String logId) async {
    try {
      final log = await remoteDataSource.getMealLog(logId);
      return Right(log.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<MealLog>>> getMealLogs(String profileId,
      {DateTime? startDate, DateTime? endDate}) async {
    try {
      final logs = await remoteDataSource.getMealLogs(profileId,
          startDate: startDate, endDate: endDate);
      return Right(logs.map((l) => l.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<MealLog>>> getTodayMeals(String profileId) async {
    try {
      final logs = await remoteDataSource.getTodayMeals(profileId);
      return Right(logs.map((l) => l.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteMealLog(String logId) async {
    try {
      await remoteDataSource.deleteMealLog(logId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, DietPlan>> generatePersonalizedDietPlan(
    String profileId,
    String goal,
    int dailyCalories,
    List<String> restrictions,
  ) async {
    try {
      final plan = await remoteDataSource.generatePersonalizedDietPlan(
        profileId,
        goal,
        dailyCalories,
        restrictions,
      );
      await localDataSource.cacheDietPlan(plan);
      return Right(plan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Meal>>> getMealsByGoal(
    String goal,
    int dailyCalories,
  ) async {
    try {
      final meals = await remoteDataSource.getMealsByGoal(goal, dailyCalories);
      return Right(meals.map((m) => m.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getDietStats(
    String profileId,
  ) async {
    try {
      final stats = await remoteDataSource.getDietStats(profileId);
      return Right(stats);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getDailyNutritionSummary(
    String profileId,
    DateTime date,
  ) async {
    try {
      final summary = await remoteDataSource.getDailyNutritionSummary(profileId, date);
      return Right(summary);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getWeeklyNutritionTrends(
    String profileId,
  ) async {
    try {
      final trends = await remoteDataSource.getWeeklyNutritionTrends(profileId);
      return Right(trends);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
