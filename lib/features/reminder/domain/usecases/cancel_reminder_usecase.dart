import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/reminder/domain/repositories/reminder_repository.dart';

class CancelReminderUseCase {

  CancelReminderUseCase(this.repository);
  final ReminderRepository repository;

  Future<Either<ApiException, void>> call(String reminderId) {
    return repository.cancelReminder(reminderId);
  }
}
