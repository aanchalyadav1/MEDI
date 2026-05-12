import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/emergency/domain/entities/emergency_alert.dart';
import 'package:medipulse_ai/features/emergency/domain/repositories/emergency_repository.dart';

class TriggerEmergencyAlertUseCase {

  TriggerEmergencyAlertUseCase(this.repository);
  final EmergencyRepository repository;

  Future<Either<ApiException, EmergencyAlert>> call(EmergencyAlert alert) {
    return repository.triggerAlert(alert);
  }
}
