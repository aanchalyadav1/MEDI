import 'package:medipulse_ai/features/diet/domain/entities/diet_plan.dart';

class DietPlanModel extends DietPlan {

  factory DietPlanModel.fromEntity(DietPlan plan) {
    return DietPlanModel(
      id: plan.id,
      profileId: plan.profileId,
      name: plan.name,
      description: plan.description,
      goal: plan.goal,
      dailyCalories: plan.dailyCalories,
      macroTargets: plan.macroTargets,
      mealIds: plan.mealIds,
      restrictions: plan.restrictions,
      isActive: plan.isActive,
      startDate: plan.startDate,
      endDate: plan.endDate,
      createdAt: plan.createdAt,
      updatedAt: plan.updatedAt,
    );
  }
  const DietPlanModel({
    required super.id,
    required super.profileId,
    required super.name,
    required super.description,
    required super.goal,
    required super.dailyCalories,
    required super.macroTargets,
    required super.mealIds,
    required super.restrictions,
    required super.isActive,
    required super.startDate,
    super.endDate,
    required super.createdAt,
    required super.updatedAt,
  });

  factory DietPlanModel.fromJson(Map<String, dynamic> json) {
    return DietPlanModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      goal: json['goal'] as String,
      dailyCalories: json['daily_calories'] as int,
      macroTargets: (json['macro_targets'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(key, value as int),
      ),
      mealIds: (json['meal_ids'] as List).cast<String>(),
      restrictions: (json['restrictions'] as List).cast<String>(),
      isActive: json['is_active'] as bool? ?? true,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: json['end_date'] != null
          ? DateTime.parse(json['end_date'] as String)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'name': name,
      'description': description,
      'goal': goal,
      'daily_calories': dailyCalories,
      'macro_targets': macroTargets,
      'meal_ids': mealIds,
      'restrictions': restrictions,
      'is_active': isActive,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  DietPlan toEntity() {
    return DietPlan(
      id: id,
      profileId: profileId,
      name: name,
      description: description,
      goal: goal,
      dailyCalories: dailyCalories,
      macroTargets: macroTargets,
      mealIds: mealIds,
      restrictions: restrictions,
      isActive: isActive,
      startDate: startDate,
      endDate: endDate,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
