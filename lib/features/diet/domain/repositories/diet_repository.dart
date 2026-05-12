import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/diet/domain/entities/diet_plan.dart';
import 'package:medipulse_ai/features/diet/domain/entities/meal.dart';
import 'package:medipulse_ai/features/diet/domain/entities/meal_log.dart';

abstract class DietRepository {
  // Meals
  Future<Either<ApiException, List<Meal>>> getMeals({
    String? type,
    List<String>? tags,
    List<String>? excludeAllergens,
  });

  Future<Either<ApiException, Meal>> getMeal(String mealId);

  Future<Either<ApiException, List<Meal>>> getRecommendedMeals(String profileId);

  // Diet Plans
  Future<Either<ApiException, DietPlan>> createDietPlan(DietPlan plan);

  Future<Either<ApiException, DietPlan>> updateDietPlan(DietPlan plan);

  Future<Either<ApiException, DietPlan>> getDietPlan(String planId);

  Future<Either<ApiException, List<DietPlan>>> getDietPlans(String profileId);

  Future<Either<ApiException, void>> deleteDietPlan(String planId);

  Future<Either<ApiException, DietPlan>> activateDietPlan(String planId);

  Future<Either<ApiException, DietPlan>> deactivateDietPlan(String planId);

  // Meal Logs
  Future<Either<ApiException, MealLog>> logMeal(MealLog log);

  Future<Either<ApiException, MealLog>> updateMealLog(MealLog log);

  Future<Either<ApiException, MealLog>> getMealLog(String logId);

  Future<Either<ApiException, List<MealLog>>> getMealLogs(String profileId, {
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<ApiException, List<MealLog>>> getTodayMeals(String profileId);

  Future<Either<ApiException, void>> deleteMealLog(String logId);

  // Recommendations
  Future<Either<ApiException, DietPlan>> generatePersonalizedDietPlan(
    String profileId,
    String goal,
    int dailyCalories,
    List<String> restrictions,
  );

  Future<Either<ApiException, List<Meal>>> getMealsByGoal(
    String goal,
    int dailyCalories,
  );

  // Analytics
  Future<Either<ApiException, Map<String, dynamic>>> getDietStats(
    String profileId,
  );

  Future<Either<ApiException, Map<String, dynamic>>> getDailyNutritionSummary(
    String profileId,
    DateTime date,
  );

  Future<Either<ApiException, Map<String, dynamic>>> getWeeklyNutritionTrends(
    String profileId,
  );
}
