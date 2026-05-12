import 'package:medipulse_ai/features/adherence/domain/entities/streak.dart';

class StreakModel extends Streak {

  factory StreakModel.fromEntity(Streak streak) {
    return StreakModel(
      id: streak.id,
      profileId: streak.profileId,
      startDate: streak.startDate,
      endDate: streak.endDate,
      days: streak.days,
      type: streak.type,
      isActive: streak.isActive,
      createdAt: streak.createdAt,
    );
  }
  const StreakModel({
    required super.id,
    required super.profileId,
    required super.startDate,
    super.endDate,
    required super.days,
    required super.type,
    required super.isActive,
    required super.createdAt,
  });

  factory StreakModel.fromJson(Map<String, dynamic> json) {
    return StreakModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: json['end_date'] != null
          ? DateTime.parse(json['end_date'] as String)
          : null,
      days: json['days'] as int,
      type: json['type'] as String,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'days': days,
      'type': type,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
    };
  }

  @override
  Streak toEntity() {
    return Streak(
      id: id,
      profileId: profileId,
      startDate: startDate,
      endDate: endDate,
      days: days,
      type: type,
      isActive: isActive,
      createdAt: createdAt,
    );
  }
}
