import 'package:medipulse_ai/features/gamification/domain/entities/achievement.dart';

class AchievementModel extends Achievement {

  factory AchievementModel.fromEntity(Achievement achievement) {
    return AchievementModel(
      id: achievement.id,
      title: achievement.title,
      description: achievement.description,
      category: achievement.category,
      icon: achievement.icon,
      points: achievement.points,
      requirement: achievement.requirement,
      targetValue: achievement.targetValue,
      isUnlocked: achievement.isUnlocked,
      unlockedAt: achievement.unlockedAt,
      progress: achievement.progress,
      createdAt: achievement.createdAt,
      updatedAt: achievement.updatedAt,
    );
  }
  const AchievementModel({
    required super.id,
    required super.title,
    required super.description,
    required super.category,
    required super.icon,
    required super.points,
    required super.requirement,
    required super.targetValue,
    required super.isUnlocked,
    super.unlockedAt,
    required super.progress,
    required super.createdAt,
    required super.updatedAt,
  });

  factory AchievementModel.fromJson(Map<String, dynamic> json) {
    return AchievementModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      icon: json['icon'] as String,
      points: json['points'] as int,
      requirement: json['requirement'] as String,
      targetValue: json['target_value'] as int,
      isUnlocked: json['is_unlocked'] as bool? ?? false,
      unlockedAt: json['unlocked_at'] != null
          ? DateTime.parse(json['unlocked_at'] as String)
          : null,
      progress: json['progress'] as int? ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'icon': icon,
      'points': points,
      'requirement': requirement,
      'target_value': targetValue,
      'is_unlocked': isUnlocked,
      'unlocked_at': unlockedAt?.toIso8601String(),
      'progress': progress,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  Achievement toEntity() {
    return Achievement(
      id: id,
      title: title,
      description: description,
      category: category,
      icon: icon,
      points: points,
      requirement: requirement,
      targetValue: targetValue,
      isUnlocked: isUnlocked,
      unlockedAt: unlockedAt,
      progress: progress,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
