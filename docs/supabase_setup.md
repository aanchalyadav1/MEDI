# MediPulse AI - Supabase Setup Guide

## Prerequisites
- Supabase account (https://supabase.com)
- Node.js installed (for Supabase CLI)
- Flutter SDK installed

## Step 1: Create Supabase Project

1. Go to https://supabase.com
2. Sign up or log in
3. Click "New Project"
4. Configure:
   - Name: `medipulse-ai`
   - Database Password: [Generate strong password]
   - Region: Choose nearest region (e.g., South East Asia for India)
   - Pricing Plan: Free tier (upgrade as needed)

## Step 2: Install Supabase CLI

```bash
npm install -g supabase
```

## Step 3: Initialize Local Supabase

```bash
cd medipulse_ai
supabase init
```

## Step 4: Link to Remote Project

```bash
supabase link --project-ref YOUR_PROJECT_REF
```

Get your project ref from Supabase dashboard URL: `https://supabase.com/dashboard/project/YOUR_PROJECT_REF`

## Step 5: Execute Database Schema

Create a file `supabase/migrations/001_initial_schema.sql` with the complete schema from `database_schema.md`.

Then run:

```bash
supabase db push
```

## Step 6: Configure Authentication

### Enable Auth Providers

In Supabase Dashboard:
1. Go to Authentication > Providers
2. Enable Email provider
3. Enable Phone provider (for SMS)
4. Configure SMTP settings for email verification

### Configure JWT Settings

1. Go to Authentication > URL Configuration
2. Set Site URL: `https://yourapp.com` (or `medipulse://` for mobile)
3. Set Redirect URLs: Add your app's deep links

## Step 7: Set Up Storage

### Create Storage Buckets

1. Go to Storage
2. Create buckets:
   - `avatars` (public)
   - `medicine-images` (public)
   - `prescriptions` (private)
   - `voice-recordings` (private)

3. Configure bucket policies (RLS):

```sql
-- Avatars bucket policy
CREATE POLICY "Users can upload own avatar"
    ON storage.objects FOR INSERT
    WITH CHECK (
        bucket_id = 'avatars'
        AND auth.uid()::text = (storage.foldername(name))[1]
    );

CREATE POLICY "Anyone can view avatars"
    ON storage.objects FOR SELECT
    USING (bucket_id = 'avatars');

-- Medicine images policy
CREATE POLICY "Users can upload medicine images"
    ON storage.objects FOR INSERT
    WITH CHECK (
        bucket_id = 'medicine-images'
        AND auth.uid()::text = (storage.foldername(name))[1]
    );

CREATE POLICY "Anyone can view medicine images"
    ON storage.objects FOR SELECT
    USING (bucket_id = 'medicine-images');
```

## Step 8: Configure Realtime

Enable Realtime for tables that need live updates:

1. Go to Database > Replication
2. Enable Realtime for:
   - `medicines`
   - `medicine_intakes`
   - `reminders`
   - `emergency_alerts`
   - `chat_messages`

## Step 9: Set Up Edge Functions (Optional)

For advanced features like AI chatbot, you can deploy Edge Functions:

```bash
supabase functions deploy chatbot
supabase functions deploy ocr-processor
```

## Step 10: Get API Keys

1. Go to Project Settings > API
2. Copy:
   - `anon/public` key (for client-side)
   - `service_role` key (for server-side, keep secret!)

## Step 11: Configure Flutter Environment

Create `lib/core/constants/api_constants.dart`:

```dart
class ApiConstants {
  static const String supabaseUrl = 'https://YOUR_PROJECT_REF.supabase.co';
  static const String supabaseAnonKey = 'YOUR_ANON_KEY';
  static const String supabaseServiceKey = 'YOUR_SERVICE_ROLE_KEY'; // Only for backend
}
```

## Step 12: Test Connection

Create a test script to verify connection:

```dart
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: ApiConstants.supabaseUrl,
    anonKey: ApiConstants.supabaseAnonKey,
  );

  final response = await Supabase.instance.client.from('users').select();
  print('Connection successful: $response');
}
```

## Step 13: Configure Firebase (for Notifications)

### Firebase Setup

1. Go to Firebase Console (https://console.firebase.google.com)
2. Create new project: `medipulse-ai`
3. Add Android app:
   - Package name: `com.medipulse.ai`
   - Download `google-services.json`
   - Place in `android/app/`

4. Add iOS app:
   - Bundle ID: `com.medipulse.ai`
   - Download `GoogleService-Info.plist`
   - Place in `ios/Runner/`

5. Enable Cloud Messaging:
   - Go to Project Settings > Cloud Messaging
   - Get Server Key and Sender ID

### Configure Supabase for FCM

In Supabase Dashboard:
1. Go to Project Settings > Push Notifications
2. Add Firebase Server Key
3. Configure FCM settings

## Step 14: Environment Variables

Create `.env` file (add to `.gitignore`):

```env
SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co
SUPABASE_ANON_KEY=YOUR_ANON_KEY
SUPABASE_SERVICE_KEY=YOUR_SERVICE_KEY
FIREBASE_SERVER_KEY=YOUR_FIREBASE_SERVER_KEY
FIREBASE_SENDER_ID=YOUR_FIREBASE_SENDER_ID
```

## Step 15: Row Level Security (RLS)

The schema includes RLS policies. Verify they're applied:

```sql
-- Check RLS is enabled
SELECT tablename, rowsecurity 
FROM pg_tables 
WHERE schemaname = 'public';

-- View policies
SELECT * FROM pg_policies 
WHERE schemaname = 'public';
```

## Step 16: Seed Data (Optional)

Create initial data for testing:

```sql
-- Insert test badges
INSERT INTO badges (badge_name, badge_code, description, badge_type, xp_reward, criteria) VALUES
('30 Day Streak', 'streak_30', 'Take medicines for 30 consecutive days', 'streak', 500, '{"days": 30}'),
('Wellness Champion', 'wellness_champ', 'Achieve 90% adherence for a month', 'achievement', 300, '{"adherence": 90, "days": 30}'),
('Medication Warrior', 'med_warrior', 'Never miss a dose for 7 days', 'achievement', 200, '{"days": 7, "missed": 0}');

-- Insert exercise recommendations
INSERT INTO exercise_recommendations (exercise_name, exercise_type, duration_minutes, instructions, precautions) VALUES
('Morning Walk', 'cardio', 30, 'Walk at a comfortable pace', 'Avoid if experiencing chest pain'),
('Deep Breathing', 'flexibility', 10, 'Inhale deeply, hold, exhale slowly', 'Stop if feeling dizzy'),
('Chair Yoga', 'flexibility', 20, 'Gentle stretches while seated', 'Move slowly, don''t force stretches');
```

## Step 17: Backup Strategy

Set up automated backups in Supabase:
1. Go to Database > Backups
2. Enable daily backups
3. Configure retention period (7 days free tier)

## Step 18: Monitoring

Enable Supabase monitoring:
1. Go to Database > Logs
2. Set up log retention
3. Configure alerts for errors

## Step 19: Security Checklist

- [ ] RLS enabled on all tables
- [ ] API keys secured (never commit to git)
- [ ] Service role key only used server-side
- [ ] Storage buckets properly configured
- [ ] Strong database password
- [ ] 2FA enabled on Supabase account
- [ ] Regular backups configured
- [ ] Log monitoring enabled

## Step 20: Production Deployment

Before going to production:
1. Upgrade Supabase plan if needed
2. Configure custom domain
3. Set up CDN for storage
4. Configure rate limiting
5. Set up monitoring alerts
6. Test all RLS policies
7. Load test the database
8. Configure read replicas if needed

## Troubleshooting

### Connection Issues
- Verify API keys are correct
- Check network connectivity
- Ensure Supabase project is not paused

### RLS Issues
- Check policies are correctly defined
- Verify user authentication
- Test with service role key to bypass RLS for debugging

### Storage Issues
- Verify bucket policies
- Check file size limits
- Ensure proper MIME types

### Realtime Issues
- Verify Realtime is enabled for tables
- Check subscription logic
- Ensure proper channel names

## Next Steps

After Supabase setup:
1. Implement Flutter authentication
2. Set up offline sync
3. Configure push notifications
4. Test all database operations
5. Implement RLS testing
