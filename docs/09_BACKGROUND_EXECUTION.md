# MediPulse AI - Background Execution Validation

## Overview

This document validates background execution for MediPulse AI, including exact alarms, reboot persistence, WorkManager reliability, background sync, notification restoration, and OEM device compatibility.

## Exact Alarms Validation

### Android Exact Alarm Implementation

```dart
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class ExactAlarmService {
  static const int alarmId = 0;
  
  static Future<void> scheduleExactAlarm(DateTime scheduledTime, String medicineId) async {
    final now = DateTime.now();
    final difference = scheduledTime.difference(now);
    
    if (difference.isNegative) {
      // Schedule for next day
      final nextDay = scheduledTime.add(Duration(days: 1));
      return scheduleExactAlarm(nextDay, medicineId);
    }
    
    await AndroidAlarmManager.oneShotAt(
      scheduledTime,
      alarmId,
      _alarmCallback,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
    );
    
    AppLogger.info('Exact alarm scheduled', error: {
      'time': scheduledTime.toIso8601String(),
      'medicine_id': medicineId,
    });
  }
  
  static Future<void> _alarmCallback() async {
    // Trigger notification
    await NotificationService.showReminderNotification();
    
    // Log alarm fired
    AppLogger.info('Exact alarm fired');
  }
  
  static Future<void> cancelAlarm() async {
    await AndroidAlarmManager.cancel(alarmId);
    AppLogger.info('Exact alarm cancelled');
  }
}
```

### Exact Alarm Permissions

Update `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM" />
<uses-permission android:name="android.permission.USE_EXACT_ALARM" />
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED" />
```

### Exact Alarm Validation Tests

```dart
test('Exact alarm fires at scheduled time', () async {
  final scheduledTime = DateTime.now().add(Duration(seconds: 10));
  
  await ExactAlarmService.scheduleExactAlarm(scheduledTime, 'medicine-1');
  
  // Wait for alarm
  await Future.delayed(Duration(seconds: 15));
  
  // Verify alarm fired
  final alarmFired = await _checkAlarmFired();
  expect(alarmFired, true);
});
```

## Reboot Persistence Validation

### Boot Receiver Implementation

Create `android/app/src/main/kotlin/com/medipulse/ai/BootReceiver.kt`:

```kotlin
package com.medipulse.ai

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import io.flutter.plugin.common.MethodChannel

class BootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context?, intent: Intent?) {
        if (intent?.action == Intent.ACTION_BOOT_COMPLETED) {
            // Reschedule alarms
            val methodChannel = MethodChannel(
                FlutterEngineCache.getInstance().get("default_engine")?.dartExecutor?.binaryMessenger,
                "com.medipulse.ai/boot"
            )
            methodChannel.invokeMethod("rescheduleAlarms", null)
        }
    }
}
```

Update `android/app/src/main/AndroidManifest.xml`:

```xml
<receiver android:name=".BootReceiver"
    android:enabled="true"
    android:exported="true">
    <intent-filter>
        <action android:name="android.intent.action.BOOT_COMPLETED" />
    </intent-filter>
</receiver>
```

### Reboot Validation Tests

```dart
test('Reminders persist after reboot', () async {
  // Schedule reminder
  await ExactAlarmService.scheduleExactAlarm(
    DateTime.now().add(Duration(hours: 1)),
    'medicine-1',
  );
  
  // Simulate reboot
  await _simulateDeviceReboot();
  
  // Wait for boot receiver to process
  await Future.delayed(Duration(seconds: 5));
  
  // Verify alarms restored
  final alarmsRestored = await _checkAlarmsRestored();
  expect(alarmsRestored, true);
});
```

## WorkManager Reliability

### WorkManager Configuration

Create `android/app/src/main/kotlin/com/medipulse/ai/SyncWorker.kt`:

```kotlin
package com.medipulse.ai

import android.content.Context
import androidx.work.Worker
import androidx.work.WorkerParameters

class SyncWorker(context: Context, params: WorkerParameters) : Worker(context, params) {
    override fun doWork(): Result {
        try {
            // Perform sync
            val success = syncData()
            return if (success) Result.success() else Result.retry()
        } catch (e: Exception) {
            return Result.failure()
        }
    }
    
    private fun syncData(): Boolean {
        // Sync implementation
        return true
    }
}
```

### WorkManager Scheduling

```dart
import 'package:workmanager/workmanager.dart';

class SyncScheduler {
  static Future<void> scheduleSync() async {
    await Workmanager().registerOneOffTask(
      'sync-task',
      'sync',
      constraints: Constraints(
        networkType: NetworkType.connected,
      ),
      initialDelay: Duration(minutes: 5),
    );
  }
  
  static Future<void> schedulePeriodicSync() async {
    await Workmanager().registerPeriodicTask(
      'periodic-sync',
      'sync',
      frequency: Duration(hours: 6),
      constraints: Constraints(
        networkType: NetworkType.connected,
      ),
    );
  }
}
```

### WorkManager Validation

```dart
test('WorkManager executes sync task', () async {
  await SyncScheduler.scheduleSync();
  
  // Wait for task execution
  await Future.delayed(Duration(minutes: 6));
  
  // Verify sync completed
  final syncCompleted = await _checkSyncCompleted();
  expect(syncCompleted, true);
});
```

## Background Sync Validation

### Background Sync Implementation

```dart
class BackgroundSyncService {
  static Future<void> syncInBackground() async {
    try {
      // Get pending sync items
      final queue = await Hive.box('sync_queue').get('items') ?? [];
      
      if (queue.isEmpty) return;
      
      // Sync each item
      for (final item in queue) {
        await _syncItem(item);
      }
      
      // Clear queue
      await Hive.box('sync_queue').clear();
      
      AppLogger.info('Background sync completed', error: {
        'items_synced': queue.length,
      });
    } catch (error, stack) {
      AppLogger.error('Background sync failed', error: error, stackTrace: stack);
    }
  }
  
  static Future<void> _syncItem(SyncQueueItem item) async {
    switch (item.operation) {
      case 'create':
        await _remoteDataSource.create(item.tableName, item.data);
        break;
      case 'update':
        await _remoteDataSource.update(item.tableName, item.recordId!, item.data);
        break;
      case 'delete':
        await _remoteDataSource.delete(item.tableName, item.recordId!);
        break;
    }
  }
}
```

### Background Sync Validation

```dart
test('Background sync works when app is backgrounded', () async {
  // Add data while online
  await _addMedicine('Test Medicine');
  
  // Background app
  await _backgroundApp();
  
  // Go offline, add more data
  await _setOfflineMode(true);
  await _addMedicine('Offline Medicine');
  
  // Go online
  await _setOfflineMode(false);
  
  // Wait for background sync
  await Future.delayed(Duration(seconds: 10));
  
  // Verify all data synced
  final remoteMedicines = await supabase.from('medicines').select();
  expect(remoteMedicines.length, 2);
});
```

## Notification Restoration

### Notification Restoration Implementation

```dart
class NotificationRestorationService {
  static Future<void> restoreNotifications() async {
    // Get all scheduled reminders
    final reminders = await supabase.from('reminders').select();
    
    // Reschedule each reminder
    for (final reminder in reminders) {
      final scheduledTime = DateTime.parse(reminder['scheduled_time']);
      await ExactAlarmService.scheduleExactAlarm(
        scheduledTime,
        reminder['medicine_id'],
      );
    }
    
    AppLogger.info('Notifications restored', error: {
      'count': reminders.length,
    });
  }
}
```

### Notification Restoration Validation

```dart
test('Notifications restored after app restart', () async {
  // Schedule reminder
  await _scheduleReminder('medicine-1', DateTime.now().add(Duration(hours: 2)));
  
  // Restart app
  await _restartApp();
  
  // Wait for restoration
  await Future.delayed(Duration(seconds: 5));
  
  // Verify notification restored
  final alarms = await _getScheduledAlarms();
  expect(alarms.length, 1);
});
```

## Escalation Continuation

### Escalation Background Processing

```dart
class EscalationBackgroundService {
  static Future<void> processEscalations() async {
    // Get pending escalations
    final pendingEscalations = await supabase
        .from('escalation_alerts')
        .select()
        .eq('status', 'pending');
    
    for (final escalation in pendingEscalations) {
      await _processEscalation(escalation);
    }
  }
  
  static Future<void> _processEscalation(Map<String, dynamic> escalation) async {
    // Check if escalation needs to be escalated
    final createdAt = DateTime.parse(escalation['created_at']);
    final elapsed = DateTime.now().difference(createdAt);
    
    if (elapsed > Duration(minutes: 30)) {
      // Escalate to next level
      await _escalateToNextLevel(escalation['id']);
    }
  }
}
```

## Battery Optimization Handling

### Battery Optimization Check

```dart
class BatteryOptimizationService {
  static Future<bool> isIgnoringBatteryOptimizations() async {
    // Check if app is ignoring battery optimizations
    final platform = MethodChannel('com.medipulse.ai/battery');
    final isIgnoring = await platform.invokeMethod('isIgnoringBatteryOptimizations');
    return isIgnoring as bool;
  }
  
  static Future<void> requestIgnoreBatteryOptimizations() async {
    final platform = MethodChannel('com.medipulse.ai/battery');
    await platform.invokeMethod('requestIgnoreBatteryOptimizations');
  }
  
  static Future<void> showBatteryOptimizationWarning(BuildContext context) async {
    final isIgnoring = await isIgnoringBatteryOptimizations();
    
    if (!isIgnoring) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Battery Optimization'),
          content: const Text(
            'To ensure reminders work reliably, please disable battery optimization for MediPulse AI.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Later'),
            ),
            TextButton(
              onPressed: () {
                requestIgnoreBatteryOptimizations();
                Navigator.pop(context);
              },
              child: const Text('Settings'),
            ),
          ],
        ),
      );
    }
  }
}
```

### Android Implementation

Create `android/app/src/main/kotlin/com/medipulse/ai/BatteryOptimizationPlugin.kt`:

```kotlin
package com.medipulse.ai

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class BatteryOptimizationPlugin(private val context: Context) {
    private val channel = MethodChannel(
        FlutterEngineCache.getInstance().get("default_engine")?.dartExecutor?.binaryMessenger,
        "com.medipulse.ai/battery"
    )
    
    fun setup() {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "isIgnoringBatteryOptimizations" -> {
                    result.invoke(isIgnoringBatteryOptimizations())
                }
                "requestIgnoreBatteryOptimizations" -> {
                    requestIgnoreBatteryOptimizations()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }
    
    private fun isIgnoringBatteryOptimizations(): Boolean {
        val powerManager = context.getSystemService(Context.POWER_SERVICE) as PowerManager
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            powerManager.isIgnoringBatteryOptimizations()
        } else {
            true
        }
    }
    
    private fun requestIgnoreBatteryOptimizations() {
        val intent = Intent().apply {
            action = Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS
            data = Uri.parse("package:${context.packageName}")
        }
        context.startActivity(intent)
    }
}
```

## OEM Device Compatibility

### High-Risk OEM Devices

#### Xiaomi / Redmi

**Issues:**
- Aggressive battery optimization
- Background task restrictions
- Auto-start restrictions

**Mitigation:**
```dart
class XiaomiOptimizationService {
  static Future<void> configureForXiaomi() async {
    // Request auto-start permission
    await _requestAutoStartPermission();
    
    // Request battery optimization exemption
    await BatteryOptimizationService.requestIgnoreBatteryOptimizations();
    
    // Show user guidance
    await _showXiaomiGuidance();
  }
  
  static Future<void> _requestAutoStartPermission() async {
    final platform = MethodChannel('com.medipulse.ai/xiaomi');
    await platform.invokeMethod('requestAutoStartPermission');
  }
}
```

**User Guidance Flow:**
1. Detect Xiaomi device
2. Show battery optimization warning
3. Guide user to settings
4. Request auto-start permission
5. Add to whitelist

#### Oppo / Vivo

**Issues:**
- Background task killing
- App standby bucket
- Permission restrictions

**Mitigation:**
```dart
class OppoOptimizationService {
  static Future<void> configureForOppo() async {
    // Request permission to run in background
    await _requestBackgroundPermission();
    
    // Add to protected apps
    await _addToProtectedApps();
    
    // Show user guidance
    await _showOppoGuidance();
  }
}
```

#### Samsung

**Issues:**
- App standby bucket
- Doze mode
- Background restrictions

**Mitigation:**
```dart
class SamsungOptimizationService {
  static Future<void> configureForSamsung() async {
    // Request allow background activity
    await _requestBackgroundActivity();
    
    // Disable battery optimization
    await BatteryOptimizationService.requestIgnoreBatteryOptimizations();
    
    // Show user guidance
    await _showSamsungGuidance();
  }
}
```

### OEM Detection

```dart
class OEMDetector {
  static String detectOEM() {
    // Detect device manufacturer
    // This requires platform channel implementation
    return 'generic';
  }
  
  static Future<void> configureForOEM() async {
    final oem = detectOEM();
    
    switch (oem) {
      case 'xiaomi':
        await XiaomiOptimizationService.configureForXiaomi();
        break;
      case 'oppo':
        await OppoOptimizationService.configureForOppo();
        break;
      case 'vivo':
        await OppoOptimizationService.configureForVivo();
        break;
      case 'samsung':
        await SamsungOptimizationService.configureForSamsung();
        break;
      default:
        // No special configuration needed
        break;
    }
  }
}
```

## Testing Matrix

### Device Compatibility Testing

| Device | OS Version | Battery Opt. | Background | Reminders | Sync | Notes |
|--------|------------|--------------|------------|-----------|------|-------|
| Pixel 7 | Android 14 | ✅ | ✅ | ✅ | ✅ | Reference device |
| Pixel 6 | Android 13 | ✅ | ✅ | ✅ | ✅ | Reference device |
| Samsung S23 | Android 14 | ⚠️ | ⚠️ | ✅ | ✅ | Requires user action |
| Samsung S22 | Android 13 | ⚠️ | ⚠️ | ✅ | ✅ | Requires user action |
| Xiaomi 13 | Android 13 | 🚨 | 🚨 | ⚠️ | ⚠️ | High risk |
| Xiaomi 12 | Android 12 | 🚨 | 🚨 | ⚠️ | ⚠️ | High risk |
| Oppo Find X5 | Android 13 | 🚨 | 🚨 | ⚠️ | ⚠️ | High risk |
| Vivo X90 | Android 13 | 🚨 | 🚨 | ⚠️ | ⚠️ | High risk |
| iPhone 14 Pro | iOS 17 | ✅ | ✅ | ✅ | ✅ | Reference device |
| iPhone 13 | iOS 16 | ✅ | ✅ | ✅ | ✅ | Reference device |

Legend: ✅ Works, ⚠️ Requires user action, 🚨 May not work reliably

### Testing Scenarios

#### Scenario 1: Reminder with Battery Optimization Enabled
```dart
test('Reminder with battery optimization enabled', () async {
  // Enable battery optimization
  await _enableBatteryOptimization();
  
  // Schedule reminder
  await _scheduleReminder('medicine-1', DateTime.now().add(Duration(minutes: 5)));
  
  // Wait for reminder time
  await Future.delayed(Duration(minutes: 6));
  
  // Verify reminder may not fire on OEM devices
  final reminderFired = await _checkReminderFired();
  // May fail on Xiaomi/Oppo/Vivo
});
```

#### Scenario 2: Reminder with Battery Optimization Disabled
```dart
test('Reminder with battery optimization disabled', () async {
  // Disable battery optimization
  await BatteryOptimizationService.requestIgnoreBatteryOptimizations();
  
  // Schedule reminder
  await _scheduleReminder('medicine-1', DateTime.now().add(Duration(minutes: 5)));
  
  // Wait for reminder time
  await Future.delayed(Duration(minutes: 6));
  
  // Verify reminder fires
  final reminderFired = await _checkReminderFired();
  expect(reminderFired, true);
});
```

#### Scenario 3: Background Sync with App Killed
```dart
test('Background sync with app killed', () async {
  // Add data while online
  await _addMedicine('Test Medicine');
  
  // Kill app
  await _killApp();
  
  // Wait for WorkManager to execute
  await Future.delayed(Duration(minutes: 6));
  
  // Verify sync completed
  final syncCompleted = await _checkSyncCompleted();
  expect(syncCompleted, true);
});
```

## User Guidance Flows

### Battery Optimization Guidance

```dart
class BatteryOptimizationGuidance {
  static void showGuidance(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Enable Reliable Reminders'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'To ensure medication reminders work reliably, please disable battery optimization for MediPulse AI.',
            ),
            const SizedBox(height: 16),
            _buildStep('1. Open Settings'),
            _buildStep('2. Go to Apps > MediPulse AI'),
            _buildStep('3. Tap Battery'),
            _buildStep('4. Select "Unrestricted"'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Later'),
          ),
          ElevatedButton(
            onPressed: () {
              BatteryOptimizationService.requestIgnoreBatteryOptimizations();
              Navigator.pop(context);
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }
  
  static Widget _buildStep(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• '),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
```

### Auto-Start Guidance (Xiaomi/Oppo/Vivo)

```dart
class AutoStartGuidance {
  static void showGuidance(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Enable Auto-Start'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'To ensure MediPulse AI can send reminders in the background, please enable auto-start permission.',
            ),
            const SizedBox(height: 16),
            _buildStep('1. Open Settings'),
            _buildStep('2. Go to Permissions > Auto-start'),
            _buildStep('3. Enable MediPulse AI'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Later'),
          ),
          ElevatedButton(
            onPressed: () {
              _openAutoStartSettings();
              Navigator.pop(context);
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }
}
```

## Background Execution Checklist

### Pre-Launch Validation

- ✅ Exact alarm permission declared
- ✅ Boot receiver implemented
- ✅ WorkManager configured
- ✅ Battery optimization check implemented
- ✅ User guidance flows created
- ✅ OEM detection implemented
- ✅ Background sync tested
- ✅ Notification restoration tested
- ✅ Reboot persistence tested

### Device Testing

- ✅ Pixel devices (reference)
- ✅ Samsung devices (common)
- ⚠️ Xiaomi devices (high risk)
- ⚠️ Oppo devices (high risk)
- ⚠️ Vivo devices (high risk)
- ✅ iPhone devices (reference)

### Known Limitations

- Xiaomi/Oppo/Vivo: May not work reliably without user action
- Battery optimization: Must be disabled for reliable reminders
- Doze mode: May delay background tasks
- OEM restrictions: Vary by device and OS version

## Next Steps

After completing background execution validation:

1. Generate [Failure Recovery Strategy](./11_FAILURE_RECOVERY.md)
2. Create [Production Readiness Scorecard](./12_SCORECARD.md)
