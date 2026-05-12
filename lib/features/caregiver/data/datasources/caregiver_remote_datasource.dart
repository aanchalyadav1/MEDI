import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/caregiver/data/models/caregiver_link_model.dart';
import 'package:medipulse_ai/features/caregiver/data/models/caregiver_request_model.dart';
import 'package:medipulse_ai/features/caregiver/data/models/family_member_model.dart';

abstract class CaregiverRemoteDataSource {
  Future<CaregiverLinkModel> createCaregiverLink(CaregiverLinkModel link);
  Future<CaregiverLinkModel> updateCaregiverLink(CaregiverLinkModel link);
  Future<CaregiverLinkModel> getCaregiverLink(String linkId);
  Future<List<CaregiverLinkModel>> getCaregiverLinks(String profileId);
  Future<List<CaregiverLinkModel>> getLinkedProfiles(String caregiverUserId);
  Future<void> deleteCaregiverLink(String linkId);
  Future<CaregiverLinkModel> activateCaregiverLink(String linkId);
  Future<CaregiverLinkModel> deactivateCaregiverLink(String linkId);
  Future<CaregiverRequestModel> sendCaregiverRequest(CaregiverRequestModel request);
  Future<CaregiverRequestModel> respondToRequest(
    String requestId,
    bool accepted,
    String? responseMessage,
  );
  Future<CaregiverRequestModel> getRequest(String requestId);
  Future<List<CaregiverRequestModel>> getIncomingRequests(String userId);
  Future<List<CaregiverRequestModel>> getOutgoingRequests(String userId);
  Future<void> cancelRequest(String requestId);
  Future<FamilyMemberModel> addFamilyMember(FamilyMemberModel member);
  Future<FamilyMemberModel> updateFamilyMember(FamilyMemberModel member);
  Future<FamilyMemberModel> getFamilyMember(String memberId);
  Future<List<FamilyMemberModel>> getFamilyMembers(String familyId);
  Future<void> removeFamilyMember(String memberId);
  Future<String> createFamily(String name);
  Future<void> inviteToFamily(String familyId, String userId, String role);
  Future<void> leaveFamily(String familyId);
}

class CaregiverRemoteDataSourceImpl implements CaregiverRemoteDataSource {

  CaregiverRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<CaregiverLinkModel> createCaregiverLink(CaregiverLinkModel link) async {
    try {
      final response = await supabaseClient.from('caregiver_links').insert({
        'patient_profile_id': link.patientProfileId,
        'caregiver_user_id': link.caregiverUserId,
        'relationship': link.relationship,
        'permission_level': link.permissionLevel,
        'status': link.status,
        'start_date': link.startDate?.toIso8601String(),
        'end_date': link.endDate?.toIso8601String(),
        'can_view_medicines': link.canViewMedicines,
        'can_edit_medicines': link.canEditMedicines,
        'can_view_adherence': link.canViewAdherence,
        'can_receive_alerts': link.canReceiveAlerts,
        'can_manage_reminders': link.canManageReminders,
        'notes': link.notes,
      }).select().single();

      return CaregiverLinkModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<CaregiverLinkModel> updateCaregiverLink(CaregiverLinkModel link) async {
    try {
      final response = await supabaseClient
          .from('caregiver_links')
          .update({
            'relationship': link.relationship,
            'permission_level': link.permissionLevel,
            'status': link.status,
            'start_date': link.startDate?.toIso8601String(),
            'end_date': link.endDate?.toIso8601String(),
            'can_view_medicines': link.canViewMedicines,
            'can_edit_medicines': link.canEditMedicines,
            'can_view_adherence': link.canViewAdherence,
            'can_receive_alerts': link.canReceiveAlerts,
            'can_manage_reminders': link.canManageReminders,
            'notes': link.notes,
          })
          .eq('id', link.id)
          .select()
          .single();

      return CaregiverLinkModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<CaregiverLinkModel> getCaregiverLink(String linkId) async {
    try {
      final response = await supabaseClient
          .from('caregiver_links')
          .select()
          .eq('id', linkId)
          .single();

      return CaregiverLinkModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<CaregiverLinkModel>> getCaregiverLinks(String profileId) async {
    try {
      final response = await supabaseClient
          .from('caregiver_links')
          .select()
          .eq('patient_profile_id', profileId)
          .order('created_at', ascending: false);

      return response
          .map((e) => CaregiverLinkModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<CaregiverLinkModel>> getLinkedProfiles(String caregiverUserId) async {
    try {
      final response = await supabaseClient
          .from('caregiver_links')
          .select()
          .eq('caregiver_user_id', caregiverUserId)
          .eq('status', 'active')
          .order('created_at', ascending: false);

      return response
          .map((e) => CaregiverLinkModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteCaregiverLink(String linkId) async {
    try {
      await supabaseClient.from('caregiver_links').delete().eq('id', linkId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<CaregiverLinkModel> activateCaregiverLink(String linkId) async {
    try {
      final response = await supabaseClient
          .from('caregiver_links')
          .update({'status': 'active'})
          .eq('id', linkId)
          .select()
          .single();

      return CaregiverLinkModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<CaregiverLinkModel> deactivateCaregiverLink(String linkId) async {
    try {
      final response = await supabaseClient
          .from('caregiver_links')
          .update({'status': 'inactive'})
          .eq('id', linkId)
          .select()
          .single();

      return CaregiverLinkModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<CaregiverRequestModel> sendCaregiverRequest(
    CaregiverRequestModel request,
  ) async {
    try {
      final response = await supabaseClient.from('caregiver_requests').insert({
        'requester_user_id': request.requesterUserId,
        'requester_profile_id': request.requesterProfileId,
        'target_user_id': request.targetUserId,
        'target_profile_id': request.targetProfileId,
        'relationship': request.relationship,
        'permission_level': request.permissionLevel,
        'message': request.message,
      }).select().single();

      return CaregiverRequestModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<CaregiverRequestModel> respondToRequest(
    String requestId,
    bool accepted,
    String? responseMessage,
  ) async {
    try {
      final response = await supabaseClient
          .from('caregiver_requests')
          .update({
            'status': accepted ? 'accepted' : 'rejected',
            'responded_at': DateTime.now().toIso8601String(),
            'response_message': responseMessage,
          })
          .eq('id', requestId)
          .select()
          .single();

      return CaregiverRequestModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<CaregiverRequestModel> getRequest(String requestId) async {
    try {
      final response = await supabaseClient
          .from('caregiver_requests')
          .select()
          .eq('id', requestId)
          .single();

      return CaregiverRequestModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<CaregiverRequestModel>> getIncomingRequests(String userId) async {
    try {
      final response = await supabaseClient
          .from('caregiver_requests')
          .select()
          .eq('target_user_id', userId)
          .eq('status', 'pending')
          .order('created_at', ascending: false);

      return response
          .map((e) => CaregiverRequestModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<CaregiverRequestModel>> getOutgoingRequests(String userId) async {
    try {
      final response = await supabaseClient
          .from('caregiver_requests')
          .select()
          .eq('requester_user_id', userId)
          .eq('status', 'pending')
          .order('created_at', ascending: false);

      return response
          .map((e) => CaregiverRequestModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> cancelRequest(String requestId) async {
    try {
      await supabaseClient
          .from('caregiver_requests')
          .update({'status': 'cancelled'})
          .eq('id', requestId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<FamilyMemberModel> addFamilyMember(FamilyMemberModel member) async {
    try {
      final response = await supabaseClient.from('family_members').insert({
        'family_id': member.familyId,
        'user_id': member.userId,
        'profile_id': member.profileId,
        'relationship': member.relationship,
        'role': member.role,
        'is_primary': member.isPrimary,
        'can_receive_alerts': member.canReceiveAlerts,
        'can_view_adherence': member.canViewAdherence,
      }).select().single();

      return FamilyMemberModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<FamilyMemberModel> updateFamilyMember(FamilyMemberModel member) async {
    try {
      final response = await supabaseClient
          .from('family_members')
          .update({
            'relationship': member.relationship,
            'role': member.role,
            'is_primary': member.isPrimary,
            'can_receive_alerts': member.canReceiveAlerts,
            'can_view_adherence': member.canViewAdherence,
          })
          .eq('id', member.id)
          .select()
          .single();

      return FamilyMemberModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<FamilyMemberModel> getFamilyMember(String memberId) async {
    try {
      final response = await supabaseClient
          .from('family_members')
          .select()
          .eq('id', memberId)
          .single();

      return FamilyMemberModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<FamilyMemberModel>> getFamilyMembers(String familyId) async {
    try {
      final response = await supabaseClient
          .from('family_members')
          .select()
          .eq('family_id', familyId)
          .order('created_at', ascending: false);

      return response
          .map((e) => FamilyMemberModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> removeFamilyMember(String memberId) async {
    try {
      await supabaseClient.from('family_members').delete().eq('id', memberId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<String> createFamily(String name) async {
    try {
      final response = await supabaseClient.from('families').insert({
        'name': name,
      }).select().single();

      return response['id'] as String;
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> inviteToFamily(String familyId, String userId, String role) async {
    try {
      await supabaseClient.from('family_invites').insert({
        'family_id': familyId,
        'user_id': userId,
        'role': role,
        'status': 'pending',
      });
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> leaveFamily(String familyId) async {
    try {
      await supabaseClient.from('family_members').delete().eq('family_id', familyId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
