import 'package:equatable/equatable.dart';

class AdherenceSummary extends Equatable {

  const AdherenceSummary({
    required this.profileId,
    required this.startDate,
    required this.endDate,
    required this.totalDays,
    required this.daysWithMedicine,
    required this.daysWithoutMedicine,
    required this.overallAdherence,
    required this.currentStreak,
    required this.longestStreak,
    required this.perfectDays,
    required this.goodDays,
    required this.fairDays,
    required this.poorDays,
    required this.totalDosesScheduled,
    required this.totalDosesTaken,
    required this.totalDosesMissed,
    required this.totalDosesDelayed,
  });
  final String profileId;
  final DateTime startDate;
  final DateTime endDate;
  final int totalDays;
  final int daysWithMedicine;
  final int daysWithoutMedicine;
  final double overallAdherence;
  final int currentStreak;
  final int longestStreak;
  final int perfectDays;
  final int goodDays;
  final int fairDays;
  final int poorDays;
  final int totalDosesScheduled;
  final int totalDosesTaken;
  final int totalDosesMissed;
  final int totalDosesDelayed;

  @override
  List<Object?> get props => [
        profileId,
        startDate,
        endDate,
        totalDays,
        daysWithMedicine,
        daysWithoutMedicine,
        overallAdherence,
        currentStreak,
        longestStreak,
        perfectDays,
        goodDays,
        fairDays,
        poorDays,
        totalDosesScheduled,
        totalDosesTaken,
        totalDosesMissed,
        totalDosesDelayed,
      ];

  double get doseAdherencePercentage {
    if (totalDosesScheduled == 0) return 0.0;
    return (totalDosesTaken / totalDosesScheduled) * 100;
  }

  String get overallLevel {
    if (overallAdherence >= 95) return 'Excellent';
    if (overallAdherence >= 80) return 'Good';
    if (overallAdherence >= 60) return 'Fair';
    return 'Needs Improvement';
  }

  bool get isExcellent => overallAdherence >= 95;
  bool get isGood => overallAdherence >= 80;
  bool get isFair => overallAdherence >= 60;
}
