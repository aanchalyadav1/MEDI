import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/core/sync/domain/repositories/sync_repository.dart';

class SyncNowUseCase {

  SyncNowUseCase(this.repository);
  final SyncRepository repository;

  Future<Either<ApiException, void>?> call() {
    return repository.syncNow();
  }
}
