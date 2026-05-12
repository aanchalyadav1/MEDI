import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/medicine/domain/entities/medicine.dart';
import 'package:medipulse_ai/features/medicine/domain/repositories/medicine_repository.dart';

class CheckRefillUseCase {

  CheckRefillUseCase(this.repository);
  final MedicineRepository repository;

  Future<Either<ApiException, List<Medicine>>> call(String profileId) {
    return repository.getMedicinesNeedingRefill(profileId);
  }
}
