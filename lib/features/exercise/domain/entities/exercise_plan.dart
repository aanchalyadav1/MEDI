import 'package:equatable/equatable.dart';

class ExercisePlan extends Equatable {

  const ExercisePlan({
    required this.id,
    required this.profileId,
    required this.name,
    required this.description,
    required this.goal,
    required this.durationWeeks,
    required this.weeklyFrequency,
    required this.durationPerSession,
    required this.difficulty,
    required this.exerciseIds,
    required this.isActive,
    required this.startDate,
    this.endDate,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String name;
  final String description;
  final String goal;
  final int durationWeeks;
  final int weeklyFrequency;
  final int durationPerSession;
  final String difficulty;
  final List<String> exerciseIds;
  final bool isActive;
  final DateTime startDate;
  final DateTime? endDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        name,
        description,
        goal,
        durationWeeks,
        weeklyFrequency,
        durationPerSession,
        difficulty,
        exerciseIds,
        isActive,
        startDate,
        endDate,
        createdAt,
        updatedAt,
  ];

  bool get isWeightLoss => goal == 'weight_loss';
  bool get isMuscleGain => goal == 'muscle_gain';
  bool get isFlexibility => goal == 'flexibility';
  bool get isCardio => goal == 'cardio';
  bool get isGeneralFitness => goal == 'general_fitness';
  bool get isCompleted => endDate != null && DateTime.now().isAfter(endDate!);
  bool get isInProgress => isActive && !isCompleted;

  ExercisePlan copyWith({
    String? id,
    String? profileId,
    String? name,
    String? description,
    String? goal,
    int? durationWeeks,
    int? weeklyFrequency,
    int? durationPerSession,
    String? difficulty,
    List<String>? exerciseIds,
    bool? isActive,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ExercisePlan(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      name: name ?? this.name,
      description: description ?? this.description,
      goal: goal ?? this.goal,
      durationWeeks: durationWeeks ?? this.durationWeeks,
      weeklyFrequency: weeklyFrequency ?? this.weeklyFrequency,
      durationPerSession: durationPerSession ?? this.durationPerSession,
      difficulty: difficulty ?? this.difficulty,
      exerciseIds: exerciseIds ?? this.exerciseIds,
      isActive: isActive ?? this.isActive,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
