import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/reminder/domain/entities/reminder.dart';
import 'package:medipulse_ai/features/reminder/domain/repositories/reminder_repository.dart';

class SnoozeReminderUseCase {

  SnoozeReminderUseCase(this.repository);
  final ReminderRepository repository;

  Future<Either<ApiException, Reminder>> call(
    String reminderId,
    int minutes,
  ) {
    return repository.snoozeReminder(reminderId, minutes);
  }
}
