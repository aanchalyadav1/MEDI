import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/emergency/domain/entities/emergency_alert.dart';
import 'package:medipulse_ai/features/emergency/domain/entities/emergency_contact.dart';

abstract class EmergencyRepository {
  // Emergency Contacts
  Future<Either<ApiException, EmergencyContact>> addContact(
    EmergencyContact contact,
  );

  Future<Either<ApiException, EmergencyContact>> updateContact(
    EmergencyContact contact,
  );

  Future<Either<ApiException, EmergencyContact>> getContact(String contactId);

  Future<Either<ApiException, List<EmergencyContact>>> getContacts(
    String profileId,
  );

  Future<Either<ApiException, void>> deleteContact(String contactId);

  Future<Either<ApiException, EmergencyContact>> setPrimaryContact(String contactId);

  // Emergency Alerts
  Future<Either<ApiException, EmergencyAlert>> triggerAlert(
    EmergencyAlert alert,
  );

  Future<Either<ApiException, EmergencyAlert>> getAlert(String alertId);

  Future<Either<ApiException, List<EmergencyAlert>>> getAlerts(String profileId);

  Future<Either<ApiException, List<EmergencyAlert>>> getActiveAlerts(
    String profileId,
  );

  Future<Either<ApiException, EmergencyAlert>> resolveAlert(String alertId);

  Future<Either<ApiException, EmergencyAlert>> cancelAlert(String alertId);

  // Notification
  Future<Either<ApiException, void>> notifyEmergencyContacts(
    String alertId,
  );

  Future<Either<ApiException, void>> sendLocationUpdate(
    String alertId,
    double latitude,
    double longitude,
  );

  // Safety Check
  Future<Either<ApiException, void>> scheduleSafetyCheck(
    String profileId,
    DateTime scheduledTime,
  );

  Future<Either<ApiException, void>> confirmSafetyCheck(String checkId);

  Future<Either<ApiException, void>> triggerSafetyCheckAlert(
    String profileId,
  );

  // Medical Info
  Future<Either<ApiException, Map<String, dynamic>>> getMedicalInfo(
    String profileId,
  );

  Future<Either<ApiException, void>> updateMedicalInfo(
    String profileId,
    Map<String, dynamic> medicalInfo,
  );
}
