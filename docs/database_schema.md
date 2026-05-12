# MediPulse AI - Database Schema

## Overview
This document describes the complete database schema for MediPulse AI, including Supabase PostgreSQL tables and local Hive storage structure.

## Supabase PostgreSQL Schema

### 1. Users Table
```sql
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE,
    password_hash VARCHAR(255),
    full_name VARCHAR(255) NOT NULL,
    avatar_url TEXT,
    role user_role NOT NULL DEFAULT 'patient',
    is_verified BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT true,
    language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC'
);

CREATE TYPE user_role AS ENUM (
    'patient',
    'caregiver',
    'family_member',
    'doctor',
    'nurse',
    'organization_admin'
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_phone ON users(phone);
CREATE INDEX idx_users_role ON users(role);
```

### 2. Profiles Table
```sql
CREATE TABLE profiles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    profile_type profile_type NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(20),
    blood_type VARCHAR(5),
    height DECIMAL(5,2), -- in cm
    weight DECIMAL(5,2), -- in kg
    address TEXT,
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100) DEFAULT 'India',
    pincode VARCHAR(10),
    profile_image_url TEXT,
    is_primary BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TYPE profile_type AS ENUM (
    'patient',
    'elderly',
    'child'
);

CREATE INDEX idx_profiles_user_id ON profiles(user_id);
CREATE INDEX idx_profiles_type ON profiles(profile_type);
```

### 3. Medical History Table
```sql
CREATE TABLE medical_history (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    condition_name VARCHAR(255) NOT NULL,
    condition_type VARCHAR(50), -- chronic, acute, genetic, etc.
    diagnosis_date DATE,
    doctor_name VARCHAR(255),
    hospital_name VARCHAR(255),
    notes TEXT,
    severity VARCHAR(20), -- mild, moderate, severe
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_medical_history_profile_id ON medical_history(profile_id);
CREATE INDEX idx_medical_history_active ON medical_history(is_active);
```

### 4. Allergies Table
```sql
CREATE TABLE allergies (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    allergen_name VARCHAR(255) NOT NULL,
    allergen_type VARCHAR(50), -- drug, food, environmental, other
    severity VARCHAR(20), -- mild, moderate, severe, life_threatening
    reaction_description TEXT,
    diagnosed_date DATE,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_allergies_profile_id ON allergies(profile_id);
CREATE INDEX idx_allergies_active ON allergies(is_active);
```

### 5. Emergency Contacts Table
```sql
CREATE TABLE emergency_contacts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    contact_name VARCHAR(255) NOT NULL,
    relationship VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    alternate_phone VARCHAR(20),
    email VARCHAR(255),
    address TEXT,
    is_primary BOOLEAN DEFAULT false,
    priority INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_emergency_contacts_profile_id ON emergency_contacts(profile_id);
CREATE INDEX idx_emergency_contacts_priority ON emergency_contacts(priority);
```

### 6. Medicines Table
```sql
CREATE TABLE medicines (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    medicine_name VARCHAR(255) NOT NULL,
    generic_name VARCHAR(255),
    brand_name VARCHAR(255),
    medicine_type VARCHAR(50), -- tablet, capsule, syrup, injection, inhaler, etc.
    dosage VARCHAR(100) NOT NULL,
    dosage_unit VARCHAR(20), -- mg, ml, units, etc.
    strength VARCHAR(50),
    instructions TEXT,
    prescribed_by VARCHAR(255),
    prescription_date DATE,
    start_date DATE NOT NULL,
    end_date DATE,
    total_quantity INTEGER,
    current_stock INTEGER DEFAULT 0,
    refill_threshold INTEGER DEFAULT 10,
    medicine_image_url TEXT,
    is_active BOOLEAN DEFAULT true,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    sync_status VARCHAR(20) DEFAULT 'synced'
);

CREATE INDEX idx_medicines_profile_id ON medicines(profile_id);
CREATE INDEX idx_medicines_active ON medicines(is_active);
CREATE INDEX idx_medicines_sync_status ON medicines(sync_status);
```

### 7. Medicine Timings Table
```sql
CREATE TABLE medicine_timings (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    medicine_id UUID NOT NULL REFERENCES medicines(id) ON DELETE CASCADE,
    timing_type VARCHAR(20) NOT NULL, -- specific, daily, weekly, as_needed
    days_of_week VARCHAR(50), -- comma-separated: 1,2,3,4,5,6,7 (Mon-Sun)
    time TIME NOT NULL,
    reminder_enabled BOOLEAN DEFAULT true,
    reminder_minutes_before INTEGER DEFAULT 15,
    voice_reminder_enabled BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_medicine_timings_medicine_id ON medicine_timings(medicine_id);
CREATE INDEX idx_medicine_timings_time ON medicine_timings(time);
```

### 8. Medicine Intakes Table
```sql
CREATE TABLE medicine_intakes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    medicine_id UUID NOT NULL REFERENCES medicines(id) ON DELETE CASCADE,
    timing_id UUID REFERENCES medicine_timings(id) ON DELETE SET NULL,
    scheduled_time TIMESTAMP WITH TIME ZONE NOT NULL,
    actual_time TIMESTAMP WITH TIME ZONE,
    status intake_status NOT NULL DEFAULT 'pending',
    notes TEXT,
    logged_by UUID REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    sync_status VARCHAR(20) DEFAULT 'synced'
);

CREATE TYPE intake_status AS ENUM (
    'pending',
    'taken',
    'missed',
    'delayed',
    'skipped'
);

CREATE INDEX idx_medicine_intakes_medicine_id ON medicine_intakes(medicine_id);
CREATE INDEX idx_medicine_intakes_scheduled_time ON medicine_intakes(scheduled_time);
CREATE INDEX idx_medicine_intakes_status ON medicine_intakes(status);
CREATE INDEX idx_medicine_intakes_sync_status ON medicine_intakes(sync_status);
```

### 9. Reminders Table
```sql
CREATE TABLE reminders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    medicine_id UUID REFERENCES medicines(id) ON DELETE CASCADE,
    profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    reminder_type VARCHAR(50) NOT NULL, -- medicine, appointment, refill, custom
    title VARCHAR(255) NOT NULL,
    description TEXT,
    scheduled_time TIMESTAMP WITH TIME ZONE NOT NULL,
    repeat_pattern VARCHAR(50), -- daily, weekly, monthly, custom
    escalation_level INTEGER DEFAULT 0,
    max_escalation_level INTEGER DEFAULT 4,
    is_active BOOLEAN DEFAULT true,
    acknowledged BOOLEAN DEFAULT false,
    acknowledged_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_reminders_profile_id ON reminders(profile_id);
CREATE INDEX idx_reminders_scheduled_time ON reminders(scheduled_time);
CREATE INDEX idx_reminders_active ON reminders(is_active);
```

### 10. Reminder Escalations Table
```sql
CREATE TABLE reminder_escalations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    reminder_id UUID NOT NULL REFERENCES reminders(id) ON DELETE CASCADE,
    escalation_level INTEGER NOT NULL,
    escalation_type VARCHAR(50) NOT NULL, -- notification, alarm, voice, family, caregiver
    target_user_id UUID REFERENCES users(id),
    triggered_at TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'pending', -- pending, triggered, acknowledged
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_reminder_escalations_reminder_id ON reminder_escalations(reminder_id);
CREATE INDEX idx_reminder_escalations_status ON reminder_escalations(status);
```

### 11. Caregiver Links Table
```sql
CREATE TABLE caregiver_links (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    caregiver_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    patient_profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    permission_level permission_level NOT NULL DEFAULT 'view_only',
    relationship VARCHAR(100),
    status VARCHAR(20) DEFAULT 'active', -- active, pending, revoked, expired
    linked_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    expires_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(caregiver_id, patient_profile_id)
);

CREATE TYPE permission_level AS ENUM (
    'full_access',
    'assist_access',
    'view_only'
);

CREATE INDEX idx_caregiver_links_caregiver_id ON caregiver_links(caregiver_id);
CREATE INDEX idx_caregiver_links_patient_profile_id ON caregiver_links(patient_profile_id);
CREATE INDEX idx_caregiver_links_status ON caregiver_links(status);
```

### 12. Caregiver Requests Table
```sql
CREATE TABLE caregiver_requests (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    requester_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    target_profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    permission_level permission_level NOT NULL DEFAULT 'view_only',
    message TEXT,
    status VARCHAR(20) DEFAULT 'pending', -- pending, accepted, rejected
    requested_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    responded_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_caregiver_requests_requester_id ON caregiver_requests(requester_id);
CREATE INDEX idx_caregiver_requests_target_profile_id ON caregiver_requests(target_profile_id);
CREATE INDEX idx_caregiver_requests_status ON caregiver_requests(status);
```

### 13. Organizations Table
```sql
CREATE TABLE organizations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    organization_type VARCHAR(50) NOT NULL, -- hospital, ngo, orphanage, old_age_home
    registration_number VARCHAR(100),
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100) DEFAULT 'India',
    pincode VARCHAR(10),
    logo_url TEXT,
    is_verified BOOLEAN DEFAULT false,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_organizations_type ON organizations(organization_type);
CREATE INDEX idx_organizations_active ON organizations(is_active);
```

### 14. Organization Members Table
```sql
CREATE TABLE organization_members (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role VARCHAR(50) NOT NULL, -- admin, doctor, nurse, staff
    department VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(organization_id, user_id)
);

CREATE INDEX idx_organization_members_organization_id ON organization_members(organization_id);
CREATE INDEX idx_organization_members_user_id ON organization_members(user_id);
CREATE INDEX idx_organization_members_role ON organization_members(role);
```

### 15. Organization Patient Assignments Table
```sql
CREATE TABLE organization_patient_assignments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    assigned_by UUID REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    status VARCHAR(20) DEFAULT 'active', -- active, discharged, transferred
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(organization_id, profile_id)
);

CREATE INDEX idx_org_patient_assignments_org_id ON organization_patient_assignments(organization_id);
CREATE INDEX idx_org_patient_assignments_profile_id ON organization_patient_assignments(profile_id);
CREATE INDEX idx_org_patient_assignments_status ON organization_patient_assignments(status);
```

### 16. Chat Sessions Table
```sql
CREATE TABLE chat_sessions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    profile_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
    session_type VARCHAR(20) DEFAULT 'wellness', -- wellness, medical, general
    started_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    ended_at TIMESTAMP WITH TIME ZONE,
    message_count INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_chat_sessions_user_id ON chat_sessions(user_id);
CREATE INDEX idx_chat_sessions_profile_id ON chat_sessions(profile_id);
```

### 17. Chat Messages Table
```sql
CREATE TABLE chat_messages (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    session_id UUID NOT NULL REFERENCES chat_sessions(id) ON DELETE CASCADE,
    sender VARCHAR(20) NOT NULL, -- user, bot
    message TEXT NOT NULL,
    message_type VARCHAR(20) DEFAULT 'text', -- text, image, audio
    context JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_chat_messages_session_id ON chat_messages(session_id);
CREATE INDEX idx_chat_messages_created_at ON chat_messages(created_at);
```

### 18. Exercise Plans Table
```sql
CREATE TABLE exercise_plans (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    plan_name VARCHAR(255) NOT NULL,
    description TEXT,
    difficulty_level VARCHAR(20), -- beginner, intermediate, advanced
    duration_weeks INTEGER,
    is_active BOOLEAN DEFAULT true,
    created_by UUID REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_exercise_plans_profile_id ON exercise_plans(profile_id);
CREATE INDEX idx_exercise_plans_active ON exercise_plans(is_active);
```

### 19. Exercise Recommendations Table
```sql
CREATE TABLE exercise_recommendations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    exercise_plan_id UUID REFERENCES exercise_plans(id) ON DELETE CASCADE,
    exercise_name VARCHAR(255) NOT NULL,
    exercise_type VARCHAR(50), -- cardio, strength, flexibility, balance
    duration_minutes INTEGER,
    repetitions INTEGER,
    sets INTEGER,
    instructions TEXT,
    precautions TEXT,
    video_url TEXT,
    image_url TEXT,
    day_of_week INTEGER, -- 1-7 (Mon-Sun)
    order_index INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_exercise_recommendations_plan_id ON exercise_recommendations(exercise_plan_id);
CREATE INDEX idx_exercise_recommendations_day ON exercise_recommendations(day_of_week);
```

### 20. Diet Plans Table
```sql
CREATE TABLE diet_plans (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    plan_name VARCHAR(255) NOT NULL,
    description TEXT,
    diet_type VARCHAR(50), -- vegetarian, non_vegetarian, vegan, diabetic, etc.
    calories_per_day INTEGER,
    is_active BOOLEAN DEFAULT true,
    created_by UUID REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_diet_plans_profile_id ON diet_plans(profile_id);
CREATE INDEX idx_diet_plans_active ON diet_plans(is_active);
```

### 21. Meal Plans Table
```sql
CREATE TABLE meal_plans (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    diet_plan_id UUID NOT NULL REFERENCES diet_plans(id) ON DELETE CASCADE,
    meal_type VARCHAR(20) NOT NULL, -- breakfast, lunch, dinner, snack
    day_of_week INTEGER, -- 1-7 (Mon-Sun)
    meal_name VARCHAR(255) NOT NULL,
    description TEXT,
    ingredients TEXT,
    calories INTEGER,
    preparation_time_minutes INTEGER,
    image_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_meal_plans_diet_plan_id ON meal_plans(diet_plan_id);
CREATE INDEX idx_meal_plans_day ON meal_plans(day_of_week);
```

### 22. Food Restrictions Table
```sql
CREATE TABLE food_restrictions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    restriction_type VARCHAR(50) NOT NULL, -- allergy, dietary, medical, religious
    food_item VARCHAR(255) NOT NULL,
    reason TEXT,
    severity VARCHAR(20), -- mild, moderate, severe
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_food_restrictions_profile_id ON food_restrictions(profile_id);
CREATE INDEX idx_food_restrictions_active ON food_restrictions(is_active);
```

### 23. Badges Table
```sql
CREATE TABLE badges (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    badge_name VARCHAR(255) NOT NULL,
    badge_code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    badge_type VARCHAR(50), -- streak, achievement, milestone
    icon_url TEXT,
    xp_reward INTEGER DEFAULT 0,
    criteria JSONB,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_badges_code ON badges(badge_code);
CREATE INDEX idx_badges_active ON badges(is_active);
```

### 24. User Badges Table
```sql
CREATE TABLE user_badges (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    badge_id UUID NOT NULL REFERENCES badges(id) ON DELETE CASCADE,
    earned_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, badge_id)
);

CREATE INDEX idx_user_badges_user_id ON user_badges(user_id);
CREATE INDEX idx_user_badges_badge_id ON user_badges(badge_id);
```

### 25. XP Points Table
```sql
CREATE TABLE xp_points (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    profile_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
    points INTEGER NOT NULL DEFAULT 0,
    level INTEGER DEFAULT 1,
    action_type VARCHAR(50), -- medicine_taken, streak, etc.
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_xp_points_user_id ON xp_points(user_id);
CREATE INDEX idx_xp_points_profile_id ON xp_points(profile_id);
```

### 26. Streaks Table
```sql
CREATE TABLE streaks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    profile_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
    streak_type VARCHAR(50) NOT NULL, -- medicine, exercise, login
    current_streak INTEGER DEFAULT 0,
    best_streak INTEGER DEFAULT 0,
    last_activity_date DATE,
    started_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, profile_id, streak_type)
);

CREATE INDEX idx_streaks_user_id ON streaks(user_id);
CREATE INDEX idx_streaks_profile_id ON streaks(profile_id);
```

### 27. Behavioral Personas Table
```sql
CREATE TABLE behavioral_personas (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    profile_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
    persona_type VARCHAR(50) NOT NULL, -- forgetter, delayer, ignorer
    confidence_score DECIMAL(5,2),
    detected_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, profile_id)
);

CREATE INDEX idx_behavioral_personas_user_id ON behavioral_personas(user_id);
CREATE INDEX idx_behavioral_personas_profile_id ON behavioral_personas(profile_id);
```

### 28. Emergency Alerts Table
```sql
CREATE TABLE emergency_alerts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    alert_type VARCHAR(50) NOT NULL, -- sos, overdose, missed_critical, conflict
    severity VARCHAR(20) NOT NULL, -- low, medium, high, critical
    location_lat DECIMAL(10,8),
    location_lng DECIMAL(11,8),
    location_address TEXT,
    description TEXT,
    status VARCHAR(20) DEFAULT 'active', -- active, resolved, false_alarm
    triggered_by UUID REFERENCES users(id),
    triggered_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    resolved_at TIMESTAMP WITH TIME ZONE,
    resolved_by UUID REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_emergency_alerts_profile_id ON emergency_alerts(profile_id);
CREATE INDEX idx_emergency_alerts_status ON emergency_alerts(status);
CREATE INDEX idx_emergency_alerts_triggered_at ON emergency_alerts(triggered_at);
```

### 29. Voice Logs Table
```sql
CREATE TABLE voice_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    profile_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
    command_text TEXT NOT NULL,
    intent VARCHAR(50), -- log_medicine, ask_question, etc.
    entities JSONB,
    action_taken TEXT,
    audio_url TEXT,
    language VARCHAR(10) DEFAULT 'en',
    confidence_score DECIMAL(5,2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_voice_logs_user_id ON voice_logs(user_id);
CREATE INDEX idx_voice_logs_profile_id ON voice_logs(profile_id);
CREATE INDEX idx_voice_logs_created_at ON voice_logs(created_at);
```

### 30. Prescription Scans Table
```sql
CREATE TABLE prescription_scans (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    profile_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
    image_url TEXT NOT NULL,
    ocr_text TEXT,
    extracted_data JSONB,
    status VARCHAR(20) DEFAULT 'pending', -- pending, processing, completed, failed
    confirmed BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_prescription_scans_user_id ON prescription_scans(user_id);
CREATE INDEX idx_prescription_scans_profile_id ON prescription_scans(profile_id);
CREATE INDEX idx_prescription_scans_status ON prescription_scans(status);
```

### 31. Medicine Conflicts Table
```sql
CREATE TABLE medicine_conflicts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    medicine_1_id UUID NOT NULL REFERENCES medicines(id) ON DELETE CASCADE,
    medicine_2_id UUID NOT NULL REFERENCES medicines(id) ON DELETE CASCADE,
    conflict_type VARCHAR(50), -- drug_drug, drug_food, drug_condition
    severity VARCHAR(20), -- mild, moderate, severe
    description TEXT,
    recommendation TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(medicine_1_id, medicine_2_id, conflict_type)
);

CREATE INDEX idx_medicine_conflicts_medicine_1 ON medicine_conflicts(medicine_1_id);
CREATE INDEX idx_medicine_conflicts_medicine_2 ON medicine_conflicts(medicine_2_id);
```

### 32. Adherence Records Table
```sql
CREATE TABLE adherence_records (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    profile_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
    record_date DATE NOT NULL,
    scheduled_doses INTEGER NOT NULL,
    taken_doses INTEGER DEFAULT 0,
    missed_doses INTEGER DEFAULT 0,
    delayed_doses INTEGER DEFAULT 0,
    skipped_doses INTEGER DEFAULT 0,
    adherence_percentage DECIMAL(5,2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, profile_id, record_date)
);

CREATE INDEX idx_adherence_records_user_id ON adherence_records(user_id);
CREATE INDEX idx_adherence_records_profile_id ON adherence_records(profile_id);
CREATE INDEX idx_adherence_records_date ON adherence_records(record_date);
```

## Hive Local Storage Schema

### Hive Boxes Structure

```dart
// Offline storage boxes
- 'user_cache' // Current user data
- 'profiles_cache' // Local profile copies
- 'medicines_cache' // Local medicine copies
- 'intakes_cache' // Local intake records
- 'reminders_cache' // Local reminder copies
- 'adherence_cache' // Local adherence records
- 'sync_queue' // Pending sync operations
- 'settings' // App settings
- 'offline_queue' // Offline operation queue
```

### Sync Queue Item Structure
```dart
{
  'id': String,
  'operation': String, // create, update, delete
  'table': String, // medicines, intakes, etc.
  'data': Map<String, dynamic>,
  'timestamp': DateTime,
  'retry_count': int,
  'status': String // pending, syncing, failed
}
```

## Row Level Security (RLS) Policies

### Users Table RLS
```sql
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own profile"
    ON users FOR SELECT
    USING (auth.uid() = id);

CREATE POLICY "Users can update own profile"
    ON users FOR UPDATE
    USING (auth.uid() = id);
```

### Profiles Table RLS
```sql
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own profiles"
    ON profiles FOR SELECT
    USING (
        user_id = auth.uid()
        OR id IN (
            SELECT patient_profile_id FROM caregiver_links
            WHERE caregiver_id = auth.uid() AND status = 'active'
        )
    );

CREATE POLICY "Users can create own profiles"
    ON profiles FOR INSERT
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can update own profiles"
    ON profiles FOR UPDATE
    USING (user_id = auth.uid());
```

### Medicines Table RLS
```sql
ALTER TABLE medicines ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own medicines"
    ON medicines FOR SELECT
    USING (
        profile_id IN (
            SELECT id FROM profiles WHERE user_id = auth.uid()
        )
        OR profile_id IN (
            SELECT patient_profile_id FROM caregiver_links
            WHERE caregiver_id = auth.uid() AND status = 'active'
        )
    );

CREATE POLICY "Users can manage own medicines"
    ON medicines FOR ALL
    USING (
        profile_id IN (
            SELECT id FROM profiles WHERE user_id = auth.uid()
        )
    );
```

## Database Functions

### Update Timestamp Function
```sql
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

### Trigger for Updated At
```sql
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_profiles_updated_at BEFORE UPDATE ON profiles
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Apply to all tables with updated_at column
```

## Views

### Patient Dashboard View
```sql
CREATE VIEW patient_dashboard AS
SELECT
    p.id as profile_id,
    p.first_name,
    p.last_name,
    COUNT(DISTINCT m.id) as total_medicines,
    COUNT(DISTINCT CASE WHEN m.is_active THEN m.id END) as active_medicines,
    COUNT(DISTINCT mi.id) as total_intakes,
    COUNT(DISTINCT CASE WHEN mi.status = 'taken' THEN mi.id END) as taken_intakes,
    COUNT(DISTINCT CASE WHEN mi.status = 'missed' THEN mi.id END) as missed_intakes
FROM profiles p
LEFT JOIN medicines m ON m.profile_id = p.id
LEFT JOIN medicine_intakes mi ON mi.medicine_id = m.id
GROUP BY p.id;
```

### Caregiver Dashboard View
```sql
CREATE VIEW caregiver_dashboard AS
SELECT
    cl.caregiver_id,
    cl.patient_profile_id,
    p.first_name,
    p.last_name,
    cl.permission_level,
    cl.status,
    COUNT(DISTINCT m.id) as patient_medicines,
    COUNT(DISTINCT CASE WHEN mi.status = 'missed' AND mi.scheduled_time > NOW() - INTERVAL '7 days' THEN mi.id END) as recent_missed
FROM caregiver_links cl
JOIN profiles p ON p.id = cl.patient_profile_id
LEFT JOIN medicines m ON m.profile_id = p.id AND m.is_active = true
LEFT JOIN medicine_intakes mi ON mi.medicine_id = m.id
WHERE cl.status = 'active'
GROUP BY cl.caregiver_id, cl.patient_profile_id, p.first_name, p.last_name, cl.permission_level, cl.status;
```

## Indexes Summary

All tables have appropriate indexes on:
- Primary keys (automatically indexed)
- Foreign keys
- Frequently queried columns
- Status columns
- Timestamp columns for date range queries

## Data Retention Policy

- Chat messages: Retain for 1 year
- Voice logs: Retain for 6 months
- Prescription scans: Retain for 2 years
- Emergency alerts: Retain indefinitely
- Other data: Retain indefinitely unless user deletes account
