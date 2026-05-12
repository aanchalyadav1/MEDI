import 'package:equatable/equatable.dart';

class MealLog extends Equatable {

  const MealLog({
    required this.id,
    required this.profileId,
    required this.mealId,
    required this.date,
    required this.mealType,
    required this.caloriesConsumed,
    required this.proteinConsumed,
    required this.carbsConsumed,
    required this.fatConsumed,
    this.notes,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String mealId;
  final DateTime date;
  final String mealType;
  final int caloriesConsumed;
  final double proteinConsumed;
  final double carbsConsumed;
  final double fatConsumed;
  final String? notes;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        mealId,
        date,
        mealType,
        caloriesConsumed,
        proteinConsumed,
        carbsConsumed,
        fatConsumed,
        notes,
        imageUrl,
        createdAt,
        updatedAt,
  ];

  bool get isBreakfast => mealType == 'breakfast';
  bool get isLunch => mealType == 'lunch';
  bool get isDinner => mealType == 'dinner';
  bool get isSnack => mealType == 'snack';
  bool get hasNotes => notes != null && notes!.isNotEmpty;
  bool get hasImage => imageUrl != null && imageUrl!.isNotEmpty;

  MealLog copyWith({
    String? id,
    String? profileId,
    String? mealId,
    DateTime? date,
    String? mealType,
    int? caloriesConsumed,
    double? proteinConsumed,
    double? carbsConsumed,
    double? fatConsumed,
    String? notes,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MealLog(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      mealId: mealId ?? this.mealId,
      date: date ?? this.date,
      mealType: mealType ?? this.mealType,
      caloriesConsumed: caloriesConsumed ?? this.caloriesConsumed,
      proteinConsumed: proteinConsumed ?? this.proteinConsumed,
      carbsConsumed: carbsConsumed ?? this.carbsConsumed,
      fatConsumed: fatConsumed ?? this.fatConsumed,
      notes: notes ?? this.notes,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
