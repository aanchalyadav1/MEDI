import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/diet/data/models/diet_plan_model.dart';
import 'package:medipulse_ai/features/diet/data/models/meal_model.dart';

abstract class DietLocalDataSource {
  Future<void> cacheMeal(MealModel meal);
  Future<MealModel?> getCachedMeal(String mealId);
  Future<void> cacheMeals(List<MealModel> meals);
  Future<void> cacheDietPlan(DietPlanModel plan);
  Future<DietPlanModel?> getCachedDietPlan(String planId);
  Future<void> cacheDietPlans(List<DietPlanModel> plans);
  Future<List<DietPlanModel>> getCachedDietPlans(String profileId);
  Future<void> clearCachedDietPlan(String planId);
  Future<void> clearAllCachedDietPlans();
}

class DietLocalDataSourceImpl implements DietLocalDataSource {

  DietLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _dietBoxName = 'diet_cache';
  static const String _mealPrefix = 'diet_meal_';
  static const String _planPrefix = 'diet_plan_';
  static const String _userPlansPrefix = 'user_diet_plans_';

  @override
  Future<void> cacheMeal(MealModel meal) async {
    try {
      final box = await hive.openBox(_dietBoxName);
      await box.put('$_mealPrefix${meal.id}', meal.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<MealModel?> getCachedMeal(String mealId) async {
    try {
      final box = await hive.openBox(_dietBoxName);
      final mealData = box.get('$_mealPrefix$mealId');
      if (mealData == null) return null;
      return MealModel.fromJson(mealData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheMeals(List<MealModel> meals) async {
    try {
      for (final meal in meals) {
        await cacheMeal(meal);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> cacheDietPlan(DietPlanModel plan) async {
    try {
      final box = await hive.openBox(_dietBoxName);
      await box.put('$_planPrefix${plan.id}', plan.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<DietPlanModel?> getCachedDietPlan(String planId) async {
    try {
      final box = await hive.openBox(_dietBoxName);
      final planData = box.get('$_planPrefix$planId');
      if (planData == null) return null;
      return DietPlanModel.fromJson(planData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheDietPlans(List<DietPlanModel> plans) async {
    try {
      final box = await hive.openBox(_dietBoxName);
      final profileId = plans.first.profileId;
      final planIds = plans.map((p) => p.id).toList();
      await box.put('$_userPlansPrefix$profileId', planIds);
      
      for (final plan in plans) {
        await cacheDietPlan(plan);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<DietPlanModel>> getCachedDietPlans(String profileId) async {
    try {
      final box = await hive.openBox(_dietBoxName);
      final planIds = box.get('$_userPlansPrefix$profileId') as List?;
      if (planIds == null) return [];
      
      final plans = <DietPlanModel>[];
      for (final planId in planIds) {
        final plan = await getCachedDietPlan(planId as String);
        if (plan != null) {
          plans.add(plan);
        }
      }
      return plans;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedDietPlan(String planId) async {
    try {
      final box = await hive.openBox(_dietBoxName);
      await box.delete('$_planPrefix$planId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedDietPlans() async {
    try {
      final box = await hive.openBox(_dietBoxName);
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }
}
