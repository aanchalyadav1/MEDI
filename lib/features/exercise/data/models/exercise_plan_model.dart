import 'package:medipulse_ai/features/exercise/domain/entities/exercise_plan.dart';

class ExercisePlanModel extends ExercisePlan {

  factory ExercisePlanModel.fromEntity(ExercisePlan plan) {
    return ExercisePlanModel(
      id: plan.id,
      profileId: plan.profileId,
      name: plan.name,
      description: plan.description,
      goal: plan.goal,
      durationWeeks: plan.durationWeeks,
      weeklyFrequency: plan.weeklyFrequency,
      durationPerSession: plan.durationPerSession,
      difficulty: plan.difficulty,
      exerciseIds: plan.exerciseIds,
      isActive: plan.isActive,
      startDate: plan.startDate,
      endDate: plan.endDate,
      createdAt: plan.createdAt,
      updatedAt: plan.updatedAt,
    );
  }
  const ExercisePlanModel({
    required super.id,
    required super.profileId,
    required super.name,
    required super.description,
    required super.goal,
    required super.durationWeeks,
    required super.weeklyFrequency,
    required super.durationPerSession,
    required super.difficulty,
    required super.exerciseIds,
    required super.isActive,
    required super.startDate,
    super.endDate,
    required super.createdAt,
    required super.updatedAt,
  });

  factory ExercisePlanModel.fromJson(Map<String, dynamic> json) {
    return ExercisePlanModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      goal: json['goal'] as String,
      durationWeeks: json['duration_weeks'] as int,
      weeklyFrequency: json['weekly_frequency'] as int,
      durationPerSession: json['duration_per_session'] as int,
      difficulty: json['difficulty'] as String,
      exerciseIds: (json['exercise_ids'] as List).cast<String>(),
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
      'duration_weeks': durationWeeks,
      'weekly_frequency': weeklyFrequency,
      'duration_per_session': durationPerSession,
      'difficulty': difficulty,
      'exercise_ids': exerciseIds,
      'is_active': isActive,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  ExercisePlan toEntity() {
    return ExercisePlan(
      id: id,
      profileId: profileId,
      name: name,
      description: description,
      goal: goal,
      durationWeeks: durationWeeks,
      weeklyFrequency: weeklyFrequency,
      durationPerSession: durationPerSession,
      difficulty: difficulty,
      exerciseIds: exerciseIds,
      isActive: isActive,
      startDate: startDate,
      endDate: endDate,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
