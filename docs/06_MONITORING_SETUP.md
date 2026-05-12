# MediPulse AI - Monitoring & Observability Setup

## Overview

This document provides comprehensive monitoring and observability setup for MediPulse AI, including Firebase Crashlytics, analytics instrumentation, structured logging, error reporting, and production dashboards.

## Firebase Crashlytics Setup

### Installation

Add dependencies to `pubspec.yaml`:

```yaml
dependencies:
  firebase_crashlytics: ^3.4.0
  firebase_analytics: ^10.7.0
  firebase_core: ^2.24.0
```

### Initialization

Create `lib/core/monitoring/crashlytics_service.dart`:

```dart
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

class CrashlyticsService {
  static Future<void> initialize() async {
    await Firebase.initializeApp();
    
    FlutterError.onError = (errorDetails) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    };
    
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }
  
  static void recordError(dynamic error, StackTrace? stack, {bool isFatal = false}) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: isFatal);
  }
  
  static void log(String message) {
    FirebaseCrashlytics.instance.log(message);
  }
  
  static void setUserId(String userId) {
    FirebaseCrashlytics.instance.setUserId(userId);
  }
  
  static void setCustomKey(String key, dynamic value) {
    FirebaseCrashlytics.instance.setCustomKey(key, value);
  }
}
```

### Usage in main.dart

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await CrashlyticsService.initialize();
  
  runApp(MyApp());
}
```

## Analytics Instrumentation

### Firebase Analytics Setup

Create `lib/core/monitoring/analytics_service.dart`:

```dart
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';

class AnalyticsService {
  static final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;
  
  static FirebaseAnalyticsObserver getAnalyticsObserver() {
    return FirebaseAnalyticsObserver(analytics: _analytics);
  }
  
  static Future<void> logEvent(String name, {Map<String, dynamic>? parameters}) async {
    await _analytics.logEvent(
      name: name,
      parameters: parameters,
    );
  }
  
  static Future<void> logScreenView(String screenName) async {
    await _analytics.logScreenView(screenName: screenName);
  }
  
  static Future<void> logSignUp(String method) async {
    await _analytics.logSignUp(signUpMethod: method);
  }
  
  static Future<void> logLogin(String method) async {
    await _analytics.logLogin(loginMethod: method);
  }
  
  static Future<void> setUserId(String userId) async {
    await _analytics.setUserId(id: userId);
  }
  
  static Future<void> setUserProperty(String name, String? value) async {
    await _analytics.setUserProperty(name: name, value: value);
  }
}
```

### Event Tracking

Track critical user actions:

```dart
// Medicine added
await AnalyticsService.logEvent('medicine_added', {
  'method': 'manual',
  'has_reminder': true,
});

// Reminder scheduled
await AnalyticsService.logEvent('reminder_scheduled', {
  'medicine_count': 1,
  'time': '08:00',
});

// Medicine taken
await AnalyticsService.logEvent('medicine_taken', {
  'on_time': true,
  'method': 'manual',
});

// Sync completed
await AnalyticsService.logEvent('sync_completed', {
  'items_synced': 5,
  'duration_seconds': 3,
});

// Emergency triggered
await AnalyticsService.logEvent('emergency_triggered', {
  'type': 'sos',
  'location_shared': true,
});
```

## Structured Logging

### Logger Setup

Create `lib/core/monitoring/logger.dart`:

```dart
import 'package:logger/logger.dart';

class AppLogger {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
  );
  
  static void debug(String message, {dynamic error, StackTrace? stackTrace}) {
    _logger.d(message, error: error, stackTrace: stackTrace);
  }
  
  static void info(String message, {dynamic error, StackTrace? stackTrace}) {
    _logger.i(message, error: error, stackTrace: stackTrace);
  }
  
  static void warning(String message, {dynamic error, StackTrace? stackTrace}) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }
  
  static void error(String message, {dynamic error, StackTrace? stackTrace}) {
    _logger.e(message, error: error, stackTrace: stackTrace);
    CrashlyticsService.recordError(error, stackTrace);
  }
  
  static void fatal(String message, {dynamic error, StackTrace? stackTrace}) {
    _logger.f(message, error: error, stackTrace: stackTrace);
    CrashlyticsService.recordError(error, stackTrace, isFatal: true);
  }
}
```

### Logging Strategy

#### Severity Levels

| Level | Usage | Examples |
|-------|-------|----------|
| Debug | Development debugging | Variable states, flow tracing |
| Info | Normal operation | User actions, sync completion |
| Warning | Potential issues | Network retries, cache misses |
| Error | Failures requiring attention | Sync failures, API errors |
| Fatal | Critical failures | App crashes, data corruption |

#### Log Categories

```dart
// Authentication
AppLogger.info('User logged in', error: userId);
AppLogger.error('Login failed', error: exception);

// Sync
AppLogger.debug('Sync queue size: ${queue.length}');
AppLogger.info('Sync completed', error: {'items': count, 'duration': duration});
AppLogger.warning('Sync retry attempt ${retryCount}', error: error);

// Reminders
AppLogger.info('Reminder scheduled', error: {'medicine': name, 'time': time});
AppLogger.error('Reminder failed to fire', error: error);

// Emergency
AppLogger.fatal('Emergency SOS triggered', error: {'location': location});
```

## Error Reporting

### Error Categories

#### Network Errors
```dart
try {
  await apiClient.get('/medicines');
} catch (error, stack) {
  AppLogger.error('API request failed', error: error, stackTrace: stack);
  CrashlyticsService.setCustomKey('endpoint', '/medicines');
  CrashlyticsService.setCustomKey('status_code', statusCode);
}
```

#### Sync Errors
```dart
try {
  await syncRepository.syncAll();
} catch (error, stack) {
  AppLogger.error('Sync failed', error: error, stackTrace: stack);
  CrashlyticsService.setCustomKey('queue_size', queue.length);
  CrashlyticsService.setCustomKey('failed_items', failedItems);
}
```

#### Reminder Errors
```dart
try {
  await reminderRepository.scheduleReminder(medicineId, time);
} catch (error, stack) {
  AppLogger.error('Reminder scheduling failed', error: error, stackTrace: stack);
  CrashlyticsService.setCustomKey('medicine_id', medicineId);
  CrashlyticsService.setCustomKey('scheduled_time', time);
}
```

## Health Metrics

### Key Performance Indicators (KPIs)

#### App Performance
- App startup time
- Screen load time
- Sync duration
- API response time
- Memory usage
- Battery usage

#### User Engagement
- Daily active users (DAU)
- Session duration
- Medicine adherence rate
- Reminder compliance
- Feature usage

#### System Health
- Sync success rate
- Reminder delivery rate
- API error rate
- Crash-free users
- Offline mode usage

### Metric Collection

Create `lib/core/monitoring/metrics_service.dart`:

```dart
class MetricsService {
  static void trackAppStartup(Duration duration) {
    AnalyticsService.logEvent('app_startup', {
      'duration_ms': duration.inMilliseconds,
    });
  }
  
  static void trackScreenLoad(String screen, Duration duration) {
    AnalyticsService.logEvent('screen_load', {
      'screen': screen,
      'duration_ms': duration.inMilliseconds,
    });
  }
  
  static void trackSync(Duration duration, int itemCount) {
    AnalyticsService.logEvent('sync_completed', {
      'duration_ms': duration.inMilliseconds,
      'item_count': itemCount,
    });
  }
  
  static void trackApiCall(String endpoint, Duration duration, int statusCode) {
    AnalyticsService.logEvent('api_call', {
      'endpoint': endpoint,
      'duration_ms': duration.inMilliseconds,
      'status_code': statusCode,
    });
  }
}
```

## Production Dashboards

### Firebase Console Dashboard

#### Setup
1. Go to Firebase Console
2. Select project
3. Navigate to Analytics
4. Create custom dashboard

#### Dashboard Widgets

**User Engagement**
- Active users (last 30 days)
- Session duration
- Retention rate
- Top screens

**Feature Usage**
- Medicine additions
- Reminder completions
- Sync operations
- AI interactions
- Emergency triggers

**Performance**
- App startup time
- Screen load time
- API response time
- Sync duration

**Errors**
- Crash-free users
- Non-fatal errors
- ANR rate (Android)
- Crash rate by version

### Custom Dashboard (Grafana)

#### Data Sources
- Firebase Analytics export
- Supabase logs
- Custom metrics API

#### Dashboard Panels

**Sync Health**
- Sync success rate (last 24h)
- Average sync duration
- Queue size over time
- Failed syncs by type

**Reminder Health**
- Reminders scheduled (last 24h)
- Reminders delivered
- Missed reminders
- Delivery success rate

**Emergency System**
- Emergency triggers (last 24h)
- Average response time
- Location share success rate
- Contact notification rate

## Alerting Strategy

### Alert Levels

| Level | Response Time | Notification Channels |
|-------|---------------|---------------------|
| Critical | < 5 min | PagerDuty, SMS, Email |
| High | < 30 min | Slack, Email |
| Medium | < 2 hours | Slack |
| Low | < 24 hours | Email |

### Alert Rules

#### Critical Alerts
- Crash rate > 1%
- Sync failure rate > 10%
- Emergency system failure
- Data corruption detected

#### High Alerts
- API error rate > 5%
- Reminder delivery rate < 90%
- Sync duration > 30s
- Memory usage > 80%

#### Medium Alerts
- App startup time > 5s
- Screen load time > 2s
- Battery usage > 10%/hour
- Offline mode usage > 50%

#### Low Alerts
- Feature usage drop > 20%
- User retention drop > 5%
- New error patterns

### Alert Configuration

Create `lib/core/monitoring/alert_service.dart`:

```dart
class AlertService {
  static void sendCriticalAlert(String title, String message) {
    // Send to PagerDuty, SMS, Email
    _sendAlert(title, message, AlertLevel.critical);
  }
  
  static void sendHighAlert(String title, String message) {
    // Send to Slack, Email
    _sendAlert(title, message, AlertLevel.high);
  }
  
  static void sendMediumAlert(String title, String message) {
    // Send to Slack
    _sendAlert(title, message, AlertLevel.medium);
  }
  
  static void sendLowAlert(String title, String message) {
    // Send to Email
    _sendAlert(title, message, AlertLevel.low);
  }
  
  static void _sendAlert(String title, String message, AlertLevel level) {
    // Implement alert sending logic
    // Use webhook, API, or email service
  }
}

enum AlertLevel { critical, high, medium, low }
```

## Sync Failure Monitoring

### Monitoring Points

#### Sync Queue Health
```dart
// Monitor queue size
final queueSize = await Hive.box('sync_queue').get('items')?.length ?? 0;
if (queueSize > 100) {
  AlertService.sendHighAlert(
    'Sync queue large',
    'Queue size: $queueSize',
  );
}
```

#### Sync Success Rate
```dart
// Calculate success rate
final totalSyncs = metrics.totalSyncs;
final failedSyncs = metrics.failedSyncs;
final successRate = (totalSyncs - failedSyncs) / totalSyncs;

if (successRate < 0.9) {
  AlertService.sendHighAlert(
    'Sync success rate low',
    'Success rate: ${(successRate * 100).toStringAsFixed(1)}%',
  );
}
```

#### Sync Duration
```dart
// Monitor sync duration
if (syncDuration > Duration(seconds: 30)) {
  AlertService.sendMediumAlert(
    'Sync slow',
    'Duration: ${syncDuration.inSeconds}s',
  );
}
```

## Reminder Failure Monitoring

### Monitoring Points

#### Reminder Delivery Rate
```dart
// Calculate delivery rate
final scheduled = metrics.remindersScheduled;
final delivered = metrics.remindersDelivered;
final deliveryRate = delivered / scheduled;

if (deliveryRate < 0.9) {
  AlertService.sendHighAlert(
    'Reminder delivery rate low',
    'Delivery rate: ${(deliveryRate * 100).toStringAsFixed(1)}%',
  );
}
```

#### Missed Reminders
```dart
// Track missed reminders
final missed = metrics.remindersMissed;
if (missed > 10) {
  AlertService.sendMediumAlert(
    'High missed reminder count',
    'Missed: $missed',
  );
}
```

## Escalation Monitoring

### Monitoring Points

#### Escalation Trigger Rate
```dart
// Monitor escalation triggers
final escalations = metrics.escalationsTriggered;
if (escalations > 5) {
  AlertService.sendHighAlert(
    'High escalation rate',
    'Escalations: $escalations',
  );
}
```

#### Escalation Response Time
```dart
// Monitor response time
final responseTime = metrics.averageEscalationResponseTime;
if (responseTime > Duration(minutes: 10)) {
  AlertService.sendMediumAlert(
    'Slow escalation response',
    'Response time: ${responseTime.inMinutes}m',
  );
}
```

## Backend Observability

### Supabase Monitoring

#### Query Performance
```dart
// Monitor slow queries
if (queryDuration > Duration(seconds: 5)) {
  AppLogger.warning('Slow query detected', error: {
    'query': query,
    'duration': queryDuration.inSeconds,
  });
}
```

#### RLS Policy Violations
```dart
// Log RLS violations
if (accessDenied) {
  AppLogger.error('RLS policy violation', error: {
    'user_id': userId,
    'table': table,
    'operation': operation,
  });
  AlertService.sendHighAlert(
    'RLS policy violation',
    'User: $userId attempted $operation on $table',
  );
}
```

## Production Deployment Checklist

### Pre-Deployment
- ✅ Crashlytics enabled
- ✅ Analytics enabled
- ✅ Logging configured
- ✅ Error reporting configured
- ✅ Custom keys set
- ✅ User ID tracking enabled
- ✅ Dashboards created
- ✅ Alert rules configured

### Post-Deployment
- ✅ Verify crash reporting
- ✅ Verify analytics events
- ✅ Verify logging
- ✅ Check dashboard data
- ✅ Test alert notifications
- ✅ Monitor error rates
- ✅ Monitor performance metrics

## Next Steps

After completing monitoring setup:

1. Perform [Security Validation](./08_SECURITY_VALIDATION.md)
2. Review [Store Deployment](./09_STORE_DEPLOYMENT.md)
3. Validate [Background Execution](./10_BACKGROUND_EXECUTION.md)
4. Generate [Failure Recovery Strategy](./11_FAILURE_RECOVERY.md)
