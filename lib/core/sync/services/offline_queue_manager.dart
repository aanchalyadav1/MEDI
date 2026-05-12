import 'package:uuid/uuid.dart';
import 'package:medipulse_ai/core/sync/data/models/sync_queue_item_model.dart';
import 'package:medipulse_ai/core/sync/domain/entities/sync_queue_item.dart';

class OfflineQueueManager {

  OfflineQueueManager({required this.onAddToQueue});
  final void Function(SyncQueueItem) onAddToQueue;

  final Uuid _uuid = const Uuid();

  void queueInsert(String tableName, Map<String, dynamic> data) {
    final item = SyncQueueItemModel(
      id: _uuid.v4(),
      tableName: tableName,
      operation: 'insert',
      data: data,
      retryCount: 0,
      status: 'pending',
      createdAt: DateTime.now(),
    );
    onAddToQueue(item.toEntity());
  }

  void queueUpdate(
    String tableName,
    String recordId,
    Map<String, dynamic> data,
  ) {
    final item = SyncQueueItemModel(
      id: _uuid.v4(),
      tableName: tableName,
      operation: 'update',
      data: data,
      recordId: recordId,
      retryCount: 0,
      status: 'pending',
      createdAt: DateTime.now(),
    );
    onAddToQueue(item.toEntity());
  }

  void queueDelete(String tableName, String recordId) {
    final item = SyncQueueItemModel(
      id: _uuid.v4(),
      tableName: tableName,
      operation: 'delete',
      data: {'id': recordId},
      recordId: recordId,
      retryCount: 0,
      status: 'pending',
      createdAt: DateTime.now(),
    );
    onAddToQueue(item.toEntity());
  }
}
