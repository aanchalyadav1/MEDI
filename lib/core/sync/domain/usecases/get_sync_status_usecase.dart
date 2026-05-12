import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/core/sync/domain/entities/sync_status.dart';
import 'package:medipulse_ai/core/sync/domain/repositories/sync_repository.dart';

class GetSyncStatusUseCase {

  GetSyncStatusUseCase(this.repository);
  final SyncRepository repository;

  Future<Either<ApiException, SyncStatus>> call() {
    return repository.getSyncStatus();
  }
}
