import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/adherence/data/datasources/adherence_local_datasource.dart';
import 'package:medipulse_ai/features/adherence/data/datasources/adherence_remote_datasource.dart';
import 'package:medipulse_ai/features/adherence/data/models/adherence_record_model.dart';
import 'package:medipulse_ai/features/adherence/data/models/streak_model.dart';
import 'package:medipulse_ai/features/adherence/domain/entities/adherence_record.dart';
import 'package:medipulse_ai/features/adherence/domain/entities/adherence_summary.dart';
import 'package:medipulse_ai/features/adherence/domain/entities/streak.dart';
import 'package:medipulse_ai/features/adherence/domain/repositories/adherence_repository.dart';

class AdherenceRepositoryImpl implements AdherenceRepository {

  AdherenceRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final AdherenceRemoteDataSource remoteDataSource;
  final AdherenceLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, AdherenceRecord>> calculateAdherence(
    String profileId,
    DateTime date,
  ) async {
    try {
      final record = await remoteDataSource.calculateAdherence(profileId, date);
      await localDataSource.cacheAdherenceRecord(record);
      return Right(record.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, AdherenceRecord>> getAdherenceRecord(
    String recordId,
  ) async {
    try {
      final cachedRecord = await localDataSource.getCachedAdherenceRecord(recordId);
      if (cachedRecord != null) {
        return Right(cachedRecord.toEntity());
      }

      final record = await remoteDataSource.getAdherenceRecord(recordId);
      await localDataSource.cacheAdherenceRecord(record);
      return Right(record.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<AdherenceRecord>>> getAdherenceRecords(
    String profileId, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final records = await remoteDataSource.getAdherenceRecords(profileId,
          startDate: startDate, endDate: endDate);
      await localDataSource.cacheAdherenceRecords(records);
      return Right(records.map((r) => r.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, AdherenceRecord>> updateAdherenceRecord(
    AdherenceRecord record,
  ) async {
    try {
      final recordModel = AdherenceRecordModel.fromEntity(record);
      final updatedRecord = await remoteDataSource.updateAdherenceRecord(recordModel);
      await localDataSource.cacheAdherenceRecord(updatedRecord);
      return Right(updatedRecord.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, AdherenceSummary>> getAdherenceSummary(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final records = await remoteDataSource.getAdherenceRecords(profileId,
          startDate: startDate, endDate: endDate);

      final int totalDays = records.length;
      int perfectDays = 0;
      int goodDays = 0;
      int fairDays = 0;
      int poorDays = 0;
      int totalDosesScheduled = 0;
      int totalDosesTaken = 0;
      int totalDosesMissed = 0;
      int totalDosesDelayed = 0;
      double totalAdherence = 0;

      for (final record in records) {
        totalDosesScheduled += record.scheduledDoses;
        totalDosesTaken += record.takenDoses;
        totalDosesMissed += record.missedDoses;
        totalDosesDelayed += record.delayedDoses;
        totalAdherence += record.adherencePercentage;

        if (record.adherencePercentage >= 100) perfectDays++;
        else if (record.adherencePercentage >= 80) goodDays++;
        else if (record.adherencePercentage >= 50) fairDays++;
        else poorDays++;
      }

      final overallAdherence = totalDays > 0 ? totalAdherence / totalDays : 0;
      final currentStreak = (await remoteDataSource.getCurrentStreak(profileId)).days;
      final longestStreak = await _getLongestStreakCount(profileId);

      final summary = AdherenceSummary(
        profileId: profileId,
        startDate: startDate,
        endDate: endDate,
        totalDays: totalDays,
        daysWithMedicine: totalDays,
        daysWithoutMedicine: 0,
        overallAdherence: overallAdherence,
        currentStreak: currentStreak,
        longestStreak: longestStreak,
        perfectDays: perfectDays,
        goodDays: goodDays,
        fairDays: fairDays,
        poorDays: poorDays,
        totalDosesScheduled: totalDosesScheduled,
        totalDosesTaken: totalDosesTaken,
        totalDosesMissed: totalDosesMissed,
        totalDosesDelayed: totalDosesDelayed,
      );

      return Right(summary);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  Future<int> _getLongestStreakCount(String profileId) async {
    try {
      final streak = await remoteDataSource.getLongestStreak(profileId);
      return streak.days;
    } catch (e) {
      return 0;
    }
  }

  @override
  Future<Either<ApiException, AdherenceSummary>> getWeeklyAdherence(
    String profileId,
  ) async {
    final now = DateTime.now();
    final startDate = now.subtract(const Duration(days: 7));
    return getAdherenceSummary(profileId, startDate, now);
  }

  @override
  Future<Either<ApiException, AdherenceSummary>> getMonthlyAdherence(
    String profileId,
  ) async {
    final now = DateTime.now();
    final startDate = DateTime(now.year, now.month - 1, now.day);
    return getAdherenceSummary(profileId, startDate, now);
  }

  @override
  Future<Either<ApiException, Streak>> getCurrentStreak(String profileId) async {
    try {
      final streak = await remoteDataSource.getCurrentStreak(profileId);
      return Right(streak.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Streak>> getLongestStreak(String profileId) async {
    try {
      final streak = await remoteDataSource.getLongestStreak(profileId);
      return Right(streak.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Streak>>> getAllStreaks(String profileId) async {
    try {
      final streaks = await remoteDataSource.getAllStreaks(profileId);
      return Right(streaks.map((s) => s.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Streak>> startStreak(
    String profileId,
    String type,
  ) async {
    try {
      final streak = await remoteDataSource.startStreak(profileId, type);
      return Right(streak.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Streak>> breakStreak(String streakId) async {
    try {
      final streak = await remoteDataSource.breakStreak(streakId);
      return Right(streak.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, AdherenceRecord>> getMedicineAdherence(
    String medicineId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      // This would need to be implemented with medicine-specific queries
      // For now, return a placeholder
      return Left(const ApiException(message: 'Not implemented yet'));
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getAdherenceInsights(
    String profileId,
  ) async {
    try {
      final weekly = await getWeeklyAdherence(profileId);
      final monthly = await getMonthlyAdherence(profileId);
      final currentStreak = await getCurrentStreak(profileId);

      return weekly.fold(
        (error) => Left(error),
        (weeklySummary) => monthly.fold(
          (error) => Left(error),
          (monthlySummary) => currentStreak.fold(
            (error) => Left(error),
            (streak) => Right({
              'weekly_adherence': weeklySummary.overallAdherence,
              'monthly_adherence': monthlySummary.overallAdherence,
              'current_streak': streak.days,
              'longest_streak': weeklySummary.longestStreak,
              'perfect_days_this_week': weeklySummary.perfectDays,
              'missed_doses_this_week': weeklySummary.totalDosesMissed,
              'adherence_trend': _calculateTrend(weeklySummary, monthlySummary),
            }),
          ),
        ),
      );
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  String _calculateTrend(AdherenceSummary weekly, AdherenceSummary monthly) {
    if (weekly.overallAdherence > monthly.overallAdherence) return 'improving';
    if (weekly.overallAdherence < monthly.overallAdherence) return 'declining';
    return 'stable';
  }

  @override
  Future<Either<ApiException, List<String>>> getMissedMedicines(
    String profileId,
    DateTime date,
  ) async {
    try {
      final record = await calculateAdherence(profileId, date);
      return record.fold(
        (error) => Left(error),
        (r) => Right(<String>[]), // Would need medicine names from intakes
      );
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<String>>> getRiskFactors(
    String profileId,
  ) async {
    try {
      final insights = await getAdherenceInsights(profileId);
      return insights.fold(
        (error) => Left(error),
        (insights) {
          final riskFactors = <String>[];
          if (insights['weekly_adherence'] < 80) {
            riskFactors.add('Low adherence rate');
          }
          if (insights['missed_doses_this_week'] > 3) {
            riskFactors.add('Frequent missed doses');
          }
          if (insights['adherence_trend'] == 'declining') {
            riskFactors.add('Declining adherence trend');
          }
          return Right(riskFactors);
        },
      );
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
