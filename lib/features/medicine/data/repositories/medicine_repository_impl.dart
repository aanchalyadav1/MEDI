import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/medicine/data/datasources/medicine_local_datasource.dart';
import 'package:medipulse_ai/features/medicine/data/datasources/medicine_remote_datasource.dart';
import 'package:medipulse_ai/features/medicine/data/models/medicine_intake_model.dart';
import 'package:medipulse_ai/features/medicine/data/models/medicine_model.dart';
import 'package:medipulse_ai/features/medicine/data/models/medicine_timing_model.dart';
import 'package:medipulse_ai/features/medicine/domain/entities/medicine.dart';
import 'package:medipulse_ai/features/medicine/domain/entities/medicine_intake.dart';
import 'package:medipulse_ai/features/medicine/domain/entities/medicine_timing.dart';
import 'package:medipulse_ai/features/medicine/domain/repositories/medicine_repository.dart';

class MedicineRepositoryImpl implements MedicineRepository {

  MedicineRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final MedicineRemoteDataSource remoteDataSource;
  final MedicineLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, Medicine>> addMedicine(Medicine medicine) async {
    try {
      final medicineModel = MedicineModel.fromEntity(medicine);
      final addedMedicine = await remoteDataSource.addMedicine(medicineModel);
      await localDataSource.cacheMedicine(addedMedicine);
      return Right(addedMedicine.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Medicine>> updateMedicine(Medicine medicine) async {
    try {
      final medicineModel = MedicineModel.fromEntity(medicine);
      final updatedMedicine = await remoteDataSource.updateMedicine(medicineModel);
      await localDataSource.cacheMedicine(updatedMedicine);
      return Right(updatedMedicine.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Medicine>> getMedicine(String medicineId) async {
    try {
      final cachedMedicine = await localDataSource.getCachedMedicine(medicineId);
      if (cachedMedicine != null) {
        return Right(cachedMedicine.toEntity());
      }

      final medicine = await remoteDataSource.getMedicine(medicineId);
      await localDataSource.cacheMedicine(medicine);
      return Right(medicine.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Medicine>>> getMedicines(
    String profileId,
  ) async {
    try {
      final cachedMedicines = await localDataSource.getCachedMedicines(profileId);
      if (cachedMedicines.isNotEmpty) {
        return Right(cachedMedicines.map((m) => m.toEntity()).toList());
      }

      final medicines = await remoteDataSource.getMedicines(profileId);
      await localDataSource.cacheMedicines(medicines);
      return Right(medicines.map((m) => m.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Medicine>>> getActiveMedicines(
    String profileId,
  ) async {
    try {
      final medicines = await remoteDataSource.getActiveMedicines(profileId);
      return Right(medicines.map((m) => m.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteMedicine(String medicineId) async {
    try {
      await remoteDataSource.deleteMedicine(medicineId);
      await localDataSource.clearCachedMedicine(medicineId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Medicine>> updateStock(
    String medicineId,
    int newStock,
  ) async {
    try {
      final medicine = await remoteDataSource.updateStock(medicineId, newStock);
      await localDataSource.cacheMedicine(medicine);
      return Right(medicine.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, MedicineTiming>> addTiming(
    MedicineTiming timing,
  ) async {
    try {
      final timingModel = MedicineTimingModel.fromEntity(timing);
      final addedTiming = await remoteDataSource.addTiming(timingModel);
      return Right(addedTiming.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, MedicineTiming>> updateTiming(
    MedicineTiming timing,
  ) async {
    try {
      final timingModel = MedicineTimingModel.fromEntity(timing);
      final updatedTiming = await remoteDataSource.updateTiming(timingModel);
      return Right(updatedTiming.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<MedicineTiming>>> getTimings(
    String medicineId,
  ) async {
    try {
      final timings = await remoteDataSource.getTimings(medicineId);
      return Right(timings.map((t) => t.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteTiming(String timingId) async {
    try {
      await remoteDataSource.deleteTiming(timingId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, MedicineIntake>> recordIntake(
    MedicineIntake intake,
  ) async {
    try {
      final intakeModel = MedicineIntakeModel.fromEntity(intake);
      final recordedIntake = await remoteDataSource.recordIntake(intakeModel);
      await localDataSource.cacheIntake(recordedIntake);
      return Right(recordedIntake.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, MedicineIntake>> updateIntake(
    MedicineIntake intake,
  ) async {
    try {
      final intakeModel = MedicineIntakeModel.fromEntity(intake);
      final updatedIntake = await remoteDataSource.updateIntake(intakeModel);
      await localDataSource.cacheIntake(updatedIntake);
      return Right(updatedIntake.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<MedicineIntake>>> getIntakes(
    String medicineId, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final intakes = await remoteDataSource.getIntakes(medicineId,
          startDate: startDate, endDate: endDate);
      return Right(intakes.map((i) => i.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<MedicineIntake>>> getIntakesByDate(
    String profileId,
    DateTime date,
  ) async {
    try {
      final intakes = await remoteDataSource.getIntakesByDate(profileId, date);
      return Right(intakes.map((i) => i.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<MedicineIntake>>> getPendingIntakes(
    String profileId,
  ) async {
    try {
      final intakes = await remoteDataSource.getPendingIntakes(profileId);
      return Right(intakes.map((i) => i.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<MedicineIntake>>> getTodayIntakes(
    String profileId,
  ) async {
    try {
      final intakes = await remoteDataSource.getTodayIntakes(profileId);
      return Right(intakes.map((i) => i.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteIntake(String intakeId) async {
    try {
      await remoteDataSource.deleteIntake(intakeId);
      await localDataSource.clearCachedIntake(intakeId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Medicine>>> getMedicinesNeedingRefill(
    String profileId,
  ) async {
    try {
      final medicines = await remoteDataSource.getMedicinesNeedingRefill(profileId);
      return Right(medicines.map((m) => m.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> markRefilled(
    String medicineId,
    int newQuantity,
  ) async {
    try {
      await remoteDataSource.markRefilled(medicineId, newQuantity);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
