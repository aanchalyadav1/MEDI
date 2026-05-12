import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/organization/data/models/organization_member_model.dart';
import 'package:medipulse_ai/features/organization/data/models/organization_model.dart';
import 'package:medipulse_ai/features/organization/data/models/organization_patient_model.dart';

abstract class OrganizationRemoteDataSource {
  Future<OrganizationModel> createOrganization(OrganizationModel organization);
  Future<OrganizationModel> updateOrganization(OrganizationModel organization);
  Future<OrganizationModel> getOrganization(String orgId);
  Future<List<OrganizationModel>> getOrganizationsByUser(String userId);
  Future<void> deleteOrganization(String orgId);
  Future<OrganizationMemberModel> addMember(OrganizationMemberModel member);
  Future<OrganizationMemberModel> updateMember(OrganizationMemberModel member);
  Future<OrganizationMemberModel> getMember(String memberId);
  Future<List<OrganizationMemberModel>> getMembers(String orgId);
  Future<void> removeMember(String memberId);
  Future<void> updateMemberPermissions(String memberId, Map<String, dynamic> permissions);
  Future<OrganizationPatientModel> addPatient(OrganizationPatientModel patient);
  Future<OrganizationPatientModel> updatePatient(OrganizationPatientModel patient);
  Future<OrganizationPatientModel> getPatient(String patientId);
  Future<List<OrganizationPatientModel>> getPatients(String orgId);
  Future<List<OrganizationPatientModel>> getPatientsByStaff(String staffId);
  Future<void> removePatient(String patientId);
  Future<OrganizationPatientModel> assignDoctor(String patientId, String doctorId);
  Future<OrganizationPatientModel> assignNurse(String patientId, String nurseId);
  Future<Map<String, dynamic>> getOrganizationAnalytics(String orgId);
  Future<Map<String, dynamic>> getPatientStats(String orgId);
  Future<Map<String, dynamic>> getStaffStats(String orgId);
}

class OrganizationRemoteDataSourceImpl implements OrganizationRemoteDataSource {

  OrganizationRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<OrganizationModel> createOrganization(OrganizationModel organization) async {
    try {
      final response = await supabaseClient.from('organizations').insert({
        'name': organization.name,
        'type': organization.type,
        'logo_url': organization.logoUrl,
        'address': organization.address,
        'city': organization.city,
        'state': organization.state,
        'country': organization.country,
        'pincode': organization.pincode,
        'phone': organization.phone,
        'email': organization.email,
        'website': organization.website,
        'license_number': organization.licenseNumber,
        'license_expiry': organization.licenseExpiry?.toIso8601String(),
        'is_active': organization.isActive,
        'max_patients': organization.maxPatients,
        'current_patients': organization.currentPatients,
        'settings': organization.settings,
      }).select().single();

      return OrganizationModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<OrganizationModel> updateOrganization(OrganizationModel organization) async {
    try {
      final response = await supabaseClient
          .from('organizations')
          .update({
            'name': organization.name,
            'type': organization.type,
            'logo_url': organization.logoUrl,
            'address': organization.address,
            'city': organization.city,
            'state': organization.state,
            'country': organization.country,
            'pincode': organization.pincode,
            'phone': organization.phone,
            'email': organization.email,
            'website': organization.website,
            'license_number': organization.licenseNumber,
            'license_expiry': organization.licenseExpiry?.toIso8601String(),
            'is_active': organization.isActive,
            'max_patients': organization.maxPatients,
            'current_patients': organization.currentPatients,
            'settings': organization.settings,
          })
          .eq('id', organization.id)
          .select()
          .single();

      return OrganizationModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<OrganizationModel> getOrganization(String orgId) async {
    try {
      final response = await supabaseClient
          .from('organizations')
          .select()
          .eq('id', orgId)
          .single();

      return OrganizationModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<OrganizationModel>> getOrganizationsByUser(String userId) async {
    try {
      final response = await supabaseClient
          .from('organization_members')
          .select('*, organizations!inner(*)')
          .eq('user_id', userId)
          .eq('is_active', true);

      return response
          .map((e) => OrganizationModel.fromJson(e['organizations'] as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteOrganization(String orgId) async {
    try {
      await supabaseClient.from('organizations').delete().eq('id', orgId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<OrganizationMemberModel> addMember(OrganizationMemberModel member) async {
    try {
      final response = await supabaseClient.from('organization_members').insert({
        'organization_id': member.organizationId,
        'user_id': member.userId,
        'profile_id': member.profileId,
        'role': member.role,
        'department': member.department,
        'designation': member.designation,
        'is_active': member.isActive,
        'joined_at': member.joinedAt.toIso8601String(),
        'permissions': member.permissions,
      }).select().single();

      return OrganizationMemberModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<OrganizationMemberModel> updateMember(OrganizationMemberModel member) async {
    try {
      final response = await supabaseClient
          .from('organization_members')
          .update({
            'role': member.role,
            'department': member.department,
            'designation': member.designation,
            'is_active': member.isActive,
            'permissions': member.permissions,
          })
          .eq('id', member.id)
          .select()
          .single();

      return OrganizationMemberModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<OrganizationMemberModel> getMember(String memberId) async {
    try {
      final response = await supabaseClient
          .from('organization_members')
          .select()
          .eq('id', memberId)
          .single();

      return OrganizationMemberModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<OrganizationMemberModel>> getMembers(String orgId) async {
    try {
      final response = await supabaseClient
          .from('organization_members')
          .select()
          .eq('organization_id', orgId)
          .eq('is_active', true)
          .order('joined_at', ascending: false);

      return response
          .map((e) => OrganizationMemberModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> removeMember(String memberId) async {
    try {
      await supabaseClient
          .from('organization_members')
          .update({'is_active': false, 'left_at': DateTime.now().toIso8601String()})
          .eq('id', memberId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> updateMemberPermissions(
    String memberId,
    Map<String, dynamic> permissions,
  ) async {
    try {
      await supabaseClient
          .from('organization_members')
          .update({'permissions': permissions})
          .eq('id', memberId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<OrganizationPatientModel> addPatient(OrganizationPatientModel patient) async {
    try {
      final response = await supabaseClient.from('organization_patients').insert({
        'organization_id': patient.organizationId,
        'profile_id': patient.profileId,
        'assigned_doctor_id': patient.assignedDoctorId,
        'assigned_nurse_id': patient.assignedNurseId,
        'admission_status': patient.admissionStatus,
        'admission_date': patient.admissionDate?.toIso8601String(),
        'discharge_date': patient.dischargeDate?.toIso8601String(),
        'room_number': patient.roomNumber,
        'bed_number': patient.bedNumber,
        'medical_record_number': patient.medicalRecordNumber,
        'insurance_provider': patient.insuranceProvider,
        'insurance_policy_number': patient.insurancePolicyNumber,
        'additional_info': patient.additionalInfo,
      }).select().single();

      return OrganizationPatientModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<OrganizationPatientModel> updatePatient(OrganizationPatientModel patient) async {
    try {
      final response = await supabaseClient
          .from('organization_patients')
          .update({
            'assigned_doctor_id': patient.assignedDoctorId,
            'assigned_nurse_id': patient.assignedNurseId,
            'admission_status': patient.admissionStatus,
            'admission_date': patient.admissionDate?.toIso8601String(),
            'discharge_date': patient.dischargeDate?.toIso8601String(),
            'room_number': patient.roomNumber,
            'bed_number': patient.bedNumber,
            'medical_record_number': patient.medicalRecordNumber,
            'insurance_provider': patient.insuranceProvider,
            'insurance_policy_number': patient.insurancePolicyNumber,
            'additional_info': patient.additionalInfo,
          })
          .eq('id', patient.id)
          .select()
          .single();

      return OrganizationPatientModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<OrganizationPatientModel> getPatient(String patientId) async {
    try {
      final response = await supabaseClient
          .from('organization_patients')
          .select()
          .eq('id', patientId)
          .single();

      return OrganizationPatientModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<OrganizationPatientModel>> getPatients(String orgId) async {
    try {
      final response = await supabaseClient
          .from('organization_patients')
          .select()
          .eq('organization_id', orgId)
          .order('admission_date', ascending: false);

      return response
          .map((e) => OrganizationPatientModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<OrganizationPatientModel>> getPatientsByStaff(String staffId) async {
    try {
      final response = await supabaseClient
          .from('organization_patients')
          .select()
          .or('assigned_doctor_id.eq.$staffId,assigned_nurse_id.eq.$staffId')
          .order('admission_date', ascending: false);

      return response
          .map((e) => OrganizationPatientModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> removePatient(String patientId) async {
    try {
      await supabaseClient.from('organization_patients').delete().eq('id', patientId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<OrganizationPatientModel> assignDoctor(String patientId, String doctorId) async {
    try {
      final response = await supabaseClient
          .from('organization_patients')
          .update({'assigned_doctor_id': doctorId})
          .eq('id', patientId)
          .select()
          .single();

      return OrganizationPatientModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<OrganizationPatientModel> assignNurse(String patientId, String nurseId) async {
    try {
      final response = await supabaseClient
          .from('organization_patients')
          .update({'assigned_nurse_id': nurseId})
          .eq('id', patientId)
          .select()
          .single();

      return OrganizationPatientModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getOrganizationAnalytics(String orgId) async {
    try {
      final patients = await getPatients(orgId);
      final members = await getMembers(orgId);

      final activePatients = patients.where((p) => p.isActive).length;
      final admittedPatients = patients.where((p) => p.isAdmitted).length;
      final outpatientPatients = patients.where((p) => p.isOutpatient).length;
      final doctors = members.where((m) => m.isDoctor).length;
      final nurses = members.where((m) => m.isNurse).length;

      return {
        'total_patients': patients.length,
        'active_patients': activePatients,
        'admitted_patients': admittedPatients,
        'outpatient_patients': outpatientPatients,
        'total_staff': members.length,
        'doctors': doctors,
        'nurses': nurses,
        'other_staff': members.length - doctors - nurses,
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getPatientStats(String orgId) async {
    try {
      final analytics = await getOrganizationAnalytics(orgId);
      return {
        'total': analytics['total_patients'],
        'admitted': analytics['admitted_patients'],
        'outpatient': analytics['outpatient_patients'],
        'discharged': analytics['total_patients'] - analytics['active_patients'],
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getStaffStats(String orgId) async {
    try {
      final analytics = await getOrganizationAnalytics(orgId);
      return {
        'total': analytics['total_staff'],
        'doctors': analytics['doctors'],
        'nurses': analytics['nurses'],
        'other': analytics['other_staff'],
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
