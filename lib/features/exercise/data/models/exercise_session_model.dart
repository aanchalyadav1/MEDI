import 'package:medipulse_ai/features/exercise/domain/entities/exercise_session.dart';

class ExerciseSessionModel extends ExerciseSession {

  factory ExerciseSessionModel.fromEntity(ExerciseSession session) {
    return ExerciseSessionModel(
      id: session.id,
      profileId: session.profileId,
      planId: session.planId,
      exerciseId: session.exerciseId,
      scheduledDate: session.scheduledDate,
      startedAt: session.startedAt,
      completedAt: session.completedAt,
      durationMinutes: session.durationMinutes,
      caloriesBurned: session.caloriesBurned,
      status: session.status,
      notes: session.notes,
      intensityRating: session.intensityRating,
      satisfactionRating: session.satisfactionRating,
      createdAt: session.createdAt,
      updatedAt: session.updatedAt,
    );
  }
  const ExerciseSessionModel({
    required super.id,
    required super.profileId,
    required super.planId,
    required super.exerciseId,
    required super.scheduledDate,
    super.startedAt,
    super.completedAt,
    required super.durationMinutes,
    required super.caloriesBurned,
    required super.status,
    super.notes,
    super.intensityRating,
    super.satisfactionRating,
    required super.createdAt,
    required super.updatedAt,
  });

  factory ExerciseSessionModel.fromJson(Map<String, dynamic> json) {
    return ExerciseSessionModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      planId: json['plan_id'] as String,
      exerciseId: json['exercise_id'] as String,
      scheduledDate: DateTime.parse(json['scheduled_date'] as String),
      startedAt: json['started_at'] != null
          ? DateTime.parse(json['started_at'] as String)
          : null,
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'] as String)
          : null,
      durationMinutes: json['duration_minutes'] as int,
      caloriesBurned: json['calories_burned'] as int,
      status: json['status'] as String,
      notes: json['notes'] as String?,
      intensityRating: json['intensity_rating'] as int?,
      satisfactionRating: json['satisfaction_rating'] as int?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'plan_id': planId,
      'exercise_id': exerciseId,
      'scheduled_date': scheduledDate.toIso8601String(),
      'started_at': startedAt?.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
      'duration_minutes': durationMinutes,
      'calories_burned': caloriesBurned,
      'status': status,
      'notes': notes,
      'intensity_rating': intensityRating,
      'satisfaction_rating': satisfactionRating,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  ExerciseSession toEntity() {
    return ExerciseSession(
      id: id,
      profileId: profileId,
      planId: planId,
      exerciseId: exerciseId,
      scheduledDate: scheduledDate,
      startedAt: startedAt,
      completedAt: completedAt,
      durationMinutes: durationMinutes,
      caloriesBurned: caloriesBurned,
      status: status,
      notes: notes,
      intensityRating: intensityRating,
      satisfactionRating: satisfactionRating,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
