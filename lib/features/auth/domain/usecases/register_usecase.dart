import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/auth/domain/entities/user.dart';
import 'package:medipulse_ai/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {

  RegisterUseCase(this.repository);
  final AuthRepository repository;

  Future<Either<ApiException, User>> call({
    required String email,
    required String password,
    required String fullName,
    required String role,
  }) {
    return repository.registerWithEmail(
      email: email,
      password: password,
      fullName: fullName,
      role: role,
    );
  }
}
