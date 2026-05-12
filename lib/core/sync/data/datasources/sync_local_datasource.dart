import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/core/sync/data/models/sync_queue_item_model.dart';
import 'package:medipulse_ai/core/sync/domain/entities/sync_queue_item.dart';

abstract class SyncLocalDataSource {
  Future<void> addToQueue(SyncQueueItemModel item);
  Future<SyncQueueItemModel?> getQueueItem(String itemId);
  Future<List<SyncQueueItemModel>> getPendingItems();
  Future<List<SyncQueueItemModel>> getFailedItems();
  Future<void> markAsSynced(String itemId);
  Future<void> markAsFailed(String itemId, String errorMessage);
  Future<void> removeFromQueue(String itemId);
  Future<void> clearQueue();
  Future<int> getPendingCount();
  Future<int> getFailedCount();
}

class SyncLocalDataSourceImpl implements SyncLocalDataSource {

  SyncLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _syncQueueBoxName = 'sync_queue';
  static const String _itemPrefix = 'sync_item_';
  static const String _pendingListKey = 'pending_items';
  static const String _failedListKey = 'failed_items';

  @override
  Future<void> addToQueue(SyncQueueItemModel item) async {
    try {
      final box = await hive.openBox(_syncQueueBoxName);
      await box.put('$_itemPrefix${item.id}', item.toJson());
      
      final pendingItems = box.get(_pendingListKey, defaultValue: <String>[]) as List;
      pendingItems.add(item.id);
      await box.put(_pendingListKey, pendingItems);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<SyncQueueItemModel?> getQueueItem(String itemId) async {
    try {
      final box = await hive.openBox(_syncQueueBoxName);
      final itemData = box.get('$_itemPrefix$itemId');
      if (itemData == null) return null;
      return SyncQueueItemModel.fromJson(itemData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<SyncQueueItemModel>> getPendingItems() async {
    try {
      final box = await hive.openBox(_syncQueueBoxName);
      final pendingIds = box.get(_pendingListKey, defaultValue: <String>[]) as List;
      
      final items = <SyncQueueItemModel>[];
      for (final itemId in pendingIds) {
        final item = await getQueueItem(itemId as String);
        if (item != null && item.isPending) {
          items.add(item);
        }
      }
      return items;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<SyncQueueItemModel>> getFailedItems() async {
    try {
      final box = await hive.openBox(_syncQueueBoxName);
      final failedIds = box.get(_failedListKey, defaultValue: <String>[]) as List;
      
      final items = <SyncQueueItemModel>[];
      for (final itemId in failedIds) {
        final item = await getQueueItem(itemId as String);
        if (item != null && item.isFailed) {
          items.add(item);
        }
      }
      return items;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> markAsSynced(String itemId) async {
    try {
      final box = await hive.openBox(_syncQueueBoxName);
      final item = await getQueueItem(itemId);
      if (item == null) return;

      final updatedItem = item.copyWith(
        status: 'synced',
        syncedAt: DateTime.now(),
      );
      await box.put('$_itemPrefix$itemId', updatedItem.toJson());

      // Remove from pending list
      final pendingItems = box.get(_pendingListKey, defaultValue: <String>[]) as List;
      pendingItems.remove(itemId);
      await box.put(_pendingListKey, pendingItems);

      // Remove from failed list if present
      final failedItems = box.get(_failedListKey, defaultValue: <String>[]) as List;
      failedItems.remove(itemId);
      await box.put(_failedListKey, failedItems);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> markAsFailed(String itemId, String errorMessage) async {
    try {
      final box = await hive.openBox(_syncQueueBoxName);
      final item = await getQueueItem(itemId);
      if (item == null) return;

      final updatedItem = item.copyWith(
        status: 'failed',
        errorMessage: errorMessage,
        retryCount: item.retryCount + 1,
        lastAttemptAt: DateTime.now(),
      );
      await box.put('$_itemPrefix$itemId', updatedItem.toJson());

      // Remove from pending list
      final pendingItems = box.get(_pendingListKey, defaultValue: <String>[]) as List;
      pendingItems.remove(itemId);
      await box.put(_pendingListKey, pendingItems);

      // Add to failed list
      final failedItems = box.get(_failedListKey, defaultValue: <String>[]) as List;
      if (!failedItems.contains(itemId)) {
        failedItems.add(itemId);
        await box.put(_failedListKey, failedItems);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> removeFromQueue(String itemId) async {
    try {
      final box = await hive.openBox(_syncQueueBoxName);
      await box.delete('$_itemPrefix$itemId');

      final pendingItems = box.get(_pendingListKey, defaultValue: <String>[]) as List;
      pendingItems.remove(itemId);
      await box.put(_pendingListKey, pendingItems);

      final failedItems = box.get(_failedListKey, defaultValue: <String>[]) as List;
      failedItems.remove(itemId);
      await box.put(_failedListKey, failedItems);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearQueue() async {
    try {
      final box = await hive.openBox(_syncQueueBoxName);
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<int> getPendingCount() async {
    try {
      final box = await hive.openBox(_syncQueueBoxName);
      final pendingIds = box.get(_pendingListKey, defaultValue: <String>[]) as List;
      return pendingIds.length;
    } catch (e) {
      return 0;
    }
  }

  @override
  Future<int> getFailedCount() async {
    try {
      final box = await hive.openBox(_syncQueueBoxName);
      final failedIds = box.get(_failedListKey, defaultValue: <String>[]) as List;
      return failedIds.length;
    } catch (e) {
      return 0;
    }
  }
}
