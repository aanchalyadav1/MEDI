import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/organization/data/datasources/organization_local_datasource.dart';
import 'package:medipulse_ai/features/organization/data/datasources/organization_remote_datasource.dart';
import 'package:medipulse_ai/features/organization/data/models/organization_member_model.dart';
import 'package:medipulse_ai/features/organization/data/models/organization_model.dart';
import 'package:medipulse_ai/features/organization/data/models/organization_patient_model.dart';
import 'package:medipulse_ai/features/organization/domain/entities/organization.dart';
import 'package:medipulse_ai/features/organization/domain/entities/organization_member.dart';
import 'package:medipulse_ai/features/organization/domain/entities/organization_patient.dart';
import 'package:medipulse_ai/features/organization/domain/repositories/organization_repository.dart';

class OrganizationRepositoryImpl implements OrganizationRepository {

  OrganizationRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final OrganizationRemoteDataSource remoteDataSource;
  final OrganizationLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, Organization>> createOrganization(
    Organization organization,
  ) async {
    try {
      final orgModel = OrganizationModel.fromEntity(organization);
      final createdOrg = await remoteDataSource.createOrganization(orgModel);
      await localDataSource.cacheOrganization(createdOrg);
      return Right(createdOrg.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Organization>> updateOrganization(
    Organization organization,
  ) async {
    try {
      final orgModel = OrganizationModel.fromEntity(organization);
      final updatedOrg = await remoteDataSource.updateOrganization(orgModel);
      await localDataSource.cacheOrganization(updatedOrg);
      return Right(updatedOrg.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Organization>> getOrganization(String orgId) async {
    try {
      final cachedOrg = await localDataSource.getCachedOrganization(orgId);
      if (cachedOrg != null) {
        return Right(cachedOrg.toEntity());
      }

      final org = await remoteDataSource.getOrganization(orgId);
      await localDataSource.cacheOrganization(org);
      return Right(org.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Organization>>> getOrganizationsByUser(
    String userId,
  ) async {
    try {
      final orgs = await remoteDataSource.getOrganizationsByUser(userId);
      await localDataSource.cacheOrganizations(orgs);
      return Right(orgs.map((o) => o.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteOrganization(String orgId) async {
    try {
      await remoteDataSource.deleteOrganization(orgId);
      await localDataSource.clearCachedOrganization(orgId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, OrganizationMember>> addMember(
    OrganizationMember member,
  ) async {
    try {
      final memberModel = OrganizationMemberModel.fromEntity(member);
      final addedMember = await remoteDataSource.addMember(memberModel);
      return Right(addedMember.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, OrganizationMember>> updateMember(
    OrganizationMember member,
  ) async {
    try {
      final memberModel = OrganizationMemberModel.fromEntity(member);
      final updatedMember = await remoteDataSource.updateMember(memberModel);
      return Right(updatedMember.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, OrganizationMember>> getMember(
    String memberId,
  ) async {
    try {
      final member = await remoteDataSource.getMember(memberId);
      return Right(member.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<OrganizationMember>>> getMembers(
    String orgId,
  ) async {
    try {
      final members = await remoteDataSource.getMembers(orgId);
      return Right(members.map((m) => m.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> removeMember(String memberId) async {
    try {
      await remoteDataSource.removeMember(memberId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> updateMemberPermissions(
    String memberId,
    Map<String, dynamic> permissions,
  ) async {
    try {
      await remoteDataSource.updateMemberPermissions(memberId, permissions);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, OrganizationPatient>> addPatient(
    OrganizationPatient patient,
  ) async {
    try {
      final patientModel = OrganizationPatientModel.fromEntity(patient);
      final addedPatient = await remoteDataSource.addPatient(patientModel);
      return Right(addedPatient.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, OrganizationPatient>> updatePatient(
    OrganizationPatient patient,
  ) async {
    try {
      final patientModel = OrganizationPatientModel.fromEntity(patient);
      final updatedPatient = await remoteDataSource.updatePatient(patientModel);
      return Right(updatedPatient.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, OrganizationPatient>> getPatient(
    String patientId,
  ) async {
    try {
      final patient = await remoteDataSource.getPatient(patientId);
      return Right(patient.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<OrganizationPatient>>> getPatients(
    String orgId,
  ) async {
    try {
      final patients = await remoteDataSource.getPatients(orgId);
      return Right(patients.map((p) => p.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<OrganizationPatient>>> getPatientsByStaff(
    String staffId,
  ) async {
    try {
      final patients = await remoteDataSource.getPatientsByStaff(staffId);
      return Right(patients.map((p) => p.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> removePatient(String patientId) async {
    try {
      await remoteDataSource.removePatient(patientId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, OrganizationPatient>> assignDoctor(
    String patientId,
    String doctorId,
  ) async {
    try {
      final patient = await remoteDataSource.assignDoctor(patientId, doctorId);
      return Right(patient.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, OrganizationPatient>> assignNurse(
    String patientId,
    String nurseId,
  ) async {
    try {
      final patient = await remoteDataSource.assignNurse(patientId, nurseId);
      return Right(patient.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getOrganizationAnalytics(
    String orgId,
  ) async {
    try {
      final analytics = await remoteDataSource.getOrganizationAnalytics(orgId);
      return Right(analytics);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getPatientStats(
    String orgId,
  ) async {
    try {
      final stats = await remoteDataSource.getPatientStats(orgId);
      return Right(stats);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getStaffStats(
    String orgId,
  ) async {
    try {
      final stats = await remoteDataSource.getStaffStats(orgId);
      return Right(stats);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
