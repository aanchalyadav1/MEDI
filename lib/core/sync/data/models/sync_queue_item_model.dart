import 'package:medipulse_ai/core/sync/domain/entities/sync_queue_item.dart';

class SyncQueueItemModel extends SyncQueueItem {

  factory SyncQueueItemModel.fromEntity(SyncQueueItem item) {
    return SyncQueueItemModel(
      id: item.id,
      tableName: item.tableName,
      operation: item.operation,
      data: item.data,
      recordId: item.recordId,
      retryCount: item.retryCount,
      status: item.status,
      errorMessage: item.errorMessage,
      createdAt: item.createdAt,
      lastAttemptAt: item.lastAttemptAt,
      syncedAt: item.syncedAt,
    );
  }
  const SyncQueueItemModel({
    required super.id,
    required super.tableName,
    required super.operation,
    required super.data,
    super.recordId,
    required super.retryCount,
    required super.status,
    super.errorMessage,
    required super.createdAt,
    super.lastAttemptAt,
    super.syncedAt,
  });

  factory SyncQueueItemModel.fromJson(Map<String, dynamic> json) {
    return SyncQueueItemModel(
      id: json['id'] as String,
      tableName: json['table_name'] as String,
      operation: json['operation'] as String,
      data: json['data'] as Map<String, dynamic>,
      recordId: json['record_id'] as String?,
      retryCount: json['retry_count'] as int? ?? 0,
      status: json['status'] as String? ?? 'pending',
      errorMessage: json['error_message'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      lastAttemptAt: json['last_attempt_at'] != null
          ? DateTime.parse(json['last_attempt_at'] as String)
          : null,
      syncedAt: json['synced_at'] != null
          ? DateTime.parse(json['synced_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'table_name': tableName,
      'operation': operation,
      'data': data,
      'record_id': recordId,
      'retry_count': retryCount,
      'status': status,
      'error_message': errorMessage,
      'created_at': createdAt.toIso8601String(),
      'last_attempt_at': lastAttemptAt?.toIso8601String(),
      'synced_at': syncedAt?.toIso8601String(),
    };
  }

  @override
  SyncQueueItem toEntity() {
    return SyncQueueItem(
      id: id,
      tableName: tableName,
      operation: operation,
      data: data,
      recordId: recordId,
      retryCount: retryCount,
      status: status,
      errorMessage: errorMessage,
      createdAt: createdAt,
      lastAttemptAt: lastAttemptAt,
      syncedAt: syncedAt,
    );
  }
}
