import 'package:equatable/equatable.dart';

class UserPoints extends Equatable {

  const UserPoints({
    required this.id,
    required this.profileId,
    required this.totalPoints,
    required this.availablePoints,
    required this.redeemedPoints,
    required this.level,
    required this.xpToNextLevel,
    required this.lastUpdated,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final int totalPoints;
  final int availablePoints;
  final int redeemedPoints;
  final int level;
  final int xpToNextLevel;
  final DateTime lastUpdated;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        totalPoints,
        availablePoints,
        redeemedPoints,
        level,
        xpToNextLevel,
        lastUpdated,
        createdAt,
        updatedAt,
  ];

  double get progressToNextLevel => xpToNextLevel > 0 ? (totalPoints % xpToNextLevel) / xpToNextLevel : 0;
  bool get canLevelUp => totalPoints >= (level * xpToNextLevel);

  UserPoints copyWith({
    String? id,
    String? profileId,
    int? totalPoints,
    int? availablePoints,
    int? redeemedPoints,
    int? level,
    int? xpToNextLevel,
    DateTime? lastUpdated,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserPoints(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      totalPoints: totalPoints ?? this.totalPoints,
      availablePoints: availablePoints ?? this.availablePoints,
      redeemedPoints: redeemedPoints ?? this.redeemedPoints,
      level: level ?? this.level,
      xpToNextLevel: xpToNextLevel ?? this.xpToNextLevel,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
