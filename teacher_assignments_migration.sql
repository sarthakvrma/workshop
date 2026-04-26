-- Update users table to include department and better categorization
ALTER TABLE users ADD COLUMN IF NOT EXISTS department_id UUID REFERENCES departments(id) ON DELETE SET NULL;
ALTER TABLE users ADD COLUMN IF NOT EXISTS department_name TEXT;

-- Table to map teachers to multiple classes and subjects
CREATE TABLE IF NOT EXISTS teacher_assignments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  teacher_id UUID REFERENCES users(id) ON DELETE CASCADE,
  class TEXT NOT NULL, -- e.g. "B.Tech CSE Sem 3"
  subject_id UUID REFERENCES subjects(id) ON DELETE CASCADE,
  subject_name TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE teacher_assignments ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_all_assignments" ON teacher_assignments FOR ALL TO anon USING (true) WITH CHECK (true);
