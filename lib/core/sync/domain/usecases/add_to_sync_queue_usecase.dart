import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/core/sync/domain/entities/sync_queue_item.dart';
import 'package:medipulse_ai/core/sync/domain/repositories/sync_repository.dart';

class AddToSyncQueueUseCase {

  AddToSyncQueueUseCase(this.repository);
  final SyncRepository repository;

  Future<Either<ApiException, SyncQueueItem>> call(SyncQueueItem item) {
    return repository.addToQueue(item);
  }
}
