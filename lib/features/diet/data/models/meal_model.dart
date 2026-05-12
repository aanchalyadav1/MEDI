import 'package:medipulse_ai/features/diet/domain/entities/meal.dart';

class MealModel extends Meal {

  factory MealModel.fromEntity(Meal meal) {
    return MealModel(
      id: meal.id,
      name: meal.name,
      type: meal.type,
      description: meal.description,
      calories: meal.calories,
      protein: meal.protein,
      carbohydrates: meal.carbohydrates,
      fat: meal.fat,
      fiber: meal.fiber,
      ingredients: meal.ingredients,
      allergens: meal.allergens,
      imageUrl: meal.imageUrl,
      recipeUrl: meal.recipeUrl,
      prepTimeMinutes: meal.prepTimeMinutes,
      difficulty: meal.difficulty,
      tags: meal.tags,
      isRecommended: meal.isRecommended,
      createdAt: meal.createdAt,
      updatedAt: meal.updatedAt,
    );
  }
  const MealModel({
    required super.id,
    required super.name,
    required super.type,
    required super.description,
    required super.calories,
    required super.protein,
    required super.carbohydrates,
    required super.fat,
    required super.fiber,
    required super.ingredients,
    required super.allergens,
    super.imageUrl,
    super.recipeUrl,
    required super.prepTimeMinutes,
    required super.difficulty,
    required super.tags,
    required super.isRecommended,
    required super.createdAt,
    required super.updatedAt,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      description: json['description'] as String,
      calories: json['calories'] as int,
      protein: (json['protein'] as num).toDouble(),
      carbohydrates: (json['carbohydrates'] as num).toDouble(),
      fat: (json['fat'] as num).toDouble(),
      fiber: (json['fiber'] as num).toDouble(),
      ingredients: (json['ingredients'] as List).cast<String>(),
      allergens: (json['allergens'] as List).cast<String>(),
      imageUrl: json['image_url'] as String?,
      recipeUrl: json['recipe_url'] as String?,
      prepTimeMinutes: json['prep_time_minutes'] as int,
      difficulty: json['difficulty'] as String,
      tags: (json['tags'] as List).cast<String>(),
      isRecommended: json['is_recommended'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'description': description,
      'calories': calories,
      'protein': protein,
      'carbohydrates': carbohydrates,
      'fat': fat,
      'fiber': fiber,
      'ingredients': ingredients,
      'allergens': allergens,
      'image_url': imageUrl,
      'recipe_url': recipeUrl,
      'prep_time_minutes': prepTimeMinutes,
      'difficulty': difficulty,
      'tags': tags,
      'is_recommended': isRecommended,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  Meal toEntity() {
    return Meal(
      id: id,
      name: name,
      type: type,
      description: description,
      calories: calories,
      protein: protein,
      carbohydrates: carbohydrates,
      fat: fat,
      fiber: fiber,
      ingredients: ingredients,
      allergens: allergens,
      imageUrl: imageUrl,
      recipeUrl: recipeUrl,
      prepTimeMinutes: prepTimeMinutes,
      difficulty: difficulty,
      tags: tags,
      isRecommended: isRecommended,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
