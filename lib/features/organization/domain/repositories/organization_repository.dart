import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/organization/domain/entities/organization.dart';
import 'package:medipulse_ai/features/organization/domain/entities/organization_member.dart';
import 'package:medipulse_ai/features/organization/domain/entities/organization_patient.dart';

abstract class OrganizationRepository {
  // Organization CRUD
  Future<Either<ApiException, Organization>> createOrganization(
    Organization organization,
  );

  Future<Either<ApiException, Organization>> updateOrganization(
    Organization organization,
  );

  Future<Either<ApiException, Organization>> getOrganization(String orgId);

  Future<Either<ApiException, List<Organization>>> getOrganizationsByUser(
    String userId,
  );

  Future<Either<ApiException, void>> deleteOrganization(String orgId);

  // Organization Members
  Future<Either<ApiException, OrganizationMember>> addMember(
    OrganizationMember member,
  );

  Future<Either<ApiException, OrganizationMember>> updateMember(
    OrganizationMember member,
  );

  Future<Either<ApiException, OrganizationMember>> getMember(String memberId);

  Future<Either<ApiException, List<OrganizationMember>>> getMembers(
    String orgId,
  );

  Future<Either<ApiException, void>> removeMember(String memberId);

  Future<Either<ApiException, void>> updateMemberPermissions(
    String memberId,
    Map<String, dynamic> permissions,
  );

  // Organization Patients
  Future<Either<ApiException, OrganizationPatient>> addPatient(
    OrganizationPatient patient,
  );

  Future<Either<ApiException, OrganizationPatient>> updatePatient(
    OrganizationPatient patient,
  );

  Future<Either<ApiException, OrganizationPatient>> getPatient(String patientId);

  Future<Either<ApiException, List<OrganizationPatient>>> getPatients(
    String orgId,
  );

  Future<Either<ApiException, List<OrganizationPatient>>> getPatientsByStaff(
    String staffId,
  );

  Future<Either<ApiException, void>> removePatient(String patientId);

  Future<Either<ApiException, OrganizationPatient>> assignDoctor(
    String patientId,
    String doctorId,
  );

  Future<Either<ApiException, OrganizationPatient>> assignNurse(
    String patientId,
    String nurseId,
  );

  // Organization Analytics
  Future<Either<ApiException, Map<String, dynamic>>> getOrganizationAnalytics(
    String orgId,
  );

  Future<Either<ApiException, Map<String, dynamic>>> getPatientStats(
    String orgId,
  );

  Future<Either<ApiException, Map<String, dynamic>>> getStaffStats(
    String orgId,
  );
}
