import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/medicine/data/models/medicine_intake_model.dart';
import 'package:medipulse_ai/features/medicine/data/models/medicine_model.dart';
import 'package:medipulse_ai/features/medicine/data/models/medicine_timing_model.dart';

abstract class MedicineLocalDataSource {
  Future<void> cacheMedicine(MedicineModel medicine);
  Future<MedicineModel?> getCachedMedicine(String medicineId);
  Future<void> cacheMedicines(List<MedicineModel> medicines);
  Future<List<MedicineModel>> getCachedMedicines(String profileId);
  Future<void> clearCachedMedicine(String medicineId);
  Future<void> clearAllCachedMedicines();
  Future<void> cacheIntake(MedicineIntakeModel intake);
  Future<MedicineIntakeModel?> getCachedIntake(String intakeId);
  Future<void> cacheIntakes(List<MedicineIntakeModel> intakes);
  Future<List<MedicineIntakeModel>> getCachedIntakes(String profileId);
  Future<void> clearCachedIntake(String intakeId);
  Future<void> clearAllCachedIntakes();
}

class MedicineLocalDataSourceImpl implements MedicineLocalDataSource {

  MedicineLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _medicinesBoxName = 'medicines_cache';
  static const String _intakesBoxName = 'intakes_cache';
  static const String _medicinePrefix = 'medicine_';
  static const String _userMedicinesPrefix = 'user_medicines_';
  static const String _intakePrefix = 'intake_';
  static const String _userIntakesPrefix = 'user_intakes_';

  @override
  Future<void> cacheMedicine(MedicineModel medicine) async {
    try {
      final box = await hive.openBox(_medicinesBoxName);
      await box.put('$_medicinePrefix${medicine.id}', medicine.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<MedicineModel?> getCachedMedicine(String medicineId) async {
    try {
      final box = await hive.openBox(_medicinesBoxName);
      final medicineData = box.get('$_medicinePrefix$medicineId');
      if (medicineData == null) return null;
      return MedicineModel.fromJson(medicineData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheMedicines(List<MedicineModel> medicines) async {
    try {
      final box = await hive.openBox(_medicinesBoxName);
      final profileId = medicines.first.profileId;
      final medicineIds = medicines.map((m) => m.id).toList();
      await box.put('$_userMedicinesPrefix$profileId', medicineIds);
      
      for (final medicine in medicines) {
        await cacheMedicine(medicine);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<MedicineModel>> getCachedMedicines(String profileId) async {
    try {
      final box = await hive.openBox(_medicinesBoxName);
      final medicineIds = box.get('$_userMedicinesPrefix$profileId') as List?;
      if (medicineIds == null) return [];
      
      final medicines = <MedicineModel>[];
      for (final medicineId in medicineIds) {
        final medicine = await getCachedMedicine(medicineId as String);
        if (medicine != null) {
          medicines.add(medicine);
        }
      }
      return medicines;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedMedicine(String medicineId) async {
    try {
      final box = await hive.openBox(_medicinesBoxName);
      await box.delete('$_medicinePrefix$medicineId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedMedicines() async {
    try {
      final box = await hive.openBox(_medicinesBoxName);
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> cacheIntake(MedicineIntakeModel intake) async {
    try {
      final box = await hive.openBox(_intakesBoxName);
      await box.put('$_intakePrefix${intake.id}', intake.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<MedicineIntakeModel?> getCachedIntake(String intakeId) async {
    try {
      final box = await hive.openBox(_intakesBoxName);
      final intakeData = box.get('$_intakePrefix$intakeId');
      if (intakeData == null) return null;
      return MedicineIntakeModel.fromJson(intakeData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheIntakes(List<MedicineIntakeModel> intakes) async {
    try {
      final box = await hive.openBox(_intakesBoxName);
      if (intakes.isEmpty) return;
      
      final profileId = intakes.first.medicineId;
      final intakeIds = intakes.map((i) => i.id).toList();
      await box.put('$_userIntakesPrefix$profileId', intakeIds);
      
      for (final intake in intakes) {
        await cacheIntake(intake);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<MedicineIntakeModel>> getCachedIntakes(String profileId) async {
    try {
      final box = await hive.openBox(_intakesBoxName);
      final intakeIds = box.get('$_userIntakesPrefix$profileId') as List?;
      if (intakeIds == null) return [];
      
      final intakes = <MedicineIntakeModel>[];
      for (final intakeId in intakeIds) {
        final intake = await getCachedIntake(intakeId as String);
        if (intake != null) {
          intakes.add(intake);
        }
      }
      return intakes;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedIntake(String intakeId) async {
    try {
      final box = await hive.openBox(_intakesBoxName);
      await box.delete('$_intakePrefix$intakeId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedIntakes() async {
    try {
      final box = await hive.openBox(_intakesBoxName);
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }
}
