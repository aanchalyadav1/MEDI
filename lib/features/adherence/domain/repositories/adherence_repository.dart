import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/adherence/domain/entities/adherence_record.dart';
import 'package:medipulse_ai/features/adherence/domain/entities/adherence_summary.dart';
import 'package:medipulse_ai/features/adherence/domain/entities/streak.dart';

abstract class AdherenceRepository {
  // Adherence Records
  Future<Either<ApiException, AdherenceRecord>> calculateAdherence(
    String profileId,
    DateTime date,
  );

  Future<Either<ApiException, AdherenceRecord>> getAdherenceRecord(
    String recordId,
  );

  Future<Either<ApiException, List<AdherenceRecord>>> getAdherenceRecords(
    String profileId, {
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<ApiException, AdherenceRecord>> updateAdherenceRecord(
    AdherenceRecord record,
  );

  // Adherence Summary
  Future<Either<ApiException, AdherenceSummary>> getAdherenceSummary(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  );

  Future<Either<ApiException, AdherenceSummary>> getWeeklyAdherence(
    String profileId,
  );

  Future<Either<ApiException, AdherenceSummary>> getMonthlyAdherence(
    String profileId,
  );

  // Streaks
  Future<Either<ApiException, Streak>> getCurrentStreak(String profileId);

  Future<Either<ApiException, Streak>> getLongestStreak(String profileId);

  Future<Either<ApiException, List<Streak>>> getAllStreaks(String profileId);

  Future<Either<ApiException, Streak>> startStreak(
    String profileId,
    String type,
  );

  Future<Either<ApiException, Streak>> breakStreak(String streakId);

  // Medicine-specific Adherence
  Future<Either<ApiException, AdherenceRecord>> getMedicineAdherence(
    String medicineId,
    DateTime startDate,
    DateTime endDate,
  );

  // Insights
  Future<Either<ApiException, Map<String, dynamic>>> getAdherenceInsights(
    String profileId,
  );

  Future<Either<ApiException, List<String>>> getMissedMedicines(
    String profileId,
    DateTime date,
  );

  Future<Either<ApiException, List<String>>> getRiskFactors(
    String profileId,
  );
}
