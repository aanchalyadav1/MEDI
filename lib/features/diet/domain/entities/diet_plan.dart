import 'package:equatable/equatable.dart';

class DietPlan extends Equatable {

  const DietPlan({
    required this.id,
    required this.profileId,
    required this.name,
    required this.description,
    required this.goal,
    required this.dailyCalories,
    required this.macroTargets,
    required this.mealIds,
    required this.restrictions,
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
  final int dailyCalories;
  final Map<String, int> macroTargets;
  final List<String> mealIds;
  final List<String> restrictions;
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
        dailyCalories,
        macroTargets,
        mealIds,
        restrictions,
        isActive,
        startDate,
        endDate,
        createdAt,
        updatedAt,
  ];

  bool get isWeightLoss => goal == 'weight_loss';
  bool get isWeightGain => goal == 'weight_gain';
  bool get isMaintenance => goal == 'maintenance';
  bool get isMuscleGain => goal == 'muscle_gain';
  bool get isCompleted => endDate != null && DateTime.now().isAfter(endDate!);
  bool get isInProgress => isActive && !isCompleted;
  bool get hasRestrictions => restrictions.isNotEmpty;

  DietPlan copyWith({
    String? id,
    String? profileId,
    String? name,
    String? description,
    String? goal,
    int? dailyCalories,
    Map<String, int>? macroTargets,
    List<String>? mealIds,
    List<String>? restrictions,
    bool? isActive,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DietPlan(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      name: name ?? this.name,
      description: description ?? this.description,
      goal: goal ?? this.goal,
      dailyCalories: dailyCalories ?? this.dailyCalories,
      macroTargets: macroTargets ?? this.macroTargets,
      mealIds: mealIds ?? this.mealIds,
      restrictions: restrictions ?? this.restrictions,
      isActive: isActive ?? this.isActive,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
