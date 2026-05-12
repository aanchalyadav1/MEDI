class AppConstants {
  // App Info
  static const String appName = 'MediPulse AI';
  static const String appVersion = '1.0.0';
  
  // Timeouts
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  static const int sendTimeout = 30000; // 30 seconds
  
  // Pagination
  static const int defaultPageSize = 20;
  
  // Cache
  static const int cacheMaxAge = 3600; // 1 hour in seconds
  
  // Reminder Settings
  static const int defaultReminderMinutesBefore = 15;
  static const int maxEscalationLevel = 4;
  static const int snoozeDurationMinutes = 10;
  
  // Adherence
  static const int streakResetDays = 2; // Reset streak after 2 days of inactivity
  static const double goodAdherenceThreshold = 0.8; // 80%
  
  // Gamification
  static const int xpPerMedicineTaken = 10;
  static const int xpPerStreakDay = 5;
  static const int xpPerBadge = 100;
  
  // Emergency
  static const int emergencyContactCallDelay = 5; // seconds
  static const int sosLocationUpdateInterval = 60; // seconds
  
  // Voice
  static const int voiceCommandTimeout = 10; // seconds
  static const List<String> supportedLanguages = ['en', 'hi'];
  
  // Storage
  static const int maxFileSize = 10 * 1024 * 1024; // 10MB
  static const List<String> allowedImageFormats = ['jpg', 'jpeg', 'png'];
  
  // Sync
  static const int syncRetryInterval = 5; // minutes
  static const int maxSyncRetries = 3;
}

class UserRole {
  static const String patient = 'patient';
  static const String caregiver = 'caregiver';
  static const String familyMember = 'family_member';
  static const String doctor = 'doctor';
  static const String nurse = 'nurse';
  static const String organizationAdmin = 'organization_admin';
}

class ProfileType {
  static const String patient = 'patient';
  static const String elderly = 'elderly';
  static const String child = 'child';
}

class PermissionLevel {
  static const String fullAccess = 'full_access';
  static const String assistAccess = 'assist_access';
  static const String viewOnly = 'view_only';
}

class IntakeStatus {
  static const String pending = 'pending';
  static const String taken = 'taken';
  static const String missed = 'missed';
  static const String delayed = 'delayed';
  static const String skipped = 'skipped';
}

class ReminderType {
  static const String medicine = 'medicine';
  static const String appointment = 'appointment';
  static const String refill = 'refill';
  static const String custom = 'custom';
}

class EscalationType {
  static const String notification = 'notification';
  static const String alarm = 'alarm';
  static const String voice = 'voice';
  static const String family = 'family';
  static const String caregiver = 'caregiver';
}

class OrganizationType {
  static const String hospital = 'hospital';
  static const String ngo = 'ngo';
  static const String orphanage = 'orphanage';
  static const String oldAgeHome = 'old_age_home';
}

class EmergencyType {
  static const String sos = 'sos';
  static const String overdose = 'overdose';
  static const String missedCritical = 'missed_critical';
  static const String conflict = 'conflict';
}

class SyncStatus {
  static const String synced = 'synced';
  static const String pending = 'pending';
  static const String syncing = 'syncing';
  static const String failed = 'failed';
}
