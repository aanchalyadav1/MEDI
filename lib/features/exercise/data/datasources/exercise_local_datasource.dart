import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/exercise/data/models/exercise_model.dart';
import 'package:medipulse_ai/features/exercise/data/models/exercise_plan_model.dart';

abstract class ExerciseLocalDataSource {
  Future<void> cacheExercise(ExerciseModel exercise);
  Future<ExerciseModel?> getCachedExercise(String exerciseId);
  Future<void> cacheExercises(List<ExerciseModel> exercises);
  Future<void> cachePlan(ExercisePlanModel plan);
  Future<ExercisePlanModel?> getCachedPlan(String planId);
  Future<void> cachePlans(List<ExercisePlanModel> plans);
  Future<List<ExercisePlanModel>> getCachedPlans(String profileId);
  Future<void> clearCachedPlan(String planId);
  Future<void> clearAllCachedPlans();
}

class ExerciseLocalDataSourceImpl implements ExerciseLocalDataSource {

  ExerciseLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _exerciseBoxName = 'exercise_cache';
  static const String _exercisePrefix = 'exercise_';
  static const String _planPrefix = 'exercise_plan_';
  static const String _userPlansPrefix = 'user_exercise_plans_';

  @override
  Future<void> cacheExercise(ExerciseModel exercise) async {
    try {
      final box = await hive.openBox(_exerciseBoxName);
      await box.put('$_exercisePrefix${exercise.id}', exercise.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ExerciseModel?> getCachedExercise(String exerciseId) async {
    try {
      final box = await hive.openBox(_exerciseBoxName);
      final exerciseData = box.get('$_exercisePrefix$exerciseId');
      if (exerciseData == null) return null;
      return ExerciseModel.fromJson(exerciseData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheExercises(List<ExerciseModel> exercises) async {
    try {
      for (final exercise in exercises) {
        await cacheExercise(exercise);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> cachePlan(ExercisePlanModel plan) async {
    try {
      final box = await hive.openBox(_exerciseBoxName);
      await box.put('$_planPrefix${plan.id}', plan.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ExercisePlanModel?> getCachedPlan(String planId) async {
    try {
      final box = await hive.openBox(_exerciseBoxName);
      final planData = box.get('$_planPrefix$planId');
      if (planData == null) return null;
      return ExercisePlanModel.fromJson(planData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cachePlans(List<ExercisePlanModel> plans) async {
    try {
      final box = await hive.openBox(_exerciseBoxName);
      final profileId = plans.first.profileId;
      final planIds = plans.map((p) => p.id).toList();
      await box.put('$_userPlansPrefix$profileId', planIds);
      
      for (final plan in plans) {
        await cachePlan(plan);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<ExercisePlanModel>> getCachedPlans(String profileId) async {
    try {
      final box = await hive.openBox(_exerciseBoxName);
      final planIds = box.get('$_userPlansPrefix$profileId') as List?;
      if (planIds == null) return [];
      
      final plans = <ExercisePlanModel>[];
      for (final planId in planIds) {
        final plan = await getCachedPlan(planId as String);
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
  Future<void> clearCachedPlan(String planId) async {
    try {
      final box = await hive.openBox(_exerciseBoxName);
      await box.delete('$_planPrefix$planId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedPlans() async {
    try {
      final box = await hive.openBox(_exerciseBoxName);
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }
}
