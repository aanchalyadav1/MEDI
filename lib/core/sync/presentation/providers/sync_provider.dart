import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/core/sync/data/repositories/sync_repository_impl.dart';
import 'package:medipulse_ai/core/sync/domain/entities/sync_status.dart';
import 'package:medipulse_ai/core/sync/domain/usecases/get_sync_status_usecase.dart';
import 'package:medipulse_ai/core/sync/domain/usecases/sync_now_usecase.dart';

// Repository Provider
final syncRepositoryProvider = Provider<SyncRepositoryImpl>((ref) {
  throw UnimplementedError('SyncRepository must be initialized in main.dart');
});

// Use Case Providers
final syncNowUseCaseProvider = Provider<SyncNowUseCase>((ref) {
  final repository = ref.watch(syncRepositoryProvider);
  return SyncNowUseCase(repository);
});

final getSyncStatusUseCaseProvider = Provider<GetSyncStatusUseCase>((ref) {
  final repository = ref.watch(syncRepositoryProvider);
  return GetSyncStatusUseCase(repository);
});

// Sync State Provider
class SyncNotifier extends StateNotifier<SyncStatus> {

  SyncNotifier({
    required GetSyncStatusUseCase getSyncStatusUseCase,
    required SyncNowUseCase syncNowUseCase,
  })  : _getSyncStatusUseCase = getSyncStatusUseCase,
        _syncNowUseCase = syncNowUseCase,
        super(const SyncStatus(
          isSyncing: false,
          isOnline: false,
          pendingItems: 0,
          failedItems: 0,
        )) {
    _initSync();
  }
  final GetSyncStatusUseCase _getSyncStatusUseCase;
  final SyncNowUseCase _syncNowUseCase;

  Future<void> _initSync() async {
    await refreshSyncStatus();
  }

  Future<void> refreshSyncStatus() async {
    final result = await _getSyncStatusUseCase();
    result.fold(
      (error) => state = state.copyWith(errorMessage: error.message),
      (status) => state = status,
    );
  }

  Future<void> syncNow() async {
    state = state.copyWith(isSyncing: true, errorMessage: null);
    final result = await _syncNowUseCase();
    result?.fold(
      (error) => state = state.copyWith(
        isSyncing: false,
        errorMessage: error.message,
      ),
      (_) async {
        await refreshSyncStatus();
      },
    );
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}

final syncProvider = StateNotifierProvider<SyncNotifier, SyncStatus>((ref) {
  final syncNowUseCase = ref.watch(syncNowUseCaseProvider);
  final getSyncStatusUseCase = ref.watch(getSyncStatusUseCaseProvider);

  return SyncNotifier(
    getSyncStatusUseCase: getSyncStatusUseCase,
    syncNowUseCase: syncNowUseCase,
  );
});
