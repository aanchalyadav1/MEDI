import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/organization/domain/entities/organization_patient.dart';
import 'package:medipulse_ai/features/organization/domain/repositories/organization_repository.dart';

class GetOrganizationPatientsUseCase {

  GetOrganizationPatientsUseCase(this.repository);
  final OrganizationRepository repository;

  Future<Either<ApiException, List<OrganizationPatient>>> call(String orgId) {
    return repository.getPatients(orgId);
  }
}
