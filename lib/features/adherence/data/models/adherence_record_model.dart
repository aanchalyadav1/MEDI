import 'package:medipulse_ai/features/adherence/domain/entities/adherence_record.dart';

class AdherenceRecordModel extends AdherenceRecord {

  factory AdherenceRecordModel.fromEntity(AdherenceRecord record) {
    return AdherenceRecordModel(
      id: record.id,
      profileId: record.profileId,
      medicineId: record.medicineId,
      date: record.date,
      scheduledDoses: record.scheduledDoses,
      takenDoses: record.takenDoses,
      missedDoses: record.missedDoses,
      delayedDoses: record.delayedDoses,
      skippedDoses: record.skippedDoses,
      adherencePercentage: record.adherencePercentage,
      streakStatus: record.streakStatus,
      currentStreak: record.currentStreak,
      longestStreak: record.longestStreak,
      createdAt: record.createdAt,
      updatedAt: record.updatedAt,
    );
  }
  const AdherenceRecordModel({
    required super.id,
    required super.profileId,
    super.medicineId,
    required super.date,
    required super.scheduledDoses,
    required super.takenDoses,
    required super.missedDoses,
    required super.delayedDoses,
    required super.skippedDoses,
    required super.adherencePercentage,
    required super.streakStatus,
    required super.currentStreak,
    required super.longestStreak,
    required super.createdAt,
    required super.updatedAt,
  });

  factory AdherenceRecordModel.fromJson(Map<String, dynamic> json) {
    return AdherenceRecordModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      medicineId: json['medicine_id'] as String?,
      date: DateTime.parse(json['date'] as String),
      scheduledDoses: json['scheduled_doses'] as int,
      takenDoses: json['taken_doses'] as int,
      missedDoses: json['missed_doses'] as int,
      delayedDoses: json['delayed_doses'] as int,
      skippedDoses: json['skipped_doses'] as int,
      adherencePercentage: (json['adherence_percentage'] as num).toDouble(),
      streakStatus: json['streak_status'] as String? ?? 'active',
      currentStreak: json['current_streak'] as int? ?? 0,
      longestStreak: json['longest_streak'] as int? ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'medicine_id': medicineId,
      'date': date.toIso8601String(),
      'scheduled_doses': scheduledDoses,
      'taken_doses': takenDoses,
      'missed_doses': missedDoses,
      'delayed_doses': delayedDoses,
      'skipped_doses': skippedDoses,
      'adherence_percentage': adherencePercentage,
      'streak_status': streakStatus,
      'current_streak': currentStreak,
      'longest_streak': longestStreak,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  AdherenceRecord toEntity() {
    return AdherenceRecord(
      id: id,
      profileId: profileId,
      medicineId: medicineId,
      date: date,
      scheduledDoses: scheduledDoses,
      takenDoses: takenDoses,
      missedDoses: missedDoses,
      delayedDoses: delayedDoses,
      skippedDoses: skippedDoses,
      adherencePercentage: adherencePercentage,
      streakStatus: streakStatus,
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
