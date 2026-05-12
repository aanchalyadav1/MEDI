import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/emergency/domain/entities/emergency_contact.dart';
import 'package:medipulse_ai/features/emergency/domain/repositories/emergency_repository.dart';

class AddEmergencyContactUseCase {

  AddEmergencyContactUseCase(this.repository);
  final EmergencyRepository repository;

  Future<Either<ApiException, EmergencyContact>> call(EmergencyContact contact) {
    return repository.addContact(contact);
  }
}
