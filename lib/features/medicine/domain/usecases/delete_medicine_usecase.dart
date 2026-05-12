import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/medicine/domain/repositories/medicine_repository.dart';

class DeleteMedicineUseCase {

  DeleteMedicineUseCase(this.repository);
  final MedicineRepository repository;

  Future<Either<ApiException, void>> call(String medicineId) {
    return repository.deleteMedicine(medicineId);
  }
}
