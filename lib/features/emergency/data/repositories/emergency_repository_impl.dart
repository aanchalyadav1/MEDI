import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/emergency/data/datasources/emergency_local_datasource.dart';
import 'package:medipulse_ai/features/emergency/data/datasources/emergency_remote_datasource.dart';
import 'package:medipulse_ai/features/emergency/data/models/emergency_alert_model.dart';
import 'package:medipulse_ai/features/emergency/data/models/emergency_contact_model.dart';
import 'package:medipulse_ai/features/emergency/domain/entities/emergency_alert.dart';
import 'package:medipulse_ai/features/emergency/domain/entities/emergency_contact.dart';
import 'package:medipulse_ai/features/emergency/domain/repositories/emergency_repository.dart';

class EmergencyRepositoryImpl implements EmergencyRepository {

  EmergencyRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final EmergencyRemoteDataSource remoteDataSource;
  final EmergencyLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, EmergencyContact>> addContact(
    EmergencyContact contact,
  ) async {
    try {
      final contactModel = EmergencyContactModel.fromEntity(contact);
      final addedContact = await remoteDataSource.addContact(contactModel);
      await localDataSource.cacheContact(addedContact);
      return Right(addedContact.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, EmergencyContact>> updateContact(
    EmergencyContact contact,
  ) async {
    try {
      final contactModel = EmergencyContactModel.fromEntity(contact);
      final updatedContact = await remoteDataSource.updateContact(contactModel);
      await localDataSource.cacheContact(updatedContact);
      return Right(updatedContact.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, EmergencyContact>> getContact(String contactId) async {
    try {
      final cachedContact = await localDataSource.getCachedContact(contactId);
      if (cachedContact != null) {
        return Right(cachedContact.toEntity());
      }

      final contact = await remoteDataSource.getContact(contactId);
      await localDataSource.cacheContact(contact);
      return Right(contact.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<EmergencyContact>>> getContacts(
    String profileId,
  ) async {
    try {
      final contacts = await remoteDataSource.getContacts(profileId);
      await localDataSource.cacheContacts(contacts);
      return Right(contacts.map((c) => c.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteContact(String contactId) async {
    try {
      await remoteDataSource.deleteContact(contactId);
      await localDataSource.clearCachedContact(contactId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, EmergencyContact>> setPrimaryContact(
    String contactId,
  ) async {
    try {
      final contact = await remoteDataSource.setPrimaryContact(contactId);
      await localDataSource.cacheContact(contact);
      return Right(contact.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, EmergencyAlert>> triggerAlert(
    EmergencyAlert alert,
  ) async {
    try {
      final alertModel = EmergencyAlertModel.fromEntity(alert);
      final triggeredAlert = await remoteDataSource.triggerAlert(alertModel);
      return Right(triggeredAlert.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, EmergencyAlert>> getAlert(String alertId) async {
    try {
      final alert = await remoteDataSource.getAlert(alertId);
      return Right(alert.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<EmergencyAlert>>> getAlerts(
    String profileId,
  ) async {
    try {
      final alerts = await remoteDataSource.getAlerts(profileId);
      return Right(alerts.map((a) => a.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<EmergencyAlert>>> getActiveAlerts(
    String profileId,
  ) async {
    try {
      final alerts = await remoteDataSource.getActiveAlerts(profileId);
      return Right(alerts.map((a) => a.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, EmergencyAlert>> resolveAlert(String alertId) async {
    try {
      final alert = await remoteDataSource.resolveAlert(alertId);
      return Right(alert.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, EmergencyAlert>> cancelAlert(String alertId) async {
    try {
      final alert = await remoteDataSource.cancelAlert(alertId);
      return Right(alert.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> notifyEmergencyContacts(
    String alertId,
  ) async {
    try {
      await remoteDataSource.notifyEmergencyContacts(alertId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> sendLocationUpdate(
    String alertId,
    double latitude,
    double longitude,
  ) async {
    try {
      await remoteDataSource.sendLocationUpdate(alertId, latitude, longitude);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> scheduleSafetyCheck(
    String profileId,
    DateTime scheduledTime,
  ) async {
    try {
      await remoteDataSource.scheduleSafetyCheck(profileId, scheduledTime);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> confirmSafetyCheck(String checkId) async {
    try {
      await remoteDataSource.confirmSafetyCheck(checkId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> triggerSafetyCheckAlert(
    String profileId,
  ) async {
    try {
      await remoteDataSource.triggerSafetyCheckAlert(profileId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getMedicalInfo(
    String profileId,
  ) async {
    try {
      final medicalInfo = await remoteDataSource.getMedicalInfo(profileId);
      return Right(medicalInfo);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> updateMedicalInfo(
    String profileId,
    Map<String, dynamic> medicalInfo,
  ) async {
    try {
      await remoteDataSource.updateMedicalInfo(profileId, medicalInfo);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
