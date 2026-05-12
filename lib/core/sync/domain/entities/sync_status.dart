import 'package:equatable/equatable.dart';

class SyncStatus extends Equatable {

  const SyncStatus({
    required this.isSyncing,
    required this.isOnline,
    required this.pendingItems,
    required this.failedItems,
    this.lastSyncTime,
    this.errorMessage,
  });
  final bool isSyncing;
  final bool isOnline;
  final int pendingItems;
  final int failedItems;
  final DateTime? lastSyncTime;
  final String? errorMessage;

  @override
  List<Object?> get props => [
        isSyncing,
        isOnline,
        pendingItems,
        failedItems,
        lastSyncTime,
        errorMessage,
      ];

  bool get needsSync => pendingItems > 0;
  bool get hasErrors => failedItems > 0;
  bool get isHealthy => !hasErrors && !isSyncing;

  SyncStatus copyWith({
    bool? isSyncing,
    bool? isOnline,
    int? pendingItems,
    int? failedItems,
    DateTime? lastSyncTime,
    String? errorMessage,
  }) {
    return SyncStatus(
      isSyncing: isSyncing ?? this.isSyncing,
      isOnline: isOnline ?? this.isOnline,
      pendingItems: pendingItems ?? this.pendingItems,
      failedItems: failedItems ?? this.failedItems,
      lastSyncTime: lastSyncTime ?? this.lastSyncTime,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
