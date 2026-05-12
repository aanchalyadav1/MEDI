import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/medicine/domain/entities/medicine.dart';
import 'package:medipulse_ai/features/medicine/domain/entities/medicine_intake.dart';
import 'package:medipulse_ai/features/medicine/domain/entities/medicine_timing.dart';

abstract class MedicineRepository {
  // Medicine CRUD
  Future<Either<ApiException, Medicine>> addMedicine(Medicine medicine);

  Future<Either<ApiException, Medicine>> updateMedicine(Medicine medicine);

  Future<Either<ApiException, Medicine>> getMedicine(String medicineId);

  Future<Either<ApiException, List<Medicine>>> getMedicines(String profileId);

  Future<Either<ApiException, List<Medicine>>> getActiveMedicines(String profileId);

  Future<Either<ApiException, void>> deleteMedicine(String medicineId);

  Future<Either<ApiException, Medicine>> updateStock(
    String medicineId,
    int newStock,
  );

  // Medicine Timings
  Future<Either<ApiException, MedicineTiming>> addTiming(MedicineTiming timing);

  Future<Either<ApiException, MedicineTiming>> updateTiming(MedicineTiming timing);

  Future<Either<ApiException, List<MedicineTiming>>> getTimings(
    String medicineId,
  );

  Future<Either<ApiException, void>> deleteTiming(String timingId);

  // Medicine Intakes
  Future<Either<ApiException, MedicineIntake>> recordIntake(
    MedicineIntake intake,
  );

  Future<Either<ApiException, MedicineIntake>> updateIntake(
    MedicineIntake intake,
  );

  Future<Either<ApiException, List<MedicineIntake>>> getIntakes(
    String medicineId, {
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Either<ApiException, List<MedicineIntake>>> getIntakesByDate(
    String profileId,
    DateTime date,
  );

  Future<Either<ApiException, List<MedicineIntake>>> getPendingIntakes(
    String profileId,
  );

  Future<Either<ApiException, List<MedicineIntake>>> getTodayIntakes(
    String profileId,
  );

  Future<Either<ApiException, void>> deleteIntake(String intakeId);

  // Refill Management
  Future<Either<ApiException, List<Medicine>>> getMedicinesNeedingRefill(
    String profileId,
  );

  Future<Either<ApiException, void>> markRefilled(
    String medicineId,
    int newQuantity,
  );
}
