import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/caregiver/domain/entities/caregiver_request.dart';
import 'package:medipulse_ai/features/caregiver/domain/repositories/caregiver_repository.dart';

class SendCaregiverRequestUseCase {

  SendCaregiverRequestUseCase(this.repository);
  final CaregiverRepository repository;

  Future<Either<ApiException, CaregiverRequest>> call(
    CaregiverRequest request,
  ) {
    return repository.sendCaregiverRequest(request);
  }
}
