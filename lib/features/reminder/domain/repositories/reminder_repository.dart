import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/reminder/domain/entities/reminder.dart';
import 'package:medipulse_ai/features/reminder/domain/entities/reminder_escalation.dart';

abstract class ReminderRepository {
  // Reminder CRUD
  Future<Either<ApiException, Reminder>> scheduleReminder(Reminder reminder);

  Future<Either<ApiException, Reminder>> updateReminder(Reminder reminder);

  Future<Either<ApiException, Reminder>> getReminder(String reminderId);

  Future<Either<ApiException, List<Reminder>>> getReminders(String profileId);

  Future<Either<ApiException, List<Reminder>>> getActiveReminders(String profileId);

  Future<Either<ApiException, List<Reminder>>> getPendingReminders(String profileId);

  Future<Either<ApiException, void>> cancelReminder(String reminderId);

  Future<Either<ApiException, Reminder>> acknowledgeReminder(
    String reminderId,
  );

  // Escalation
  Future<Either<ApiException, Reminder>> escalateReminder(
    String reminderId,
  );

  Future<Either<ApiException, Reminder>> snoozeReminder(
    String reminderId,
    int minutes,
  );

  Future<Either<ApiException, List<ReminderEscalation>>> getEscalations(
    String reminderId,
  );

  Future<Either<ApiException, void>> triggerEscalation(
    ReminderEscalation escalation,
  );

  // Batch Operations
  Future<Either<ApiException, List<Reminder>>> getTodayReminders(
    String profileId,
  );

  Future<Either<ApiException, List<Reminder>>> getUpcomingReminders(
    String profileId,
    int hours,
  );
}
