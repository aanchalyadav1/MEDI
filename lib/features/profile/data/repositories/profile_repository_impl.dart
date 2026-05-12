import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/profile/data/datasources/profile_local_datasource.dart';
import 'package:medipulse_ai/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:medipulse_ai/features/profile/data/models/emergency_contact_model.dart';
import 'package:medipulse_ai/features/profile/data/models/medical_history_model.dart';
import 'package:medipulse_ai/features/profile/data/models/patient_profile_model.dart';
import 'package:medipulse_ai/features/profile/domain/entities/emergency_contact.dart';
import 'package:medipulse_ai/features/profile/domain/entities/medical_history.dart';
import 'package:medipulse_ai/features/profile/domain/entities/patient_profile.dart';
import 'package:medipulse_ai/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {

  ProfileRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final ProfileRemoteDataSource remoteDataSource;
  final ProfileLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, PatientProfile>> createProfile(
    PatientProfile profile,
  ) async {
    try {
      final profileModel = PatientProfileModel.fromEntity(profile);
      final createdProfile = await remoteDataSource.createProfile(profileModel);
      await localDataSource.cacheProfile(createdProfile);
      return Right(createdProfile.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, PatientProfile>> updateProfile(
    PatientProfile profile,
  ) async {
    try {
      final profileModel = PatientProfileModel.fromEntity(profile);
      final updatedProfile = await remoteDataSource.updateProfile(profileModel);
      await localDataSource.cacheProfile(updatedProfile);
      return Right(updatedProfile.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, PatientProfile>> getProfile(
    String profileId,
  ) async {
    try {
      // Try local cache first
      final cachedProfile = await localDataSource.getCachedProfile(profileId);
      if (cachedProfile != null) {
        return Right(cachedProfile.toEntity());
      }

      // Fallback to remote
      final profile = await remoteDataSource.getProfile(profileId);
      await localDataSource.cacheProfile(profile);
      return Right(profile.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<PatientProfile>>> getUserProfiles(
    String userId,
  ) async {
    try {
      // Try local cache first
      final cachedProfiles = await localDataSource.getCachedProfiles(userId);
      if (cachedProfiles.isNotEmpty) {
        return Right(cachedProfiles.map((p) => p.toEntity()).toList());
      }

      // Fallback to remote
      final profiles = await remoteDataSource.getUserProfiles(userId);
      await localDataSource.cacheProfiles(profiles);
      return Right(profiles.map((p) => p.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteProfile(String profileId) async {
    try {
      await remoteDataSource.deleteProfile(profileId);
      await localDataSource.clearCachedProfile(profileId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, PatientProfile>> setPrimaryProfile(
    String profileId,
  ) async {
    try {
      final profile = await remoteDataSource.setPrimaryProfile(profileId);
      await localDataSource.cacheProfile(profile);
      return Right(profile.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, MedicalHistory>> addMedicalHistory(
    MedicalHistory history,
  ) async {
    try {
      final historyModel = MedicalHistoryModel.fromEntity(history);
      final addedHistory = await remoteDataSource.addMedicalHistory(historyModel);
      return Right(addedHistory.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, MedicalHistory>> updateMedicalHistory(
    MedicalHistory history,
  ) async {
    try {
      final historyModel = MedicalHistoryModel.fromEntity(history);
      final updatedHistory =
          await remoteDataSource.updateMedicalHistory(historyModel);
      return Right(updatedHistory.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<MedicalHistory>>> getMedicalHistory(
    String profileId,
  ) async {
    try {
      final history = await remoteDataSource.getMedicalHistory(profileId);
      return Right(history.map((h) => h.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteMedicalHistory(
    String historyId,
  ) async {
    try {
      await remoteDataSource.deleteMedicalHistory(historyId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> addAllergy(
    String profileId,
    String allergy,
  ) async {
    try {
      await remoteDataSource.addAllergy(profileId, allergy);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> removeAllergy(
    String profileId,
    String allergy,
  ) async {
    try {
      await remoteDataSource.removeAllergy(profileId, allergy);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<String>>> getAllergies(
    String profileId,
  ) async {
    try {
      final allergies = await remoteDataSource.getAllergies(profileId);
      return Right(allergies);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, EmergencyContact>> addEmergencyContact(
    EmergencyContact contact,
  ) async {
    try {
      final contactModel = EmergencyContactModel.fromEntity(contact);
      final addedContact =
          await remoteDataSource.addEmergencyContact(contactModel);
      return Right(addedContact.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, EmergencyContact>> updateEmergencyContact(
    EmergencyContact contact,
  ) async {
    try {
      final contactModel = EmergencyContactModel.fromEntity(contact);
      final updatedContact =
          await remoteDataSource.updateEmergencyContact(contactModel);
      return Right(updatedContact.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<EmergencyContact>>> getEmergencyContacts(
    String profileId,
  ) async {
    try {
      final contacts = await remoteDataSource.getEmergencyContacts(profileId);
      return Right(contacts.map((c) => c.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteEmergencyContact(
    String contactId,
  ) async {
    try {
      await remoteDataSource.deleteEmergencyContact(contactId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, EmergencyContact>> setPrimaryEmergencyContact(
    String contactId,
  ) async {
    try {
      final contact =
          await remoteDataSource.setPrimaryEmergencyContact(contactId);
      return Right(contact.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
