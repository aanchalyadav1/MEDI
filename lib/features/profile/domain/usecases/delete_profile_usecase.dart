import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/profile/domain/repositories/profile_repository.dart';

class DeleteProfileUseCase {

  DeleteProfileUseCase(this.repository);
  final ProfileRepository repository;

  Future<Either<ApiException, void>> call(String profileId) {
    return repository.deleteProfile(profileId);
  }
}
