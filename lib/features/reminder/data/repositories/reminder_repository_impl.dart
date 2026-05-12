import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/reminder/data/datasources/reminder_local_datasource.dart';
import 'package:medipulse_ai/features/reminder/data/datasources/reminder_remote_datasource.dart';
import 'package:medipulse_ai/features/reminder/data/models/reminder_escalation_model.dart';
import 'package:medipulse_ai/features/reminder/data/models/reminder_model.dart';
import 'package:medipulse_ai/features/reminder/domain/entities/reminder.dart';
import 'package:medipulse_ai/features/reminder/domain/entities/reminder_escalation.dart';
import 'package:medipulse_ai/features/reminder/domain/repositories/reminder_repository.dart';

class ReminderRepositoryImpl implements ReminderRepository {

  ReminderRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final ReminderRemoteDataSource remoteDataSource;
  final ReminderLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, Reminder>> scheduleReminder(
    Reminder reminder,
  ) async {
    try {
      final reminderModel = ReminderModel.fromEntity(reminder);
      final scheduledReminder = await remoteDataSource.scheduleReminder(reminderModel);
      await localDataSource.cacheReminder(scheduledReminder);
      return Right(scheduledReminder.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Reminder>> updateReminder(
    Reminder reminder,
  ) async {
    try {
      final reminderModel = ReminderModel.fromEntity(reminder);
      final updatedReminder = await remoteDataSource.updateReminder(reminderModel);
      await localDataSource.cacheReminder(updatedReminder);
      return Right(updatedReminder.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Reminder>> getReminder(String reminderId) async {
    try {
      final cachedReminder = await localDataSource.getCachedReminder(reminderId);
      if (cachedReminder != null) {
        return Right(cachedReminder.toEntity());
      }

      final reminder = await remoteDataSource.getReminder(reminderId);
      await localDataSource.cacheReminder(reminder);
      return Right(reminder.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Reminder>>> getReminders(
    String profileId,
  ) async {
    try {
      final cachedReminders = await localDataSource.getCachedReminders(profileId);
      if (cachedReminders.isNotEmpty) {
        return Right(cachedReminders.map((r) => r.toEntity()).toList());
      }

      final reminders = await remoteDataSource.getReminders(profileId);
      await localDataSource.cacheReminders(reminders);
      return Right(reminders.map((r) => r.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Reminder>>> getActiveRemicinders(
    String profileId,
  ) async {
    try {
      final reminders = await remoteDataSource.getActiveReminders(profileId);
      return Right(reminders.map((r) => r.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Reminder>>> getPendingReminders(
    String profileId,
  ) async {
    try {
      final reminders = await remoteDataSource.getPendingReminders(profileId);
      return Right(reminders.map((r) => r.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> cancelReminder(String reminderId) async {
    try {
      await remoteDataSource.cancelReminder(reminderId);
      await localDataSource.clearCachedReminder(reminderId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Reminder>> acknowledgeReminder(
    String reminderId,
  ) async {
    try {
      final reminder = await remoteDataSource.acknowledgeReminder(reminderId);
      await localDataSource.cacheReminder(reminder);
      return Right(reminder.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Reminder>> escalateReminder(
    String reminderId,
  ) async {
    try {
      final reminder = await remoteDataSource.escalateReminder(reminderId);
      await localDataSource.cacheReminder(reminder);
      return Right(reminder.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Reminder>> snoozeReminder(
    String reminderId,
    int minutes,
  ) async {
    try {
      final reminder = await remoteDataSource.snoozeReminder(reminderId, minutes);
      await localDataSource.cacheReminder(reminder);
      return Right(reminder.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<ReminderEscalation>>> getEscalations(
    String reminderId,
  ) async {
    try {
      final escalations = await remoteDataSource.getEscalations(reminderId);
      return Right(escalations.map((e) => e.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> triggerEscalation(
    ReminderEscalation escalation,
  ) async {
    try {
      final escalationModel = ReminderEscalationModel.fromEntity(escalation);
      await remoteDataSource.triggerEscalation(escalationModel);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Reminder>>> getTodayReminders(
    String profileId,
  ) async {
    try {
      final reminders = await remoteDataSource.getTodayReminders(profileId);
      return Right(reminders.map((r) => r.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Reminder>>> getUpcomingReminders(
    String profileId,
    int hours,
  ) async {
    try {
      final reminders = await remoteDataSource.getUpcomingReminders(profileId, hours);
      return Right(reminders.map((r) => r.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
