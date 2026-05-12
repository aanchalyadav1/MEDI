import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/core/network/network_info.dart';
import 'package:medipulse_ai/core/sync/data/datasources/sync_local_datasource.dart';
import 'package:medipulse_ai/core/sync/data/models/sync_queue_item_model.dart';
import 'package:medipulse_ai/core/sync/domain/entities/sync_queue_item.dart';
import 'package:medipulse_ai/core/sync/domain/entities/sync_status.dart';
import 'package:medipulse_ai/core/sync/domain/repositories/sync_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SyncRepositoryImpl implements SyncRepository {

  SyncRepositoryImpl({
    required this.localDataSource,
    required this.networkInfo,
    required this.supabaseClient,
  });
  final SyncLocalDataSource localDataSource;
  final NetworkInfo networkInfo;
  final SupabaseClient supabaseClient;

  @override
  Future<Either<ApiException, SyncQueueItem>> addToQueue(
    SyncQueueItem item,
  ) async {
    try {
      final itemModel = SyncQueueItemModel.fromEntity(item);
      await localDataSource.addToQueue(itemModel);
      return Right(item);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<SyncQueueItem>>> getPendingItems() async {
    try {
      final items = await localDataSource.getPendingItems();
      return Right(items.map((i) => i.toEntity()).toList());
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<SyncQueueItem>>> getFailedItems() async {
    try {
      final items = await localDataSource.getFailedItems();
      return Right(items.map((i) => i.toEntity()).toList());
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> markAsSynced(String itemId) async {
    try {
      await localDataSource.markAsSynced(itemId);
      return const Right(null);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> markAsFailed(
    String itemId,
    String errorMessage,
  ) async {
    try {
      await localDataSource.markAsFailed(itemId, errorMessage);
      return const Right(null);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> removeFromQueue(String itemId) async {
    try {
      await localDataSource.removeFromQueue(itemId);
      return const Right(null);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> clearQueue() async {
    try {
      await localDataSource.clearQueue();
      return const Right(null);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> syncPendingItems() async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        return const Left(NetworkException(message: 'No internet connection'));
      }

      final pendingItems = await localDataSource.getPendingItems();
      for (final item in pendingItems) {
        await _syncItem(item);
      }

      return const Right(null);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  Future<void> _syncItem(SyncQueueItemModel item) async {
    try {
      final table = supabaseClient.from(item.tableName);

      switch (item.operation) {
        case 'insert':
          await table.insert(item.data);
          break;
        case 'update':
          await table.update(item.data).eq('id', item.recordId);
          break;
        case 'delete':
          await table.delete().eq('id', item.recordId);
          break;
        default:
          throw ApiException(message: 'Unknown operation: ${item.operation}');
      }

      await localDataSource.markAsSynced(item.id);
    } catch (e) {
      await localDataSource.markAsFailed(item.id, e.toString());
    }
  }

  @override
  Future<Either<ApiException, void>?> syncNow() async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      return const Left(NetworkException(message: 'No internet connection'));
    }
    return syncPendingItems();
  }

  @override
  Future<Either<ApiException, SyncStatus>> getSyncStatus() async {
    try {
      final isConnected = await networkInfo.isConnected;
      final pendingCount = await localDataSource.getPendingCount();
      final failedCount = await localDataSource.getFailedCount();

      final status = SyncStatus(
        isSyncing: false,
        isOnline: isConnected,
        pendingItems: pendingCount,
        failedItems: failedCount,
      );

      return Right(status);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> resolveConflict(
    String itemId,
    Map<String, dynamic> resolvedData,
  ) async {
    try {
      final item = await localDataSource.getQueueItem(itemId);
      if (item == null) {
        return const Left(NotFoundException(message: 'Item not found'));
      }

      final updatedItem = item.copyWith(
        data: resolvedData,
        retryCount: 0,
        status: 'pending',
      );

      await localDataSource.addToQueue(updatedItem);
      return const Right(null);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> enableAutoSync() async {
    // Auto-sync would be implemented with a background service
    // For now, this is a placeholder
    return const Right(null);
  }

  @override
  Future<Either<ApiException, void>> disableAutoSync() async {
    // Auto-sync would be implemented with a background service
    // For now, this is a placeholder
    return const Right(null);
  }
}
