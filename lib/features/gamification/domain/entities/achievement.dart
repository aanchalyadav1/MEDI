import 'package:equatable/equatable.dart';

class Achievement extends Equatable {

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
    required this.points,
    required this.requirement,
    required this.targetValue,
    required this.isUnlocked,
    this.unlockedAt,
    required this.progress,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String title;
  final String description;
  final String category;
  final String icon;
  final int points;
  final String requirement;
  final int targetValue;
  final bool isUnlocked;
  final DateTime? unlockedAt;
  final int progress;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        category,
        icon,
        points,
        requirement,
        targetValue,
        isUnlocked,
        unlockedAt,
        progress,
        createdAt,
        updatedAt,
  ];

  bool get isMedicine => category == 'medicine';
  bool get isExercise => category == 'exercise';
  bool get isDiet => category == 'diet';
  bool get isStreak => category == 'streak';
  bool get isSocial => category == 'social';
  bool get isComplete => progress >= targetValue;
  double get progressPercentage => targetValue > 0 ? (progress / targetValue) * 100 : 0;

  Achievement copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? icon,
    int? points,
    String? requirement,
    int? targetValue,
    bool? isUnlocked,
    DateTime? unlockedAt,
    int? progress,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Achievement(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      icon: icon ?? this.icon,
      points: points ?? this.points,
      requirement: requirement ?? this.requirement,
      targetValue: targetValue ?? this.targetValue,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      progress: progress ?? this.progress,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
