import 'package:medipulse_ai/features/diet/domain/entities/meal_log.dart';

class MealLogModel extends MealLog {

  factory MealLogModel.fromEntity(MealLog log) {
    return MealLogModel(
      id: log.id,
      profileId: log.profileId,
      mealId: log.mealId,
      date: log.date,
      mealType: log.mealType,
      caloriesConsumed: log.caloriesConsumed,
      proteinConsumed: log.proteinConsumed,
      carbsConsumed: log.carbsConsumed,
      fatConsumed: log.fatConsumed,
      notes: log.notes,
      imageUrl: log.imageUrl,
      createdAt: log.createdAt,
      updatedAt: log.updatedAt,
    );
  }
  const MealLogModel({
    required super.id,
    required super.profileId,
    required super.mealId,
    required super.date,
    required super.mealType,
    required super.caloriesConsumed,
    required super.proteinConsumed,
    required super.carbsConsumed,
    required super.fatConsumed,
    super.notes,
    super.imageUrl,
    required super.createdAt,
    required super.updatedAt,
  });

  factory MealLogModel.fromJson(Map<String, dynamic> json) {
    return MealLogModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      mealId: json['meal_id'] as String,
      date: DateTime.parse(json['date'] as String),
      mealType: json['meal_type'] as String,
      caloriesConsumed: json['calories_consumed'] as int,
      proteinConsumed: (json['protein_consumed'] as num).toDouble(),
      carbsConsumed: (json['carbs_consumed'] as num).toDouble(),
      fatConsumed: (json['fat_consumed'] as num).toDouble(),
      notes: json['notes'] as String?,
      imageUrl: json['image_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'meal_id': mealId,
      'date': date.toIso8601String(),
      'meal_type': mealType,
      'calories_consumed': caloriesConsumed,
      'protein_consumed': proteinConsumed,
      'carbs_consumed': carbsConsumed,
      'fat_consumed': fatConsumed,
      'notes': notes,
      'image_url': imageUrl,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  MealLog toEntity() {
    return MealLog(
      id: id,
      profileId: profileId,
      mealId: mealId,
      date: date,
      mealType: mealType,
      caloriesConsumed: caloriesConsumed,
      proteinConsumed: proteinConsumed,
      carbsConsumed: carbsConsumed,
      fatConsumed: fatConsumed,
      notes: notes,
      imageUrl: imageUrl,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
