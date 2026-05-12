import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/caregiver/domain/entities/caregiver_link.dart';
import 'package:medipulse_ai/features/caregiver/domain/entities/caregiver_request.dart';
import 'package:medipulse_ai/features/caregiver/domain/entities/family_member.dart';

abstract class CaregiverRepository {
  // Caregiver Links
  Future<Either<ApiException, CaregiverLink>> createCaregiverLink(
    CaregiverLink link,
  );

  Future<Either<ApiException, CaregiverLink>> updateCaregiverLink(
    CaregiverLink link,
  );

  Future<Either<ApiException, CaregiverLink>> getCaregiverLink(String linkId);

  Future<Either<ApiException, List<CaregiverLink>>> getCaregiverLinks(
    String profileId,
  );

  Future<Either<ApiException, List<CaregiverLink>>> getLinkedProfiles(
    String caregiverUserId,
  );

  Future<Either<ApiException, void>> deleteCaregiverLink(String linkId);

  Future<Either<ApiException, CaregiverLink>> activateCaregiverLink(
    String linkId,
  );

  Future<Either<ApiException, CaregiverLink>> deactivateCaregiverLink(
    String linkId,
  );

  // Caregiver Requests
  Future<Either<ApiException, CaregiverRequest>> sendCaregiverRequest(
    CaregiverRequest request,
  );

  Future<Either<ApiException, CaregiverRequest>> respondToRequest(
    String requestId,
    bool accepted,
    String? responseMessage,
  );

  Future<Either<ApiException, CaregiverRequest>> getRequest(String requestId);

  Future<Either<ApiException, List<CaregiverRequest>>> getIncomingRequests(
    String userId,
  );

  Future<Either<ApiException, List<CaregiverRequest>>> getOutgoingRequests(
    String userId,
  );

  Future<Either<ApiException, void>> cancelRequest(String requestId);

  // Family Members
  Future<Either<ApiException, FamilyMember>> addFamilyMember(
    FamilyMember member,
  );

  Future<Either<ApiException, FamilyMember>> updateFamilyMember(
    FamilyMember member,
  );

  Future<Either<ApiException, FamilyMember>> getFamilyMember(String memberId);

  Future<Either<ApiException, List<FamilyMember>>> getFamilyMembers(
    String familyId,
  );

  Future<Either<ApiException, void>> removeFamilyMember(String memberId);

  // Family Management
  Future<Either<ApiException, String>> createFamily(String name);

  Future<Either<ApiException, void>> inviteToFamily(
    String familyId,
    String userId,
    String role,
  );

  Future<Either<ApiException, void>> leaveFamily(String familyId);
}
