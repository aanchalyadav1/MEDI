import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/profile/domain/entities/emergency_contact.dart';
import 'package:medipulse_ai/features/profile/domain/entities/medical_history.dart';
import 'package:medipulse_ai/features/profile/domain/entities/patient_profile.dart';

abstract class ProfileRepository {
  // Profile CRUD
  Future<Either<ApiException, PatientProfile>> createProfile(
    PatientProfile profile,
  );

  Future<Either<ApiException, PatientProfile>> updateProfile(
    PatientProfile profile,
  );

  Future<Either<ApiException, PatientProfile>> getProfile(String profileId);

  Future<Either<ApiException, List<PatientProfile>>> getUserProfiles(
    String userId,
  );

  Future<Either<ApiException, void>> deleteProfile(String profileId);

  Future<Either<ApiException, PatientProfile>> setPrimaryProfile(
    String profileId,
  );

  // Medical History
  Future<Either<ApiException, MedicalHistory>> addMedicalHistory(
    MedicalHistory history,
  );

  Future<Either<ApiException, MedicalHistory>> updateMedicalHistory(
    MedicalHistory history,
  );

  Future<Either<ApiException, List<MedicalHistory>>> getMedicalHistory(
    String profileId,
  );

  Future<Either<ApiException, void>> deleteMedicalHistory(String historyId);

  // Allergies
  Future<Either<ApiException, void>> addAllergy(
    String profileId,
    String allergy,
  );

  Future<Either<ApiException, void>> removeAllergy(
    String profileId,
    String allergy,
  );

  Future<Either<ApiException, List<String>>> getAllergies(String profileId);

  // Emergency Contacts
  Future<Either<ApiException, EmergencyContact>> addEmergencyContact(
    EmergencyContact contact,
  );

  Future<Either<ApiException, EmergencyContact>> updateEmergencyContact(
    EmergencyContact contact,
  );

  Future<Either<ApiException, List<EmergencyContact>>> getEmergencyContacts(
    String profileId,
  );

  Future<Either<ApiException, void>> deleteEmergencyContact(String contactId);

  Future<Either<ApiException, EmergencyContact>> setPrimaryEmergencyContact(
    String contactId,
  );
}
