import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/medicine/domain/entities/medicine_intake.dart';
import 'package:medipulse_ai/features/medicine/domain/repositories/medicine_repository.dart';

class RecordIntakeUseCase {

  RecordIntakeUseCase(this.repository);
  final MedicineRepository repository;

  Future<Either<ApiException, MedicineIntake>> call(MedicineIntake intake) {
    return repository.recordIntake(intake);
  }
}
