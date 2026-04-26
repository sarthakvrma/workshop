-- Run this in Supabase SQL Editor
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

ALTER TABLE remarks ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_all_remarks" ON remarks FOR ALL TO anon USING (true) WITH CHECK (true);
