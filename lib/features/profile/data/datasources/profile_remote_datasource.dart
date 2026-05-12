import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/profile/data/models/emergency_contact_model.dart';
import 'package:medipulse_ai/features/profile/data/models/medical_history_model.dart';
import 'package:medipulse_ai/features/profile/data/models/patient_profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<PatientProfileModel> createProfile(PatientProfileModel profile);

  Future<PatientProfileModel> updateProfile(PatientProfileModel profile);

  Future<PatientProfileModel> getProfile(String profileId);

  Future<List<PatientProfileModel>> getUserProfiles(String userId);

  Future<void> deleteProfile(String profileId);

  Future<PatientProfileModel> setPrimaryProfile(String profileId);

  Future<MedicalHistoryModel> addMedicalHistory(MedicalHistoryModel history);

  Future<MedicalHistoryModel> updateMedicalHistory(MedicalHistoryModel history);

  Future<List<MedicalHistoryModel>> getMedicalHistory(String profileId);

  Future<void> deleteMedicalHistory(String historyId);

  Future<void> addAllergy(String profileId, String allergy);

  Future<void> removeAllergy(String profileId, String allergy);

  Future<List<String>> getAllergies(String profileId);

  Future<EmergencyContactModel> addEmergencyContact(
      EmergencyContactModel contact);

  Future<EmergencyContactModel> updateEmergencyContact(
      EmergencyContactModel contact);

  Future<List<EmergencyContactModel>> getEmergencyContacts(String profileId);

  Future<void> deleteEmergencyContact(String contactId);

  Future<EmergencyContactModel> setPrimaryEmergencyContact(String contactId);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {

  ProfileRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<PatientProfileModel> createProfile(PatientProfileModel profile) async {
    try {
      final response = await supabaseClient.from('profiles').insert({
        'user_id': profile.userId,
        'profile_type': profile.profileType,
        'first_name': profile.firstName,
        'last_name': profile.lastName,
        'date_of_birth': profile.dateOfBirth?.toIso8601String(),
        'gender': profile.gender,
        'blood_type': profile.bloodType,
        'height': profile.height,
        'weight': profile.weight,
        'address': profile.address,
        'city': profile.city,
        'state': profile.state,
        'country': profile.country,
        'pincode': profile.pincode,
        'profile_image_url': profile.profileImageUrl,
        'is_primary': profile.isPrimary,
      }).select().single();

      return PatientProfileModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<PatientProfileModel> updateProfile(PatientProfileModel profile) async {
    try {
      final response = await supabaseClient
          .from('profiles')
          .update({
            'profile_type': profile.profileType,
            'first_name': profile.firstName,
            'last_name': profile.lastName,
            'date_of_birth': profile.dateOfBirth?.toIso8601String(),
            'gender': profile.gender,
            'blood_type': profile.bloodType,
            'height': profile.height,
            'weight': profile.weight,
            'address': profile.address,
            'city': profile.city,
            'state': profile.state,
            'country': profile.country,
            'pincode': profile.pincode,
            'profile_image_url': profile.profileImageUrl,
            'is_primary': profile.isPrimary,
          })
          .eq('id', profile.id)
          .select()
          .single();

      return PatientProfileModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<PatientProfileModel> getProfile(String profileId) async {
    try {
      final response = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', profileId)
          .single();

      return PatientProfileModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<PatientProfileModel>> getUserProfiles(String userId) async {
    try {
      final response = await supabaseClient
          .from('profiles')
          .select()
          .eq('user_id', userId)
          .order('is_primary', ascending: false);

      return response
          .map((e) => PatientProfileModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteProfile(String profileId) async {
    try {
      await supabaseClient.from('profiles').delete().eq('id', profileId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<PatientProfileModel> setPrimaryProfile(String profileId) async {
    try {
      // First, set all profiles to non-primary
      final profile = await getProfile(profileId);
      await supabaseClient
          .from('profiles')
          .update({'is_primary': false})
          .eq('user_id', profile.userId);

      // Then set the selected profile as primary
      final response = await supabaseClient
          .from('profiles')
          .update({'is_primary': true})
          .eq('id', profileId)
          .select()
          .single();

      return PatientProfileModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MedicalHistoryModel> addMedicalHistory(MedicalHistoryModel history) async {
    try {
      final response = await supabaseClient.from('medical_history').insert({
        'profile_id': history.profileId,
        'condition_name': history.conditionName,
        'condition_type': history.conditionType,
        'diagnosis_date': history.diagnosisDate?.toIso8601String(),
        'doctor_name': history.doctorName,
        'hospital_name': history.hospitalName,
        'notes': history.notes,
        'severity': history.severity,
        'is_active': history.isActive,
      }).select().single();

      return MedicalHistoryModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<MedicalHistoryModel> updateMedicalHistory(
      MedicalHistoryModel history) async {
    try {
      final response = await supabaseClient
          .from('medical_history')
          .update({
            'condition_name': history.conditionName,
            'condition_type': history.conditionType,
            'diagnosis_date': history.diagnosisDate?.toIso8601String(),
            'doctor_name': history.doctorName,
            'hospital_name': history.hospitalName,
            'notes': history.notes,
            'severity': history.severity,
            'is_active': history.isActive,
          })
          .eq('id', history.id)
          .select()
          .single();

      return MedicalHistoryModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<MedicalHistoryModel>> getMedicalHistory(String profileId) async {
    try {
      final response = await supabaseClient
          .from('medical_history')
          .select()
          .eq('profile_id', profileId)
          .order('created_at', ascending: false);

      return response
          .map((e) => MedicalHistoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteMedicalHistory(String historyId) async {
    try {
      await supabaseClient.from('medical_history').delete().eq('id', historyId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> addAllergy(String profileId, String allergy) async {
    try {
      await supabaseClient.from('allergies').insert({
        'profile_id': profileId,
        'allergen_name': allergy,
        'allergen_type': 'other',
        'severity': 'moderate',
        'is_active': true,
      });
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> removeAllergy(String profileId, String allergy) async {
    try {
      await supabaseClient
          .from('allergies')
          .delete()
          .eq('profile_id', profileId)
          .eq('allergen_name', allergy);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<String>> getAllergies(String profileId) async {
    try {
      final response = await supabaseClient
          .from('allergies')
          .select('allergen_name')
          .eq('profile_id', profileId)
          .eq('is_active', true);

      return response.map((e) => e['allergen_name'] as String).toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<EmergencyContactModel> addEmergencyContact(
      EmergencyContactModel contact) async {
    try {
      final response = await supabaseClient.from('emergency_contacts').insert({
        'profile_id': contact.profileId,
        'contact_name': contact.contactName,
        'relationship': contact.relationship,
        'phone': contact.phone,
        'alternate_phone': contact.alternatePhone,
        'email': contact.email,
        'address': contact.address,
        'is_primary': contact.isPrimary,
        'priority': contact.priority,
      }).select().single();

      return EmergencyContactModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<EmergencyContactModel> updateEmergencyContact(
      EmergencyContactModel contact) async {
    try {
      final response = await supabaseClient
          .from('emergency_contacts')
          .update({
            'contact_name': contact.contactName,
            'relationship': contact.relationship,
            'phone': contact.phone,
            'alternate_phone': contact.alternatePhone,
            'email': contact.email,
            'address': contact.address,
            'is_primary': contact.isPrimary,
            'priority': contact.priority,
          })
          .eq('id', contact.id)
          .select()
          .single();

      return EmergencyContactModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<EmergencyContactModel>> getEmergencyContacts(
      String profileId) async {
    try {
      final response = await supabaseClient
          .from('emergency_contacts')
          .select()
          .eq('profile_id', profileId)
          .order('priority', ascending: true);

      return response
          .map((e) =>
              EmergencyContactModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteEmergencyContact(String contactId) async {
    try {
      await supabaseClient.from('emergency_contacts').delete().eq('id', contactId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<EmergencyContactModel> setPrimaryEmergencyContact(
      String contactId) async {
    try {
      final contact = await supabaseClient
          .from('emergency_contacts')
          .select()
          .eq('id', contactId)
          .single();

      // Set all contacts to non-primary
      await supabaseClient
          .from('emergency_contacts')
          .update({'is_primary': false})
          .eq('profile_id', contact['profile_id']);

      // Set selected contact as primary
      final response = await supabaseClient
          .from('emergency_contacts')
          .update({'is_primary': true, 'priority': 0})
          .eq('id', contactId)
          .select()
          .single();

      return EmergencyContactModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
