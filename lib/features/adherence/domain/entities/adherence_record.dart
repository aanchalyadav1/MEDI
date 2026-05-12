import 'package:equatable/equatable.dart';

class AdherenceRecord extends Equatable {

  const AdherenceRecord({
    required this.id,
    required this.profileId,
    this.medicineId,
    required this.date,
    required this.scheduledDoses,
    required this.takenDoses,
    required this.missedDoses,
    required this.delayedDoses,
    required this.skippedDoses,
    required this.adherencePercentage,
    required this.streakStatus,
    required this.currentStreak,
    required this.longestStreak,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String? medicineId;
  final DateTime date;
  final int scheduledDoses;
  final int takenDoses;
  final int missedDoses;
  final int delayedDoses;
  final int skippedDoses;
  final double adherencePercentage;
  final String streakStatus;
  final int currentStreak;
  final int longestStreak;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        medicineId,
        date,
        scheduledDoses,
        takenDoses,
        missedDoses,
        delayedDoses,
        skippedDoses,
        adherencePercentage,
        streakStatus,
        currentStreak,
        longestStreak,
        createdAt,
        updatedAt,
      ];

  bool get isPerfect => adherencePercentage == 100;
  bool get isGood => adherencePercentage >= 80;
  bool get isFair => adherencePercentage >= 50;
  bool get isPoor => adherencePercentage < 50;
  bool get hasStreak => currentStreak > 0;
  bool get isStreakBroken => streakStatus == 'broken';
  bool get isStreakActive => streakStatus == 'active';

  String get adherenceLevel {
    if (isPerfect) return 'Perfect';
    if (isGood) return 'Good';
    if (isFair) return 'Fair';
    return 'Poor';
  }

  AdherenceRecord copyWith({
    String? id,
    String? profileId,
    String? medicineId,
    DateTime? date,
    int? scheduledDoses,
    int? takenDoses,
    int? missedDoses,
    int? delayedDoses,
    int? skippedDoses,
    double? adherencePercentage,
    String? streakStatus,
    int? currentStreak,
    int? longestStreak,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AdherenceRecord(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      medicineId: medicineId ?? this.medicineId,
      date: date ?? this.date,
      scheduledDoses: scheduledDoses ?? this.scheduledDoses,
      takenDoses: takenDoses ?? this.takenDoses,
      missedDoses: missedDoses ?? this.missedDoses,
      delayedDoses: delayedDoses ?? this.delayedDoses,
      skippedDoses: skippedDoses ?? this.skippedDoses,
      adherencePercentage: adherencePercentage ?? this.adherencePercentage,
      streakStatus: streakStatus ?? this.streakStatus,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
