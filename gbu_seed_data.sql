-- ============================================================
-- GBU STUDENT PORTAL - Full Seed Data
-- Gautam Buddha University, Greater Noida
-- Run this in: Supabase Dashboard → SQL Editor
-- ============================================================

-- Clear existing data (keep users table for accounts)
DELETE FROM announcements;
DELETE FROM events;
DELETE FROM holidays;
DELETE FROM subjects;
DELETE FROM departments;

-- ============================================================
-- DEPARTMENTS (GBU Schools)
-- ============================================================
INSERT INTO departments (name, hod, students) VALUES
  ('University School of Engineering (USE)', 'Prof. R.K. Sharma', 620),
  ('University School of ICT (USICT)', 'Prof. Anil Kumar', 480),
  ('University School of Biotechnology (USBT)', 'Prof. Meena Gupta', 210),
  ('University School of Management (USM)', 'Prof. S.P. Singh', 340),
  ('University School of Law, Justice & Governance (USLJG)', 'Prof. Ravi Prakash', 175),
  ('University School of Humanities & Social Sciences (USHSS)', 'Prof. Sunita Yadav', 265),
  ('University School of Buddhist Studies & Civilization (USBSC)', 'Prof. Dharma Ratna', 110),
  ('University School of Vocational Studies & Applied Sciences (USVSAS)', 'Prof. Kavita Joshi', 145);

-- ============================================================
-- SUBJECTS (GBU programs — B.Tech, MBA, LLB, B.Sc, BA)
-- ============================================================
INSERT INTO subjects (name, class) VALUES
  -- B.Tech CSE
  ('Engineering Mathematics', 'B.Tech CSE Sem 1'),
  ('Programming in C', 'B.Tech CSE Sem 1'),
  ('Physics', 'B.Tech CSE Sem 1'),
  ('Data Structures & Algorithms', 'B.Tech CSE Sem 3'),
  ('Object Oriented Programming (Java)', 'B.Tech CSE Sem 3'),
  ('Computer Organisation & Architecture', 'B.Tech CSE Sem 3'),
  ('Operating Systems', 'B.Tech CSE Sem 4'),
  ('Database Management Systems', 'B.Tech CSE Sem 4'),
  ('Computer Networks', 'B.Tech CSE Sem 5'),
  ('Software Engineering', 'B.Tech CSE Sem 5'),
  ('Artificial Intelligence', 'B.Tech CSE Sem 6'),
  ('Machine Learning', 'B.Tech CSE Sem 6'),
  ('Cloud Computing', 'B.Tech CSE Sem 7'),
  ('Information Security', 'B.Tech CSE Sem 7'),
  -- MBA
  ('Principles of Management', 'MBA Sem 1'),
  ('Managerial Economics', 'MBA Sem 1'),
  ('Financial Accounting', 'MBA Sem 2'),
  ('Marketing Management', 'MBA Sem 2'),
  ('Human Resource Management', 'MBA Sem 3'),
  ('Business Analytics', 'MBA Sem 3'),
  -- LLB
  ('Constitutional Law', 'LLB Sem 1'),
  ('Law of Contracts', 'LLB Sem 1'),
  ('Criminal Law', 'LLB Sem 2'),
  ('Family Law', 'LLB Sem 2'),
  ('Administrative Law', 'LLB Sem 3'),
  -- B.Sc Biotech
  ('Cell Biology', 'B.Sc Biotech Sem 1'),
  ('Biochemistry', 'B.Sc Biotech Sem 1'),
  ('Genetics', 'B.Sc Biotech Sem 3'),
  ('Microbiology', 'B.Sc Biotech Sem 3'),
  -- BA Humanities
  ('Political Science', 'BA Sem 1'),
  ('Sociology', 'BA Sem 1'),
  ('Mass Communication', 'BA Sem 3'),
  ('Psychology', 'BA Sem 3');

-- ============================================================
-- HOLIDAYS (GBU Academic Calendar 2025-26)
-- ============================================================
INSERT INTO holidays (date, name) VALUES
  ('01 Jan 2026', 'New Year''s Day'),
  ('26 Jan 2026', 'Republic Day'),
  ('19 Feb 2026', 'Chhatrapati Shivaji Maharaj Jayanti'),
  ('08 Mar 2026', 'Holi'),
  ('30 Mar 2026', 'Id-ul-Fitr (Eid)'),
  ('06 Apr 2026', 'Ram Navami'),
  ('14 Apr 2026', 'Dr. B.R. Ambedkar Jayanti'),
  ('14 Apr 2026', 'Mahavir Jayanti'),
  ('01 May 2026', 'Labour Day / Maharashtra Day'),
  ('23 May 2026', 'Buddha Purnima'),
  ('15 Aug 2026', 'Independence Day'),
  ('15 Aug 2026', 'Janmashtami'),
  ('02 Oct 2026', 'Gandhi Jayanti / Dussehra'),
  ('20 Oct 2026', 'Id-ul-Zuha (Bakrid)'),
  ('02 Nov 2026', 'Naraka Chaturdashi'),
  ('04 Nov 2026', 'Diwali'),
  ('05 Nov 2026', 'Govardhan Puja'),
  ('15 Nov 2026', 'Guru Nanak Jayanti'),
  ('25 Dec 2026', 'Christmas Day');

-- ============================================================
-- EVENTS (GBU Annual Events)
-- ============================================================
INSERT INTO events (date, name) VALUES
  ('10 Jan 2026', 'Odd Semester Result Declaration'),
  ('15 Jan 2026', 'Even Semester Registration Opens'),
  ('20 Jan 2026', 'National Voters Day Seminar'),
  ('01 Feb 2026', 'Even Semester Classes Begin'),
  ('14 Feb 2026', 'GBU Science & Innovation Fair'),
  ('20 Feb 2026', 'Utsav – Annual Cultural Festival'),
  ('22 Feb 2026', 'National Science Day (USICT Techfest)'),
  ('08 Mar 2026', 'International Women''s Day Symposium'),
  ('15 Mar 2026', 'Mock Court Competition (USLJG)'),
  ('21 Mar 2026', 'World Forestry Day – Plantation Drive'),
  ('22 Mar 2026', 'World Water Day Seminar'),
  ('05 Apr 2026', 'Inter-School Sports Tournament'),
  ('12 Apr 2026', 'Buddha Purnima Celebration & Cultural Program'),
  ('25 Apr 2026', 'Industry-Academia Conclave'),
  ('10 May 2026', 'Even Semester Pre-Exams Begin'),
  ('25 May 2026', 'Even Semester Examinations Begin'),
  ('20 Jun 2026', 'Summer Internship Commencement'),
  ('01 Jul 2026', 'Odd Semester Registration Opens'),
  ('15 Jul 2026', 'Odd Semester Classes Begin'),
  ('01 Aug 2026', 'Fresher''s Orientation & Welcome Ceremony'),
  ('05 Sep 2026', 'Teacher''s Day Celebration'),
  ('25 Sep 2026', 'Annual Research Paper Competition'),
  ('05 Oct 2026', 'Blood Donation Camp'),
  ('15 Oct 2026', 'Annual Sports Week Begins'),
  ('25 Oct 2026', 'Alumni Meet 2026'),
  ('15 Nov 2026', 'End Semester Examination Schedule Released'),
  ('01 Dec 2026', 'Odd Semester Examinations Begin'),
  ('20 Dec 2026', 'Annual Prize Distribution & Convocation Ceremony');

-- ============================================================
-- ANNOUNCEMENTS (GBU-themed sample announcements)
-- ============================================================
INSERT INTO announcements (title, content, author, author_role, target_role) VALUES
  ('Welcome to GBU Student Portal', 'Dear students and faculty, welcome to the official GBU Student Management Portal for the academic year 2025-26. Please ensure your profiles are complete and up to date.', 'Admin', 'admin', 'all'),
  ('Even Semester Timetable Released', 'The timetable for the Even Semester 2025-26 has been released. Please check your respective school notice boards or download from the portal.', 'Admin', 'admin', 'all'),
  ('Scholarship Application Deadline', 'Last date for submission of scholarship applications (UP Government Scholarship, Post-Matric) is 15th February 2026. Submit documents to the Accounts Section.', 'Admin', 'admin', 'student'),
  ('Faculty Development Program', 'A Faculty Development Program on "AI and Machine Learning in Higher Education" is scheduled from 10–12 February 2026 in the ICT Seminar Hall. All faculty members are encouraged to attend.', 'Admin', 'admin', 'teacher'),
  ('Library Timings Updated', 'The GBU Central Library will now remain open from 8:00 AM to 10:00 PM on all working days. Weekend timings: 9:00 AM – 5:00 PM.', 'Admin', 'admin', 'all'),
  ('Anti-Ragging Committee Notice', 'The Anti-Ragging Committee reminds all students that ragging is strictly prohibited. Report incidents to committee@gbu.ac.in or helpline: 1800-180-5522.', 'Admin', 'admin', 'student'),
  ('Fee Payment Reminder', 'Students who have not paid their semester fee are requested to clear dues before 31st January 2026 to avoid late fine of Rs. 100/day.', 'Admin', 'admin', 'student');
