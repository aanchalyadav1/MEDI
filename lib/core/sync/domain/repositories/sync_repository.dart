import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/core/sync/domain/entities/sync_queue_item.dart';
import 'package:medipulse_ai/core/sync/domain/entities/sync_status.dart';

abstract class SyncRepository {
  // Queue Management
  Future<Either<ApiException, SyncQueueItem>> addToQueue(SyncQueueItem item);

  Future<Either<ApiException, List<SyncQueueItem>>> getPendingItems();

  Future<Either<ApiException, List<SyncQueueItem>>> getFailedItems();

  Future<Either<ApiException, void>> markAsSynced(String itemId);

  Future<Either<ApiException, void>> markAsFailed(
    String itemId,
    String errorMessage,
  );

  Future<Either<ApiException, void>> removeFromQueue(String itemId);

  Future<Either<ApiException, void>> clearQueue();

  // Sync Operations
  Future<Either<ApiException, void>> syncPendingItems();

  Future<Either<ApiException, void>?> syncNow();

  Future<Either<ApiException, SyncStatus>> getSyncStatus();

  // Conflict Resolution
  Future<Either<ApiException, void>> resolveConflict(
    String itemId,
    Map<String, dynamic> resolvedData,
  );

  // Auto-sync
  Future<Either<ApiException, void>> enableAutoSync();

  Future<Either<ApiException, void>> disableAutoSync();
}
