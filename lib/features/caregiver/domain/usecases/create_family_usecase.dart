import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/caregiver/domain/repositories/caregiver_repository.dart';

class CreateFamilyUseCase {

  CreateFamilyUseCase(this.repository);
  final CaregiverRepository repository;

  Future<Either<ApiException, String>> call(String name) {
    return repository.createFamily(name);
  }
}
