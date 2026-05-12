class ApiConstants {
  // Supabase Configuration
  // Replace these with your actual Supabase credentials
  static const String supabaseUrl = 'https://YOUR_PROJECT_REF.supabase.co';
  static const String supabaseAnonKey = 'YOUR_ANON_KEY';
  static const String supabaseServiceKey = 'YOUR_SERVICE_ROLE_KEY'; // Only for backend
  
  // Firebase Configuration
  static const String firebaseServerKey = 'YOUR_FIREBASE_SERVER_KEY';
  static const String firebaseSenderId = 'YOUR_FIREBASE_SENDER_ID';
  
  // API Endpoints
  static const String apiVersion = '/api/v1';
  
  // Table Names
  static const String usersTable = 'users';
  static const String profilesTable = 'profiles';
  static const String medicalHistoryTable = 'medical_history';
  static const String allergiesTable = 'allergies';
  static const String emergencyContactsTable = 'emergency_contacts';
  static const String medicinesTable = 'medicines';
  static const String medicineTimingsTable = 'medicine_timings';
  static const String medicineIntakesTable = 'medicine_intakes';
  static const String remindersTable = 'reminders';
  static const String reminderEscalationsTable = 'reminder_escalations';
  static const String caregiverLinksTable = 'caregiver_links';
  static const String caregiverRequestsTable = 'caregiver_requests';
  static const String organizationsTable = 'organizations';
  static const String organizationMembersTable = 'organization_members';
  static const String organizationPatientAssignmentsTable = 'organization_patient_assignments';
  static const String chatSessionsTable = 'chat_sessions';
  static const String chatMessagesTable = 'chat_messages';
  static const String exercisePlansTable = 'exercise_plans';
  static const String exerciseRecommendationsTable = 'exercise_recommendations';
  static const String dietPlansTable = 'diet_plans';
  static const String mealPlansTable = 'meal_plans';
  static const String foodRestrictionsTable = 'food_restrictions';
  static const String badgesTable = 'badges';
  static const String userBadgesTable = 'user_badges';
  static const String xpPointsTable = 'xp_points';
  static const String streaksTable = 'streaks';
  static const String behavioralPersonasTable = 'behavioral_personas';
  static const String emergencyAlertsTable = 'emergency_alerts';
  static const String voiceLogsTable = 'voice_logs';
  static const String prescriptionScansTable = 'prescription_scans';
  static const String medicineConflictsTable = 'medicine_conflicts';
  static const String adherenceRecordsTable = 'adherence_records';
  
  // Storage Buckets
  static const String avatarsBucket = 'avatars';
  static const String medicineImagesBucket = 'medicine-images';
  static const String prescriptionsBucket = 'prescriptions';
  static const String voiceRecordingsBucket = 'voice-recordings';
  
  // Realtime Channels
  static const String medicinesChannel = 'medicines';
  static const String intakesChannel = 'intakes';
  static const String remindersChannel = 'reminders';
  static const String emergenciesChannel = 'emergencies';
  static const String chatChannel = 'chat';
  
  // Notification Channels
  static const String medicineReminderChannel = 'medicine_reminder';
  static const String escalationChannel = 'escalation';
  static const String emergencyChannel = 'emergency';
  static const String caregiverAlertChannel = 'caregiver_alert';
}
