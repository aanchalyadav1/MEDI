import 'package:equatable/equatable.dart';

class Meal extends Equatable {

  const Meal({
    required this.id,
    required this.name,
    required this.type,
    required this.description,
    required this.calories,
    required this.protein,
    required this.carbohydrates,
    required this.fat,
    required this.fiber,
    required this.ingredients,
    required this.allergens,
    this.imageUrl,
    this.recipeUrl,
    required this.prepTimeMinutes,
    required this.difficulty,
    required this.tags,
    required this.isRecommended,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String name;
  final String type;
  final String description;
  final int calories;
  final double protein;
  final double carbohydrates;
  final double fat;
  final double fiber;
  final List<String> ingredients;
  final List<String> allergens;
  final String? imageUrl;
  final String? recipeUrl;
  final int prepTimeMinutes;
  final String difficulty;
  final List<String> tags;
  final bool isRecommended;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        description,
        calories,
        protein,
        carbohydrates,
        fat,
        fiber,
        ingredients,
        allergens,
        imageUrl,
        recipeUrl,
        prepTimeMinutes,
        difficulty,
        tags,
        isRecommended,
        createdAt,
        updatedAt,
  ];

  bool get isBreakfast => type == 'breakfast';
  bool get isLunch => type == 'lunch';
  bool get isDinner => type == 'dinner';
  bool get isSnack => type == 'snack';
  bool get isVegetarian => tags.contains('vegetarian');
  bool get isVegan => tags.contains('vegan');
  bool get isGlutenFree => tags.contains('gluten_free');
  bool get isLowCarb => tags.contains('low_carb');
  bool get isHighProtein => tags.contains('high_protein');
  bool get isEasy => difficulty == 'easy';
  bool get isMedium => difficulty == 'medium';
  bool get isHard => difficulty == 'hard';

  Meal copyWith({
    String? id,
    String? name,
    String? type,
    String? description,
    int? calories,
    double? protein,
    double? carbohydrates,
    double? fat,
    double? fiber,
    List<String>? ingredients,
    List<String>? allergens,
    String? imageUrl,
    String? recipeUrl,
    int? prepTimeMinutes,
    String? difficulty,
    List<String>? tags,
    bool? isRecommended,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Meal(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      description: description ?? this.description,
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      carbohydrates: carbohydrates ?? this.carbohydrates,
      fat: fat ?? this.fat,
      fiber: fiber ?? this.fiber,
      ingredients: ingredients ?? this.ingredients,
      allergens: allergens ?? this.allergens,
      imageUrl: imageUrl ?? this.imageUrl,
      recipeUrl: recipeUrl ?? this.recipeUrl,
      prepTimeMinutes: prepTimeMinutes ?? this.prepTimeMinutes,
      difficulty: difficulty ?? this.difficulty,
      tags: tags ?? this.tags,
      isRecommended: isRecommended ?? this.isRecommended,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
