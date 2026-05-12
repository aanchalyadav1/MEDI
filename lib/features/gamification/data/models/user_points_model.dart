import 'package:medipulse_ai/features/gamification/domain/entities/user_points.dart';

class UserPointsModel extends UserPoints {

  factory UserPointsModel.fromEntity(UserPoints points) {
    return UserPointsModel(
      id: points.id,
      profileId: points.profileId,
      totalPoints: points.totalPoints,
      availablePoints: points.availablePoints,
      redeemedPoints: points.redeemedPoints,
      level: points.level,
      xpToNextLevel: points.xpToNextLevel,
      lastUpdated: points.lastUpdated,
      createdAt: points.createdAt,
      updatedAt: points.updatedAt,
    );
  }
  const UserPointsModel({
    required super.id,
    required super.profileId,
    required super.totalPoints,
    required super.availablePoints,
    required super.redeemedPoints,
    required super.level,
    required super.xpToNextLevel,
    required super.lastUpdated,
    required super.createdAt,
    required super.updatedAt,
  });

  factory UserPointsModel.fromJson(Map<String, dynamic> json) {
    return UserPointsModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      totalPoints: json['total_points'] as int,
      availablePoints: json['available_points'] as int,
      redeemedPoints: json['redeemed_points'] as int? ?? 0,
      level: json['level'] as int? ?? 1,
      xpToNextLevel: json['xp_to_next_level'] as int? ?? 100,
      lastUpdated: DateTime.parse(json['last_updated'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'total_points': totalPoints,
      'available_points': availablePoints,
      'redeemed_points': redeemedPoints,
      'level': level,
      'xp_to_next_level': xpToNextLevel,
      'last_updated': lastUpdated.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  UserPoints toEntity() {
    return UserPoints(
      id: id,
      profileId: profileId,
      totalPoints: totalPoints,
      availablePoints: availablePoints,
      redeemedPoints: redeemedPoints,
      level: level,
      xpToNextLevel: xpToNextLevel,
      lastUpdated: lastUpdated,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
