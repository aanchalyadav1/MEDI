import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/diet/data/models/diet_plan_model.dart';
import 'package:medipulse_ai/features/diet/data/models/meal_log_model.dart';
import 'package:medipulse_ai/features/diet/data/models/meal_model.dart';

abstract class DietRemoteDataSource {
  Future<List<MealModel>> getMeals({
    String? type,
    List<String>? tags,
    List<String>? excludeAllergens,
  });
  Future<MealModel> getMeal(String mealId);
  Future<List<MealModel>> getRecommendedMeals(String profileId);
  Future<DietPlanModel> createDietPlan(DietPlanModel plan);
  Future<DietPlanModel> updateDietPlan(DietPlanModel plan);
  Future<DietPlanModel> getDietPlan(String planId);
  Future<List<DietPlanModel>> getDietPlans(String profileId);
  Future<void> deleteDietPlan(String planId);
  Future<DietPlanModel> activateDietPlan(String planId);
  Future<DietPlanModel> deactivateDietPlan(String planId);
  Future<MealLogModel> logMeal(MealLogModel log);
  Future<MealLogModel> updateMealLog(MealLogModel log);
  Future<MealLogModel> getMealLog(String logId);
  Future<List<MealLogModel>> getMealLogs(String profileId,
      {DateTime? startDate, DateTime? endDate});
  Future<List<MealLogModel>> getTodayMeals(String profileId);
  Future<void> deleteMealLog(String logId);
  Future<DietPlanModel> generatePersonalizedDietPlan(
    String profileId,
    String goal,
    int dailyCalories,
    List<String> restrictions,
  );
  Future<List<MealModel>> getMealsByGoal(String goal, int dailyCalories);
  Future<Map<String, dynamic>> getDietStats(String profileId);
  Future<Map<String, dynamic>> getDailyNutritionSummary(String profileId, DateTime date);
  Future<Map<String, dynamic>> getWeeklyNutritionTrends(String profileId);
}

class DietRemoteDataSourceImpl implements DietRemoteDataSource {

  DietRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<List<MealModel>> getMeals({
    String? type,
    List<String>? tags,
    List<String>? excludeAllergens,
  }) async {
    try {
      var query = supabaseClient.from('meals').select();

      if (type != null) {
        query = query.eq('type', type);
      }
      if (tags != null && tags.isNotEmpty) {
        query = query.contains('tags', tags);
      }
      if (excludeAllergens != null && excludeAllergens.isNotEmpty) {
        for (final allergen in excludeAllergens) {
          query = query.not('allergens', 'cs', '{${allergen}}');
        }
      }

      final response = await query.order('name', ascending: true);

      return response
          .map((e) => MealModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MealModel> getMeal(String mealId) async {
    try {
      final response = await supabaseClient
          .from('meals')
          .select()
          .eq('id', mealId)
          .single();

      return MealModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MealModel>> getRecommendedMeals(String profileId) async {
    try {
      final response = await supabaseClient
          .from('meals')
          .select()
          .eq('is_recommended', true)
          .order('name', ascending: true);

      return response
          .map((e) => MealModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<DietPlanModel> createDietPlan(DietPlanModel plan) async {
    try {
      final response = await supabaseClient.from('diet_plans').insert({
        'profile_id': plan.profileId,
        'name': plan.name,
        'description': plan.description,
        'goal': plan.goal,
        'daily_calories': plan.dailyCalories,
        'macro_targets': plan.macroTargets,
        'meal_ids': plan.mealIds,
        'restrictions': plan.restrictions,
        'is_active': plan.isActive,
        'start_date': plan.startDate.toIso8601String(),
        'end_date': plan.endDate?.toIso8601String(),
      }).select().single();

      return DietPlanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<DietPlanModel> updateDietPlan(DietPlanModel plan) async {
    try {
      final response = await supabaseClient
          .from('diet_plans')
          .update({
            'name': plan.name,
            'description': plan.description,
            'goal': plan.goal,
            'daily_calories': plan.dailyCalories,
            'macro_targets': plan.macroTargets,
            'meal_ids': plan.mealIds,
            'restrictions': plan.restrictions,
            'is_active': plan.isActive,
            'end_date': plan.endDate?.toIso8601String(),
          })
          .eq('id', plan.id)
          .select()
          .single();

      return DietPlanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<DietPlanModel> getDietPlan(String planId) async {
    try {
      final response = await supabaseClient
          .from('diet_plans')
          .select()
          .eq('id', planId)
          .single();

      return DietPlanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<DietPlanModel>> getDietPlans(String profileId) async {
    try {
      final response = await supabaseClient
          .from('diet_plans')
          .select()
          .eq('profile_id', profileId)
          .order('created_at', ascending: false);

      return response
          .map((e) => DietPlanModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteDietPlan(String planId) async {
    try {
      await supabaseClient.from('diet_plans').delete().eq('id', planId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<DietPlanModel> activateDietPlan(String planId) async {
    try {
      final response = await supabaseClient
          .from('diet_plans')
          .update({'is_active': true})
          .eq('id', planId)
          .select()
          .single();

      return DietPlanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<DietPlanModel> deactivateDietPlan(String planId) async {
    try {
      final response = await supabaseClient
          .from('diet_plans')
          .update({'is_active': false})
          .eq('id', planId)
          .select()
          .single();

      return DietPlanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MealLogModel> logMeal(MealLogModel log) async {
    try {
      final response = await supabaseClient.from('meal_logs').insert({
        'profile_id': log.profileId,
        'meal_id': log.mealId,
        'date': log.date.toIso8601String(),
        'meal_type': log.mealType,
        'calories_consumed': log.caloriesConsumed,
        'protein_consumed': log.proteinConsumed,
        'carbs_consumed': log.carbsConsumed,
        'fat_consumed': log.fatConsumed,
        'notes': log.notes,
        'image_url': log.imageUrl,
      }).select().single();

      return MealLogModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MealLogModel> updateMealLog(MealLogModel log) async {
    try {
      final response = await supabaseClient
          .from('meal_logs')
          .update({
            'calories_consumed': log.caloriesConsumed,
            'protein_consumed': log.proteinConsumed,
            'carbs_consumed': log.carbsConsumed,
            'fat_consumed': log.fatConsumed,
            'notes': log.notes,
            'image_url': log.imageUrl,
          })
          .eq('id', log.id)
          .select()
          .single();

      return MealLogModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MealLogModel> getMealLog(String logId) async {
    try {
      final response = await supabaseClient
          .from('meal_logs')
          .select()
          .eq('id', logId)
          .single();

      return MealLogModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MealLogModel>> getMealLogs(String profileId,
      {DateTime? startDate, DateTime? endDate}) async {
    try {
      var query = supabaseClient
          .from('meal_logs')
          .select()
          .eq('profile_id', profileId);

      if (startDate != null) {
        query = query.gte('date', startDate.toIso8601String());
      }
      if (endDate != null) {
        query = query.lte('date', endDate.toIso8601String());
      }

      final response = await query.order('date', ascending: false);

      return response
          .map((e) => MealLogModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MealLogModel>> getTodayMeals(String profileId) async {
    try {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

      final response = await supabaseClient
          .from('meal_logs')
          .select()
          .eq('profile_id', profileId)
          .gte('date', startOfDay.toIso8601String())
          .lte('date', endOfDay.toIso8601String())
          .order('date', ascending: true);

      return response
          .map((e) => MealLogModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteMealLog(String logId) async {
    try {
      await supabaseClient.from('meal_logs').delete().eq('id', logId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<DietPlanModel> generatePersonalizedDietPlan(
    String profileId,
    String goal,
    int dailyCalories,
    List<String> restrictions,
  ) async {
    try {
      final meals = await getMealsByGoal(goal, dailyCalories);
      final mealIds = meals.map((m) => m.id).toList();

      final macroTargets = <String, int>{
        'protein': (dailyCalories * 0.3).toInt(),
        'carbs': (dailyCalories * 0.45).toInt(),
        'fat': (dailyCalories * 0.25).toInt(),
      };

      final plan = DietPlanModel(
        id: '',
        profileId: profileId,
        name: 'Personalized $goal Diet Plan',
        description: 'A personalized diet plan for $goal',
        goal: goal,
        dailyCalories: dailyCalories,
        macroTargets: macroTargets,
        mealIds: mealIds,
        restrictions: restrictions,
        isActive: true,
        startDate: DateTime.now(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      return await createDietPlan(plan);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MealModel>> getMealsByGoal(String goal, int dailyCalories) async {
    try {
      String type;
      switch (goal) {
        case 'weight_loss':
          type = 'lunch';
          break;
        case 'weight_gain':
          type = 'dinner';
          break;
        default:
          type = 'breakfast';
      }

      final meals = await getMeals(type: type);
      return meals.where((m) => m.calories <= dailyCalories ~/ 3).toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getDietStats(String profileId) async {
    try {
      final logs = await getMealLogs(profileId);
      final totalMeals = logs.length;
      final totalCalories = logs.fold<int>(0, (sum, l) => sum + l.caloriesConsumed);
      final avgCalories = totalMeals > 0 ? totalCalories / totalMeals : 0;

      return {
        'total_meals_logged': totalMeals,
        'total_calories_consumed': totalCalories,
        'average_calories_per_meal': avgCalories,
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getDailyNutritionSummary(
    String profileId,
    DateTime date,
  ) async {
    try {
      final startOfDay = DateTime(date.year, date.month, date.day);
      final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

      final logs = await getMealLogs(profileId,
          startDate: startOfDay, endDate: endOfDay);

      final totalCalories = logs.fold<int>(0, (sum, l) => sum + l.caloriesConsumed);
      final totalProtein = logs.fold<double>(0, (sum, l) => sum + l.proteinConsumed);
      final totalCarbs = logs.fold<double>(0, (sum, l) => sum + l.carbsConsumed);
      final totalFat = logs.fold<double>(0, (sum, l) => sum + l.fatConsumed);

      return {
        'date': date.toIso8601String(),
        'total_calories': totalCalories,
        'total_protein': totalProtein,
        'total_carbs': totalCarbs,
        'total_fat': totalFat,
        'meals_logged': logs.length,
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getWeeklyNutritionTrends(String profileId) async {
    try {
      final now = DateTime.now();
      final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
      final endOfWeek = startOfWeek.add(const Duration(days: 6));

      final logs = await getMealLogs(profileId,
          startDate: startOfWeek, endDate: endOfWeek);

      final dailyCalories = <String, int>{};
      for (final log in logs) {
        final dateKey = log.date.toIso8601String().split('T')[0];
        dailyCalories[dateKey] = (dailyCalories[dateKey] ?? 0) + log.caloriesConsumed;
      }

      return {
        'week_start': startOfWeek.toIso8601String(),
        'week_end': endOfWeek.toIso8601String(),
        'daily_calories': dailyCalories,
        'average_daily_calories': dailyCalories.isEmpty
            ? 0
            : dailyCalories.values.reduce((a, b) => a + b) / dailyCalories.length,
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
