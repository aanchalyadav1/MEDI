import 'package:equatable/equatable.dart';

class Exercise extends Equatable {

  const Exercise({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.difficulty,
    required this.durationMinutes,
    required this.caloriesBurned,
    required this.muscleGroups,
    required this.equipment,
    this.imageUrl,
    this.videoUrl,
    required this.instructions,
    required this.benefits,
    required this.precautions,
    required this.isRecommended,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String name;
  final String category;
  final String description;
  final String difficulty;
  final int durationMinutes;
  final int caloriesBurned;
  final List<String> muscleGroups;
  final List<String> equipment;
  final String? imageUrl;
  final String? videoUrl;
  final List<String> instructions;
  final List<String> benefits;
  final List<String> precautions;
  final bool isRecommended;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        name,
        category,
        description,
        difficulty,
        durationMinutes,
        caloriesBurned,
        muscleGroups,
        equipment,
        imageUrl,
        videoUrl,
        instructions,
        benefits,
        precautions,
        isRecommended,
        createdAt,
        updatedAt,
  ];

  bool get isBeginner => difficulty == 'beginner';
  bool get isIntermediate => difficulty == 'intermediate';
  bool get isAdvanced => difficulty == 'advanced';
  bool get isCardio => category == 'cardio';
  bool get isStrength => category == 'strength';
  bool get isFlexibility => category == 'flexibility';
  bool get isBalance => category == 'balance';
  bool get hasEquipment => equipment.isNotEmpty;
  bool get noEquipmentNeeded => equipment.isEmpty;

  Exercise copyWith({
    String? id,
    String? name,
    String? category,
    String? description,
    String? difficulty,
    int? durationMinutes,
    int? caloriesBurned,
    List<String>? muscleGroups,
    List<String>? equipment,
    String? imageUrl,
    String? videoUrl,
    List<String>? instructions,
    List<String>? benefits,
    List<String>? precautions,
    bool? isRecommended,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Exercise(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      difficulty: difficulty ?? this.difficulty,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      muscleGroups: muscleGroups ?? this.muscleGroups,
      equipment: equipment ?? this.equipment,
      imageUrl: imageUrl ?? this.imageUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      instructions: instructions ?? this.instructions,
      benefits: benefits ?? this.benefits,
      precautions: precautions ?? this.precautions,
      isRecommended: isRecommended ?? this.isRecommended,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
