import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/profile/domain/entities/patient_profile.dart';
import 'package:medipulse_ai/features/profile/domain/repositories/profile_repository.dart';

class GetProfileUseCase {

  GetProfileUseCase(this.repository);
  final ProfileRepository repository;

  Future<Either<ApiException, PatientProfile>> call(String profileId) {
    return repository.getProfile(profileId);
  }
}

class GetUserProfilesUseCase {

  GetUserProfilesUseCase(this.repository);
  final ProfileRepository repository;

  Future<Either<ApiException, List<PatientProfile>>> call(String userId) {
    return repository.getUserProfiles(userId);
  }
}
