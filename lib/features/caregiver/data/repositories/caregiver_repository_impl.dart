import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/caregiver/data/datasources/caregiver_local_datasource.dart';
import 'package:medipulse_ai/features/caregiver/data/datasources/caregiver_remote_datasource.dart';
import 'package:medipulse_ai/features/caregiver/data/models/caregiver_link_model.dart';
import 'package:medipulse_ai/features/caregiver/data/models/caregiver_request_model.dart';
import 'package:medipulse_ai/features/caregiver/data/models/family_member_model.dart';
import 'package:medipulse_ai/features/caregiver/domain/entities/caregiver_link.dart';
import 'package:medipulse_ai/features/caregiver/domain/entities/caregiver_request.dart';
import 'package:medipulse_ai/features/caregiver/domain/entities/family_member.dart';
import 'package:medipulse_ai/features/caregiver/domain/repositories/caregiver_repository.dart';

class CaregiverRepositoryImpl implements CaregiverRepository {

  CaregiverRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final CaregiverRemoteDataSource remoteDataSource;
  final CaregiverLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, CaregiverLink>> createCaregiverLink(
    CaregiverLink link,
  ) async {
    try {
      final linkModel = CaregiverLinkModel.fromEntity(link);
      final createdLink = await remoteDataSource.createCaregiverLink(linkModel);
      await localDataSource.cacheCaregiverLink(createdLink);
      return Right(createdLink.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, CaregiverLink>> updateCaregiverLink(
    CaregiverLink link,
  ) async {
    try {
      final linkModel = CaregiverLinkModel.fromEntity(link);
      final updatedLink = await remoteDataSource.updateCaregiverLink(linkModel);
      await localDataSource.cacheCaregiverLink(updatedLink);
      return Right(updatedLink.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, CaregiverLink>> getCaregiverLink(
    String linkId,
  ) async {
    try {
      final cachedLink = await localDataSource.getCachedCaregiverLink(linkId);
      if (cachedLink != null) {
        return Right(cachedLink.toEntity());
      }

      final link = await remoteDataSource.getCaregiverLink(linkId);
      await localDataSource.cacheCaregiverLink(link);
      return Right(link.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<CaregiverLink>>> getCaregiverLinks(
    String profileId,
  ) async {
    try {
      final links = await remoteDataSource.getCaregiverLinks(profileId);
      await localDataSource.cacheCaregiverLinks(links);
      return Right(links.map((l) => l.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<CaregiverLink>>> getLinkedProfiles(
    String caregiverUserId,
  ) async {
    try {
      final links = await remoteDataSource.getLinkedProfiles(caregiverUserId);
      return Right(links.map((l) => l.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteCaregiverLink(String linkId) async {
    try {
      await remoteDataSource.deleteCaregiverLink(linkId);
      await localDataSource.clearCachedCaregiverLink(linkId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, CaregiverLink>> activateCaregiverLink(
    String linkId,
  ) async {
    try {
      final link = await remoteDataSource.activateCaregiverLink(linkId);
      await localDataSource.cacheCaregiverLink(link);
      return Right(link.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, CaregiverLink>> deactivateCaregiverLink(
    String linkId,
  ) async {
    try {
      final link = await remoteDataSource.deactivateCaregiverLink(linkId);
      await localDataSource.cacheCaregiverLink(link);
      return Right(link.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, CaregiverRequest>> sendCaregiverRequest(
    CaregiverRequest request,
  ) async {
    try {
      final requestModel = CaregiverRequestModel.fromEntity(request);
      final sentRequest = await remoteDataSource.sendCaregiverRequest(requestModel);
      return Right(sentRequest.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, CaregiverRequest>> respondToRequest(
    String requestId,
    bool accepted,
    String? responseMessage,
  ) async {
    try {
      final request = await remoteDataSource.respondToRequest(
        requestId,
        accepted,
        responseMessage,
      );
      return Right(request.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, CaregiverRequest>> getRequest(
    String requestId,
  ) async {
    try {
      final request = await remoteDataSource.getRequest(requestId);
      return Right(request.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<CaregiverRequest>>> getIncomingRequests(
    String userId,
  ) async {
    try {
      final requests = await remoteDataSource.getIncomingRequests(userId);
      return Right(requests.map((r) => r.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<CaregiverRequest>>> getOutgoingRequests(
    String userId,
  ) async {
    try {
      final requests = await remoteDataSource.getOutgoingRequests(userId);
      return Right(requests.map((r) => r.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> cancelRequest(String requestId) async {
    try {
      await remoteDataSource.cancelRequest(requestId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, FamilyMember>> addFamilyMember(
    FamilyMember member,
  ) async {
    try {
      final memberModel = FamilyMemberModel.fromEntity(member);
      final addedMember = await remoteDataSource.addFamilyMember(memberModel);
      return Right(addedMember.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, FamilyMember>> updateFamilyMember(
    FamilyMember member,
  ) async {
    try {
      final memberModel = FamilyMemberModel.fromEntity(member);
      final updatedMember = await remoteDataSource.updateFamilyMember(memberModel);
      return Right(updatedMember.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, FamilyMember>> getFamilyMember(
    String memberId,
  ) async {
    try {
      final member = await remoteDataSource.getFamilyMember(memberId);
      return Right(member.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<FamilyMember>>> getFamilyMembers(
    String familyId,
  ) async {
    try {
      final members = await remoteDataSource.getFamilyMembers(familyId);
      return Right(members.map((m) => m.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> removeFamilyMember(String memberId) async {
    try {
      await remoteDataSource.removeFamilyMember(memberId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, String>> createFamily(String name) async {
    try {
      final familyId = await remoteDataSource.createFamily(name);
      return Right(familyId);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> inviteToFamily(
    String familyId,
    String userId,
    String role,
  ) async {
    try {
      await remoteDataSource.inviteToFamily(familyId, userId, role);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> leaveFamily(String familyId) async {
    try {
      await remoteDataSource.leaveFamily(familyId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
