-- ==========================================
-- GBU CATEGORIZATION - FULL ERROR-PROOF SCHEMA
-- ==========================================

-- 0. Enable UUID Extension (Fixes "function uuid_generate_v4() does not exist")
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 1. Ensure core tables exist (if not already created by user)
CREATE TABLE IF NOT EXISTS departments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT UNIQUE NOT NULL,
  code TEXT
);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS code TEXT;


CREATE TABLE IF NOT EXISTS subjects (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  class TEXT NOT NULL
);

-- 2. Update USERS table
ALTER TABLE users ADD COLUMN IF NOT EXISTS department_id UUID REFERENCES departments(id) ON DELETE SET NULL;
ALTER TABLE users ADD COLUMN IF NOT EXISTS department_name TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS section TEXT;

-- 3. Create TEACHER_ASSIGNMENTS table
CREATE TABLE IF NOT EXISTS teacher_assignments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  teacher_id UUID REFERENCES users(id) ON DELETE CASCADE,
  class TEXT NOT NULL, 
  section TEXT NOT NULL,
  subject_id UUID REFERENCES subjects(id) ON DELETE CASCADE,
  subject_name TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. Create REMARKS table
CREATE TABLE IF NOT EXISTS remarks (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  teacher_id UUID REFERENCES users(id) ON DELETE SET NULL,
  teacher_name TEXT,
  student_id UUID REFERENCES users(id) ON DELETE CASCADE,
  student_name TEXT,
  class TEXT,
  type TEXT DEFAULT 'neutral' CHECK (type IN ('positive', 'neutral', 'negative')),
  subject TEXT NOT NULL,
  remark TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 5. Create COMPLAINTS table
CREATE TABLE IF NOT EXISTS complaints (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  student_id UUID REFERENCES users(id) ON DELETE CASCADE,
  student_name TEXT,
  class TEXT,
  category TEXT,
  subject TEXT,
  description TEXT,
  status TEXT DEFAULT 'pending',
  admin_response TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 6. Create HOLIDAYS & EVENTS if missing
CREATE TABLE IF NOT EXISTS holidays (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title TEXT NOT NULL,
  date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS events (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title TEXT NOT NULL,
  date DATE NOT NULL,
  description TEXT
);

CREATE TABLE IF NOT EXISTS announcements (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  date DATE DEFAULT CURRENT_DATE
);

-- 7. Security Policies
ALTER TABLE teacher_assignments ENABLE ROW LEVEL SECURITY;
ALTER TABLE remarks ENABLE ROW LEVEL SECURITY;
ALTER TABLE complaints ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "allow_all_assignments" ON teacher_assignments;
CREATE POLICY "allow_all_assignments" ON teacher_assignments FOR ALL TO anon USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "allow_all_remarks" ON remarks;
CREATE POLICY "allow_all_remarks" ON remarks FOR ALL TO anon USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "allow_all_complaints" ON complaints;
CREATE POLICY "allow_all_complaints" ON complaints FOR ALL TO anon USING (true) WITH CHECK (true);
