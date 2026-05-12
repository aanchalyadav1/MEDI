import 'package:equatable/equatable.dart';

class SyncQueueItem extends Equatable {

  const SyncQueueItem({
    required this.id,
    required this.tableName,
    required this.operation,
    required this.data,
    this.recordId,
    required this.retryCount,
    required this.status,
    this.errorMessage,
    required this.createdAt,
    this.lastAttemptAt,
    this.syncedAt,
  });
  final String id;
  final String tableName;
  final String operation;
  final Map<String, dynamic> data;
  final String? recordId;
  final int retryCount;
  final String status;
  final String? errorMessage;
  final DateTime createdAt;
  final DateTime? lastAttemptAt;
  final DateTime? syncedAt;

  @override
  List<Object?> get props => [
        id,
        tableName,
        operation,
        data,
        recordId,
        retryCount,
        status,
        errorMessage,
        createdAt,
        lastAttemptAt,
        syncedAt,
      ];

  bool get isPending => status == 'pending';
  bool get isSynced => status == 'synced';
  bool get isFailed => status == 'failed';
  bool get canRetry => retryCount < 3;
  bool get isMaxRetriesReached => retryCount >= 3;

  SyncQueueItem copyWith({
    String? id,
    String? tableName,
    String? operation,
    Map<String, dynamic>? data,
    String? recordId,
    int? retryCount,
    String? status,
    String? errorMessage,
    DateTime? createdAt,
    DateTime? lastAttemptAt,
    DateTime? syncedAt,
  }) {
    return SyncQueueItem(
      id: id ?? this.id,
      tableName: tableName ?? this.tableName,
      operation: operation ?? this.operation,
      data: data ?? this.data,
      recordId: recordId ?? this.recordId,
      retryCount: retryCount ?? this.retryCount,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
      syncedAt: syncedAt ?? this.syncedAt,
    );
  }
}
