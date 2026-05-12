import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/auth/domain/entities/user.dart';
import 'package:medipulse_ai/features/auth/domain/repositories/auth_repository.dart';

class GetCurrentUserUseCase {

  GetCurrentUserUseCase(this.repository);
  final AuthRepository repository;

  Future<Either<ApiException, User>> call() {
    return repository.getCurrentUser();
  }
}
