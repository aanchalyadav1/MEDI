import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:medipulse_ai/core/network/network_info.dart';
import 'package:medipulse_ai/core/sync/domain/repositories/sync_repository.dart';

class SyncService {

  SyncService({
    required this.syncRepository,
    required this.networkInfo,
    required this.connectivity,
  });
  final SyncRepository syncRepository;
  final NetworkInfo networkInfo;
  final Connectivity connectivity;

  Timer? _syncTimer;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  bool _isAutoSyncEnabled = false;

  void enableAutoSync({Duration interval = const Duration(minutes: 5)}) {
    if (_isAutoSyncEnabled) return;

    _isAutoSyncEnabled = true;

    // Listen for connectivity changes
    _connectivitySubscription = connectivity.onConnectivityChanged.listen(
      (results) async {
        final isConnected = !results.contains(ConnectivityResult.none);
        if (isConnected) {
          await syncRepository.syncPendingItems();
        }
      },
    );

    // Periodic sync
    _syncTimer = Timer.periodic(interval, (_) async {
      if (_isAutoSyncEnabled) {
        await syncRepository.syncPendingItems();
      }
    });
  }

  void disableAutoSync() {
    _isAutoSyncEnabled = false;
    _syncTimer?.cancel();
    _syncTimer = null;
    _connectivitySubscription?.cancel();
    _connectivitySubscription = null;
  }

  void dispose() {
    disableAutoSync();
  }
}
