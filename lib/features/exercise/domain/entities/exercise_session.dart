import 'package:equatable/equatable.dart';

class ExerciseSession extends Equatable {

  const ExerciseSession({
    required this.id,
    required this.profileId,
    required this.planId,
    required this.exerciseId,
    required this.scheduledDate,
    this.startedAt,
    this.completedAt,
    required this.durationMinutes,
    required this.caloriesBurned,
    required this.status,
    this.notes,
    this.intensityRating,
    this.satisfactionRating,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String planId;
  final String exerciseId;
  final DateTime scheduledDate;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final int durationMinutes;
  final int caloriesBurned;
  final String status;
  final String? notes;
  final int? intensityRating;
  final int? satisfactionRating;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        planId,
        exerciseId,
        scheduledDate,
        startedAt,
        completedAt,
        durationMinutes,
        caloriesBurned,
        status,
        notes,
        intensityRating,
        satisfactionRating,
        createdAt,
        updatedAt,
  ];

  bool get isScheduled => status == 'scheduled';
  bool get isInProgress => status == 'in_progress';
  bool get isCompleted => status == 'completed';
  bool get isSkipped => status == 'skipped';
  bool get isCancelled => status == 'cancelled';
  bool get hasStarted => startedAt != null;
  bool get hasEnded => completedAt != null;
  bool get isOverdue => scheduledDate.isBefore(DateTime.now()) && !hasStarted;

  ExerciseSession copyWith({
    String? id,
    String? profileId,
    String? planId,
    String? exerciseId,
    DateTime? scheduledDate,
    DateTime? startedAt,
    DateTime? completedAt,
    int? durationMinutes,
    int? caloriesBurned,
    String? status,
    String? notes,
    int? intensityRating,
    int? satisfactionRating,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ExerciseSession(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      planId: planId ?? this.planId,
      exerciseId: exerciseId ?? this.exerciseId,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      intensityRating: intensityRating ?? this.intensityRating,
      satisfactionRating: satisfactionRating ?? this.satisfactionRating,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
