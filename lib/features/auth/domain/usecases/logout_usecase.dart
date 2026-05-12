import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/auth/domain/repositories/auth_repository.dart';

class LogoutUseCase {

  LogoutUseCase(this.repository);
  final AuthRepository repository;

  Future<Either<ApiException, void>> call() {
    return repository.logout();
  }
}
