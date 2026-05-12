import 'package:medipulse_ai/features/gamification/domain/entities/reward.dart';

class RewardModel extends Reward {

  factory RewardModel.fromEntity(Reward reward) {
    return RewardModel(
      id: reward.id,
      name: reward.name,
      description: reward.description,
      type: reward.type,
      pointsCost: reward.pointsCost,
      imageUrl: reward.imageUrl,
      isActive: reward.isActive,
      maxRedemptions: reward.maxRedemptions,
      createdAt: reward.createdAt,
      updatedAt: reward.updatedAt,
    );
  }
  const RewardModel({
    required super.id,
    required super.name,
    required super.description,
    required super.type,
    required super.pointsCost,
    super.imageUrl,
    required super.isActive,
    super.maxRedemptions,
    required super.createdAt,
    required super.updatedAt,
  });

  factory RewardModel.fromJson(Map<String, dynamic> json) {
    return RewardModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      type: json['type'] as String,
      pointsCost: json['points_cost'] as int,
      imageUrl: json['image_url'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      maxRedemptions: json['max_redemptions'] as int?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'type': type,
      'points_cost': pointsCost,
      'image_url': imageUrl,
      'is_active': isActive,
      'max_redemptions': maxRedemptions,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  Reward toEntity() {
    return Reward(
      id: id,
      name: name,
      description: description,
      type: type,
      pointsCost: pointsCost,
      imageUrl: imageUrl,
      isActive: isActive,
      maxRedemptions: maxRedemptions,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
