import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/caregiver/domain/entities/caregiver_link.dart';
import 'package:medipulse_ai/features/caregiver/domain/repositories/caregiver_repository.dart';

class GetCaregiverLinksUseCase {

  GetCaregiverLinksUseCase(this.repository);
  final CaregiverRepository repository;

  Future<Either<ApiException, List<CaregiverLink>>> call(String profileId) {
    return repository.getCaregiverLinks(profileId);
  }
}

class GetLinkedProfilesUseCase {

  GetLinkedProfilesUseCase(this.repository);
  final CaregiverRepository repository;

  Future<Either<ApiException, List<CaregiverLink>>> call(
    String caregiverUserId,
  ) {
    return repository.getLinkedProfiles(caregiverUserId);
  }
}
