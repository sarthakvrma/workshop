-- Add section column to teacher_assignments
ALTER TABLE teacher_assignments ADD COLUMN IF NOT EXISTS section TEXT;
