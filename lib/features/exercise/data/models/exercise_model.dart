import 'package:medipulse_ai/features/exercise/domain/entities/exercise.dart';

class ExerciseModel extends Exercise {

  factory ExerciseModel.fromEntity(Exercise exercise) {
    return ExerciseModel(
      id: exercise.id,
      name: exercise.name,
      category: exercise.category,
      description: exercise.description,
      difficulty: exercise.difficulty,
      durationMinutes: exercise.durationMinutes,
      caloriesBurned: exercise.caloriesBurned,
      muscleGroups: exercise.muscleGroups,
      equipment: exercise.equipment,
      imageUrl: exercise.imageUrl,
      videoUrl: exercise.videoUrl,
      instructions: exercise.instructions,
      benefits: exercise.benefits,
      precautions: exercise.precautions,
      isRecommended: exercise.isRecommended,
      createdAt: exercise.createdAt,
      updatedAt: exercise.updatedAt,
    );
  }
  const ExerciseModel({
    required super.id,
    required super.name,
    required super.category,
    required super.description,
    required super.difficulty,
    required super.durationMinutes,
    required super.caloriesBurned,
    required super.muscleGroups,
    required super.equipment,
    super.imageUrl,
    super.videoUrl,
    required super.instructions,
    required super.benefits,
    required super.precautions,
    required super.isRecommended,
    required super.createdAt,
    required super.updatedAt,
  });

  factory ExerciseModel.fromJson(Map<String, dynamic> json) {
    return ExerciseModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      difficulty: json['difficulty'] as String,
      durationMinutes: json['duration_minutes'] as int,
      caloriesBurned: json['calories_burned'] as int,
      muscleGroups: (json['muscle_groups'] as List).cast<String>(),
      equipment: (json['equipment'] as List).cast<String>(),
      imageUrl: json['image_url'] as String?,
      videoUrl: json['video_url'] as String?,
      instructions: (json['instructions'] as List).cast<String>(),
      benefits: (json['benefits'] as List).cast<String>(),
      precautions: (json['precautions'] as List).cast<String>(),
      isRecommended: json['is_recommended'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'difficulty': difficulty,
      'duration_minutes': durationMinutes,
      'calories_burned': caloriesBurned,
      'muscle_groups': muscleGroups,
      'equipment': equipment,
      'image_url': imageUrl,
      'video_url': videoUrl,
      'instructions': instructions,
      'benefits': benefits,
      'precautions': precautions,
      'is_recommended': isRecommended,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  Exercise toEntity() {
    return Exercise(
      id: id,
      name: name,
      category: category,
      description: description,
      difficulty: difficulty,
      durationMinutes: durationMinutes,
      caloriesBurned: caloriesBurned,
      muscleGroups: muscleGroups,
      equipment: equipment,
      imageUrl: imageUrl,
      videoUrl: videoUrl,
      instructions: instructions,
      benefits: benefits,
      precautions: precautions,
      isRecommended: isRecommended,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
