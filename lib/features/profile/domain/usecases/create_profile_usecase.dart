import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/profile/domain/entities/patient_profile.dart';
import 'package:medipulse_ai/features/profile/domain/repositories/profile_repository.dart';

class CreateProfileUseCase {

  CreateProfileUseCase(this.repository);
  final ProfileRepository repository;

  Future<Either<ApiException, PatientProfile>> call(
    PatientProfile profile,
  ) {
    return repository.createProfile(profile);
  }
}
