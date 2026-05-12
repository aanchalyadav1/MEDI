import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/emergency/data/models/emergency_alert_model.dart';
import 'package:medipulse_ai/features/emergency/data/models/emergency_contact_model.dart';

abstract class EmergencyRemoteDataSource {
  Future<EmergencyContactModel> addContact(EmergencyContactModel contact);
  Future<EmergencyContactModel> updateContact(EmergencyContactModel contact);
  Future<EmergencyContactModel> getContact(String contactId);
  Future<List<EmergencyContactModel>> getContacts(String profileId);
  Future<void> deleteContact(String contactId);
  Future<EmergencyContactModel> setPrimaryContact(String contactId);
  Future<EmergencyAlertModel> triggerAlert(EmergencyAlertModel alert);
  Future<EmergencyAlertModel> getAlert(String alertId);
  Future<List<EmergencyAlertModel>> getAlerts(String profileId);
  Future<List<EmergencyAlertModel>> getActiveAlerts(String profileId);
  Future<EmergencyAlertModel> resolveAlert(String alertId);
  Future<EmergencyAlertModel> cancelAlert(String alertId);
  Future<void> notifyEmergencyContacts(String alertId);
  Future<void> sendLocationUpdate(String alertId, double latitude, double longitude);
  Future<void> scheduleSafetyCheck(String profileId, DateTime scheduledTime);
  Future<void> confirmSafetyCheck(String checkId);
  Future<void> triggerSafetyCheckAlert(String profileId);
  Future<Map<String, dynamic>> getMedicalInfo(String profileId);
  Future<void> updateMedicalInfo(String profileId, Map<String, dynamic> medicalInfo);
}

class EmergencyRemoteDataSourceImpl implements EmergencyRemoteDataSource {

  EmergencyRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<EmergencyContactModel> addContact(EmergencyContactModel contact) async {
    try {
      final response = await supabaseClient.from('emergency_contacts').insert({
        'profile_id': contact.profileId,
        'name': contact.name,
        'relationship': contact.relationship,
        'phone_number': contact.phoneNumber,
        'email': contact.email,
        'is_primary': contact.isPrimary,
        'priority': contact.priority,
      }).select().single();

      return EmergencyContactModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<EmergencyContactModel> updateContact(EmergencyContactModel contact) async {
    try {
      final response = await supabaseClient
          .from('emergency_contacts')
          .update({
            'name': contact.name,
            'relationship': contact.relationship,
            'phone_number': contact.phoneNumber,
            'email': contact.email,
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
  Future<EmergencyContactModel> getContact(String contactId) async {
    try {
      final response = await supabaseClient
          .from('emergency_contacts')
          .select()
          .eq('id', contactId)
          .single();

      return EmergencyContactModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<EmergencyContactModel>> getContacts(String profileId) async {
    try {
      final response = await supabaseClient
          .from('emergency_contacts')
          .select()
          .eq('profile_id', profileId)
          .order('priority', ascending: true);

      return response
          .map((e) => EmergencyContactModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteContact(String contactId) async {
    try {
      await supabaseClient.from('emergency_contacts').delete().eq('id', contactId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<EmergencyContactModel> setPrimaryContact(String contactId) async {
    try {
      final contact = await getContact(contactId);
      final response = await supabaseClient
          .from('emergency_contacts')
          .update({'is_primary': true, 'priority': 1})
          .eq('id', contactId)
          .select()
          .single();

      return EmergencyContactModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<EmergencyAlertModel> triggerAlert(EmergencyAlertModel alert) async {
    try {
      final response = await supabaseClient.from('emergency_alerts').insert({
        'profile_id': alert.profileId,
        'alert_type': alert.alertType,
        'severity': alert.severity,
        'description': alert.description,
        'latitude': alert.latitude,
        'longitude': alert.longitude,
        'location_address': alert.locationAddress,
        'status': alert.status,
        'triggered_at': alert.triggeredAt.toIso8601String(),
        'notified_contacts': alert.notifiedContacts,
        'additional_info': alert.additionalInfo,
      }).select().single();

      return EmergencyAlertModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<EmergencyAlertModel> getAlert(String alertId) async {
    try {
      final response = await supabaseClient
          .from('emergency_alerts')
          .select()
          .eq('id', alertId)
          .single();

      return EmergencyAlertModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<EmergencyAlertModel>> getAlerts(String profileId) async {
    try {
      final response = await supabaseClient
          .from('emergency_alerts')
          .select()
          .eq('profile_id', profileId)
          .order('triggered_at', ascending: false);

      return response
          .map((e) => EmergencyAlertModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<EmergencyAlertModel>> getActiveAlerts(String profileId) async {
    try {
      final response = await supabaseClient
          .from('emergency_alerts')
          .select()
          .eq('profile_id', profileId)
          .eq('status', 'active')
          .order('triggered_at', ascending: false);

      return response
          .map((e) => EmergencyAlertModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<EmergencyAlertModel> resolveAlert(String alertId) async {
    try {
      final response = await supabaseClient
          .from('emergency_alerts')
          .update({
            'status': 'resolved',
            'resolved_at': DateTime.now().toIso8601String(),
          })
          .eq('id', alertId)
          .select()
          .single();

      return EmergencyAlertModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<EmergencyAlertModel> cancelAlert(String alertId) async {
    try {
      final response = await supabaseClient
          .from('emergency_alerts')
          .update({'status': 'cancelled'})
          .eq('id', alertId)
          .select()
          .single();

      return EmergencyAlertModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> notifyEmergencyContacts(String alertId) async {
    try {
      final alert = await getAlert(alertId);
      final contacts = await getContacts(alert.profileId);

      for (final contact in contacts) {
        // Simulate notification - in real implementation, use SMS/email service
        await Future.delayed(const Duration(milliseconds: 100));
      }
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> sendLocationUpdate(
    String alertId,
    double latitude,
    double longitude,
  ) async {
    try {
      await supabaseClient.from('emergency_alerts').update({
        'latitude': latitude,
        'longitude': longitude,
      }).eq('id', alertId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> scheduleSafetyCheck(
    String profileId,
    DateTime scheduledTime,
  ) async {
    try {
      await supabaseClient.from('safety_checks').insert({
        'profile_id': profileId,
        'scheduled_time': scheduledTime.toIso8601String(),
        'status': 'pending',
      });
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> confirmSafetyCheck(String checkId) async {
    try {
      await supabaseClient
          .from('safety_checks')
          .update({'status': 'confirmed', 'confirmed_at': DateTime.now().toIso8601String()})
          .eq('id', checkId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> triggerSafetyCheckAlert(String profileId) async {
    try {
      await supabaseClient.from('safety_checks').insert({
        'profile_id': profileId,
        'scheduled_time': DateTime.now().toIso8601String(),
        'status': 'missed',
      });
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getMedicalInfo(String profileId) async {
    try {
      final response = await supabaseClient
          .from('medical_info')
          .select()
          .eq('profile_id', profileId)
          .maybeSingle();

      return response as Map<String, dynamic>? ?? {};
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> updateMedicalInfo(
    String profileId,
    Map<String, dynamic> medicalInfo,
  ) async {
    try {
      await supabaseClient.from('medical_info').upsert({
        'profile_id': profileId,
        ...medicalInfo,
      });
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
