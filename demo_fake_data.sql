-- ============================================================
-- GBU STUDENT PORTAL - PROFESSOR DEMO FAKE DATA (EXPANDED)
-- Gautam Buddha University, Greater Noida
-- ============================================================

-- 1. CLEAN UP EXISTING USER DATA (KEEP ADMIN)
DELETE FROM users WHERE username != 'admin';
DELETE FROM teacher_assignments;
DELETE FROM attendance;
DELETE FROM homeworks;
DELETE FROM submissions;
DELETE FROM complaints;
DELETE FROM remarks;
DELETE FROM holidays;
DELETE FROM events;
DELETE FROM announcements;

-- 2. INSERT DEPARTMENTS (Ensuring they exist)
INSERT INTO departments (name, code) VALUES
('University School of ICT (USICT)', 'USICT'),
('University School of Management (USM)', 'USM'),
('University School of Law, Justice & Governance (USLJG)', 'USLJG'),
('University School of Engineering (USE)', 'USE'),
('University School of Biotechnology (USB)', 'USB'),
('University School of Buddhist Studies & Civilization', 'USBSC')
ON CONFLICT (name) DO NOTHING;

-- 3. INSERT TEACHERS (10 Teachers)
INSERT INTO users (id, name, username, password, email, role, approved, department_name, subject, class, experience)
VALUES
  (uuid_generate_v4(), 'Dr. Rajesh Khanna', 'rajesh_teacher', 'pass123', 'rajesh@gbu.ac.in', 'teacher', true, 'University School of ICT (USICT)', 'Data Structures', 'B.Tech CSE Sem 3', 12),
  (uuid_generate_v4(), 'Prof. Anita Sharma', 'anita_teacher', 'pass123', 'anita@gbu.ac.in', 'teacher', true, 'University School of ICT (USICT)', 'Operating Systems', 'B.Tech CSE Sem 4', 8),
  (uuid_generate_v4(), 'Dr. Sameer Verma', 'sameer_teacher', 'pass123', 'sameer@gbu.ac.in', 'teacher', true, 'University School of Management (USM)', 'Marketing', 'MBA Sem 2', 15),
  (uuid_generate_v4(), 'Ms. Priya Singh', 'priya_teacher', 'pass123', 'priya@gbu.ac.in', 'teacher', true, 'University School of Law, Justice & Governance (USLJG)', 'Constitutional Law', 'LLB Sem 1', 5),
  (uuid_generate_v4(), 'Dr. Vikram Aditya', 'vikram_teacher', 'pass123', 'vikram@gbu.ac.in', 'teacher', true, 'University School of Engineering (USE)', 'Thermodynamics', 'B.Tech ME Sem 3', 10),
  (uuid_generate_v4(), 'Dr. Neha Kapoor', 'neha_teacher', 'pass123', 'neha@gbu.ac.in', 'teacher', true, 'University School of ICT (USICT)', 'Java Programming', 'B.Tech CSE Sem 5', 7),
  (uuid_generate_v4(), 'Prof. Arun Goel', 'arun_teacher', 'pass123', 'arun@gbu.ac.in', 'teacher', true, 'University School of Management (USM)', 'Human Resources', 'MBA Sem 4', 20),
  (uuid_generate_v4(), 'Dr. Swati Gupta', 'swati_teacher', 'pass123', 'swati@gbu.ac.in', 'teacher', true, 'University School of Biotechnology (USB)', 'Genetics', 'B.Sc Biotech Sem 2', 9),
  (uuid_generate_v4(), 'Mr. Sanjay Rawat', 'sanjay_teacher', 'pass123', 'sanjay@gbu.ac.in', 'teacher', true, 'University School of ICT (USICT)', 'Cloud Computing', 'B.Tech CSE Sem 7', 6),
  (uuid_generate_v4(), 'Dr. Meera Nair', 'meera_teacher', 'pass123', 'meera@gbu.ac.in', 'teacher', true, 'University School of Buddhist Studies & Civilization', 'Indian Philosophy', 'MA Buddhist Sem 1', 11);

-- 4. INSERT STUDENTS (20 Students)
INSERT INTO users (id, name, username, password, email, role, approved, department_name, class, section, father_name, age)
VALUES
  (uuid_generate_v4(), 'Rahul Kumar', 'rahul_student', 'pass123', 'rahul@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 3', 'Section A', 'Mr. Sunil Kumar', 20),
  (uuid_generate_v4(), 'Sneha Gupta', 'sneha_student', 'pass123', 'sneha@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 3', 'Section A', 'Mr. R.P. Gupta', 19),
  (uuid_generate_v4(), 'Amit Yadav', 'amit_student', 'pass123', 'amit@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 3', 'Section B', 'Mr. G.S. Yadav', 21),
  (uuid_generate_v4(), 'Pooja Rani', 'pooja_student', 'pass123', 'pooja@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 4', 'Section A', 'Mr. Vinod Rani', 20),
  (uuid_generate_v4(), 'Vikas Mishra', 'vikas_student', 'pass123', 'vikas@gmail.com', 'student', true, 'University School of Management (USM)', 'MBA Sem 2', 'Section A', 'Mr. K.L. Mishra', 23),
  (uuid_generate_v4(), 'Anjali Tomar', 'anjali_student', 'pass123', 'anjali@gmail.com', 'student', true, 'University School of Management (USM)', 'MBA Sem 2', 'Section A', 'Mr. S.S. Tomar', 22),
  (uuid_generate_v4(), 'Karan Singh', 'karan_student', 'pass123', 'karan@gmail.com', 'student', true, 'University School of Engineering (USE)', 'B.Tech ME Sem 3', 'Section A', 'Mr. B.P. Singh', 20),
  (uuid_generate_v4(), 'Ishani Bose', 'ishani_student', 'pass123', 'ishani@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 3', 'Section B', 'Mr. A.K. Bose', 19),
  (uuid_generate_v4(), 'Rohan Verma', 'rohan_student', 'pass123', 'rohan@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 5', 'Section A', 'Mr. M.C. Verma', 21),
  (uuid_generate_v4(), 'Deepika Padukone', 'deepika_student', 'pass123', 'deepika@gmail.com', 'student', true, 'University School of Management (USM)', 'MBA Sem 4', 'Section B', 'Mr. Prakash Padukone', 24),
  (uuid_generate_v4(), 'Sahil Khan', 'sahil_student', 'pass123', 'sahil@gmail.com', 'student', true, 'University School of Law, Justice & Governance (USLJG)', 'LLB Sem 1', 'Section A', 'Mr. Salim Khan', 21),
  (uuid_generate_v4(), 'Tanvi Jain', 'tanvi_student', 'pass123', 'tanvi@gmail.com', 'student', true, 'University School of Biotechnology (USB)', 'B.Sc Biotech Sem 2', 'Section A', 'Mr. Pankaj Jain', 19),
  (uuid_generate_v4(), 'Arjun Kapoor', 'arjun_student', 'pass123', 'arjun@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 3', 'Section A', 'Mr. Boney Kapoor', 20),
  (uuid_generate_v4(), 'Sanya Malhotra', 'sanya_student', 'pass123', 'sanya@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 4', 'Section B', 'Mr. Sunil Malhotra', 20),
  (uuid_generate_v4(), 'Manish Pandey', 'manish_student', 'pass123', 'manish@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 7', 'Section A', 'Mr. R.K. Pandey', 22),
  (uuid_generate_v4(), 'Richa Chadha', 'richa_student', 'pass123', 'richa@gmail.com', 'student', true, 'University School of Buddhist Studies & Civilization', 'MA Buddhist Sem 1', 'Section A', 'Mr. Somesh Chadha', 23),
  (uuid_generate_v4(), 'Gautam Gambhir', 'gautam_student', 'pass123', 'gautam@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 3', 'Section B', 'Mr. Deepak Gambhir', 20),
  (uuid_generate_v4(), 'Suresh Raina', 'suresh_student', 'pass123', 'suresh@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 3', 'Section A', 'Mr. Trilokchand Raina', 20),
  (uuid_generate_v4(), 'Hardik Pandya', 'hardik_student', 'pass123', 'hardik@gmail.com', 'student', true, 'University School of Management (USM)', 'MBA Sem 2', 'Section B', 'Mr. Himanshu Pandya', 22),
  (uuid_generate_v4(), 'Virat Kohli', 'virat_student', 'pass123', 'virat@gmail.com', 'student', true, 'University School of ICT (USICT)', 'B.Tech CSE Sem 3', 'Section A', 'Mr. Prem Kohli', 20);

-- 5. TEACHER ASSIGNMENTS (10 Assignments)
INSERT INTO teacher_assignments (teacher_id, class, section, subject_name)
VALUES
  ((SELECT id FROM users WHERE username = 'rajesh_teacher'), 'B.Tech CSE Sem 3', 'Section A', 'Data Structures'),
  ((SELECT id FROM users WHERE username = 'rajesh_teacher'), 'B.Tech CSE Sem 3', 'Section B', 'Data Structures'),
  ((SELECT id FROM users WHERE username = 'anita_teacher'), 'B.Tech CSE Sem 4', 'Section A', 'Operating Systems'),
  ((SELECT id FROM users WHERE username = 'neha_teacher'), 'B.Tech CSE Sem 5', 'Section A', 'Java Programming'),
  ((SELECT id FROM users WHERE username = 'vikram_teacher'), 'B.Tech ME Sem 3', 'Section A', 'Thermodynamics'),
  ((SELECT id FROM users WHERE username = 'sameer_teacher'), 'MBA Sem 2', 'Section A', 'Marketing'),
  ((SELECT id FROM users WHERE username = 'sameer_teacher'), 'MBA Sem 2', 'Section B', 'Marketing'),
  ((SELECT id FROM users WHERE username = 'arun_teacher'), 'MBA Sem 4', 'Section B', 'Human Resources'),
  ((SELECT id FROM users WHERE username = 'swati_teacher'), 'B.Sc Biotech Sem 2', 'Section A', 'Genetics'),
  ((SELECT id FROM users WHERE username = 'priya_teacher'), 'LLB Sem 1', 'Section A', 'Constitutional Law');

-- 6. REMARKS (15 Remarks)
INSERT INTO remarks (teacher_id, teacher_name, student_id, student_name, class, type, subject, remark)
VALUES
  ((SELECT id FROM users WHERE username = 'rajesh_teacher'), 'Dr. Rajesh Khanna', (SELECT id FROM users WHERE username = 'rahul_student'), 'Rahul Kumar', 'B.Tech CSE Sem 3', 'positive', 'Data Structures', 'Excellent grasp of recursion and tree structures.'),
  ((SELECT id FROM users WHERE username = 'anita_teacher'), 'Prof. Anita Sharma', (SELECT id FROM users WHERE username = 'sneha_student'), 'Sneha Gupta', 'B.Tech CSE Sem 3', 'neutral', 'Operating Systems', 'Needs to improve participation in class discussions.'),
  ((SELECT id FROM users WHERE username = 'sameer_teacher'), 'Dr. Sameer Verma', (SELECT id FROM users WHERE username = 'vikas_student'), 'Vikas Mishra', 'MBA Sem 2', 'negative', 'Marketing', 'Failing to submit case studies on time.'),
  ((SELECT id FROM users WHERE username = 'neha_teacher'), 'Dr. Neha Kapoor', (SELECT id FROM users WHERE username = 'rohan_student'), 'Rohan Verma', 'B.Tech CSE Sem 5', 'positive', 'Java Programming', 'Consistent performance in coding challenges.'),
  ((SELECT id FROM users WHERE username = 'rajesh_teacher'), 'Dr. Rajesh Khanna', (SELECT id FROM users WHERE username = 'amit_student'), 'Amit Yadav', 'B.Tech CSE Sem 3', 'neutral', 'Data Structures', 'Performance is stable, focus on lab sessions.'),
  ((SELECT id FROM users WHERE username = 'vikram_teacher'), 'Dr. Vikram Aditya', (SELECT id FROM users WHERE username = 'karan_student'), 'Karan Singh', 'B.Tech ME Sem 3', 'positive', 'Thermodynamics', 'Very active during workshop experiments.'),
  ((SELECT id FROM users WHERE username = 'swati_teacher'), 'Dr. Swati Gupta', (SELECT id FROM users WHERE username = 'tanvi_student'), 'Tanvi Jain', 'B.Sc Biotech Sem 2', 'positive', 'Genetics', 'Highly curious and asks great questions in the lab.'),
  ((SELECT id FROM users WHERE username = 'priya_teacher'), 'Ms. Priya Singh', (SELECT id FROM users WHERE username = 'sahil_student'), 'Sahil Khan', 'LLB Sem 1', 'neutral', 'Constitutional Law', 'Good understanding of basic rights, needs more reading on case laws.'),
  ((SELECT id FROM users WHERE username = 'arun_teacher'), 'Prof. Arun Goel', (SELECT id FROM users WHERE username = 'deepika_student'), 'Deepika Padukone', 'MBA Sem 4', 'positive', 'Human Resources', 'Leadership potential demonstrated in group projects.'),
  ((SELECT id FROM users WHERE username = 'sanjay_teacher'), 'Mr. Sanjay Rawat', (SELECT id FROM users WHERE username = 'manish_student'), 'Manish Pandey', 'B.Tech CSE Sem 7', 'negative', 'Cloud Computing', 'Irregular attendance in online sessions.'),
  ((SELECT id FROM users WHERE username = 'rajesh_teacher'), 'Dr. Rajesh Khanna', (SELECT id FROM users WHERE username = 'ishani_student'), 'Ishani Bose', 'B.Tech CSE Sem 3', 'positive', 'Data Structures', 'Exceptional problem-solving skills.'),
  ((SELECT id FROM users WHERE username = 'anita_teacher'), 'Prof. Anita Sharma', (SELECT id FROM users WHERE username = 'pooja_student'), 'Pooja Rani', 'B.Tech CSE Sem 4', 'neutral', 'Operating Systems', 'Shows improvement in understanding kernel architecture.'),
  ((SELECT id FROM users WHERE username = 'sameer_teacher'), 'Dr. Sameer Verma', (SELECT id FROM users WHERE username = 'hardik_student'), 'Hardik Pandya', 'MBA Sem 2', 'positive', 'Marketing', 'Creative approach to brand management tasks.'),
  ((SELECT id FROM users WHERE username = 'rajesh_teacher'), 'Dr. Rajesh Khanna', (SELECT id FROM users WHERE username = 'virat_ Kohli'), 'Virat Kohli', 'B.Tech CSE Sem 3', 'positive', 'Data Structures', 'Shows great determination in debugging complex code.'),
  ((SELECT id FROM users WHERE username = 'rajesh_teacher'), 'Dr. Rajesh Khanna', (SELECT id FROM users WHERE username = 'suresh_raina'), 'Suresh Raina', 'B.Tech CSE Sem 3', 'neutral', 'Data Structures', 'Reliable team player during project work.');

-- 7. COMPLAINTS (15 Complaints)
INSERT INTO complaints (student_id, student_name, class, category, subject, description, status, admin_response)
VALUES
  ((SELECT id FROM users WHERE username = 'rahul_student'), 'Rahul Kumar', 'B.Tech CSE Sem 3', 'Hostel', 'Wifi Issue', 'Wifi signal is very weak in Ramanujan Hostel Room 302.', 'pending', NULL),
  ((SELECT id FROM users WHERE username = 'sneha_student'), 'Sneha Gupta', 'B.Tech CSE Sem 3', 'Academic', 'Library Access', 'Requesting extra library hours during exam week.', 'resolved', 'Library hours extended till 10 PM until 15th May.'),
  ((SELECT id FROM users WHERE username = 'vikas_student'), 'Vikas Mishra', 'MBA Sem 2', 'Canteen', 'Food Quality', 'Canteen food quality has decreased recently.', 'reviewed', 'Quality audit initiated for USM Canteen.'),
  ((SELECT id FROM users WHERE username = 'amit_student'), 'Amit Yadav', 'B.Tech CSE Sem 3', 'Hostel', 'Water Supply', 'No water supply in Sarvapalli Hostel Block B since morning.', 'resolved', 'Pipe burst fixed. Supply restored.'),
  ((SELECT id FROM users WHERE username = 'pooja_student'), 'Pooja Rani', 'B.Tech CSE Sem 4', 'Finance', 'Scholarship Delay', 'My merit scholarship for Sem 3 is not yet credited.', 'pending', NULL),
  ((SELECT id FROM users WHERE username = 'karan_student'), 'Karan Singh', 'B.Tech ME Sem 3', 'Academic', 'Lab Equipment', 'The CNC machine in ME workshop is not functioning.', 'reviewed', 'Technician called for repair on Monday.'),
  ((SELECT id FROM users WHERE username = 'ishani_student'), 'Ishani Bose', 'B.Tech CSE Sem 3', 'Security', 'Lighting', 'Path between School of ICT and Ramanujan Hostel is dark at night.', 'pending', NULL),
  ((SELECT id FROM users WHERE username = 'rohan_student'), 'Rohan Verma', 'B.Tech CSE Sem 5', 'Hostel', 'Cleanliness', 'Washrooms in Tagore Hostel are not being cleaned daily.', 'resolved', 'Cleaning frequency increased to twice daily.'),
  ((SELECT id FROM users WHERE username = 'deepika_student'), 'Deepika Padukone', 'MBA Sem 4', 'Academic', 'Course Material', 'Soft copies of Marketing Strategy course not uploaded on ERP.', 'reviewed', 'Professor requested to upload the material by tomorrow.'),
  ((SELECT id FROM users WHERE username = 'sahil_student'), 'Sahil Khan', 'LLB Sem 1', 'Canteen', 'Pricing', 'Prices of items in Law school canteen are higher than main canteen.', 'pending', NULL),
  ((SELECT id FROM users WHERE username = 'tanvi_student'), 'Tanvi Jain', 'B.Sc Biotech Sem 2', 'Academic', 'Exam Schedule', 'Two exams are clashing on the same date (12th June).', 'resolved', 'Schedule updated. Please check revised date sheet.'),
  ((SELECT id FROM users WHERE username = 'arjun_student'), 'Arjun Kapoor', 'B.Tech CSE Sem 3', 'Hostel', 'Noise', 'Late night construction noise near Ramanujan Hostel.', 'reviewed', 'Construction work restricted between 10 PM and 6 AM.'),
  ((SELECT id FROM users WHERE username = 'sanya_student'), 'Sanya Malhotra', 'B.Tech CSE Sem 4', 'Transport', 'Bus Timing', 'The 8:30 AM shuttle bus from Pari Chowk is always late.', 'pending', NULL),
  ((SELECT id FROM users WHERE username = 'manish_student'), 'Manish Pandey', 'B.Tech CSE Sem 7', 'Academic', 'Placement Cell', 'Requesting more mock interview sessions for final year students.', 'resolved', 'Mock interview series started from next Saturday.'),
  ((SELECT id FROM users WHERE username = 'richa_student'), 'Richa Chadha', 'MA Buddhist Sem 1', 'Library', 'Book Availability', 'The book "Zen Mind" is not available in the library.', 'pending', NULL);

-- 8. HOMEWORKS (10 Homeworks)
INSERT INTO homeworks (teacher_id, teacher_name, class, subject, title, description, deadline)
VALUES
  ((SELECT id FROM users WHERE username = 'rajesh_teacher'), 'Dr. Rajesh Khanna', 'B.Tech CSE Sem 3', 'Data Structures', 'Linked List Implementation', 'Implement a doubly linked list in C++ with all basic operations.', NOW() + INTERVAL '7 days'),
  ((SELECT id FROM users WHERE username = 'anita_teacher'), 'Prof. Anita Sharma', 'B.Tech CSE Sem 4', 'Operating Systems', 'Process Scheduling', 'Solve the numericals on Round Robin scheduling provided in the PDF.', NOW() + INTERVAL '3 days'),
  ((SELECT id FROM users WHERE username = 'neha_teacher'), 'Dr. Neha Kapoor', 'B.Tech CSE Sem 5', 'Java Programming', 'Swing GUI Application', 'Create a simple calculator using Java Swing components.', NOW() + INTERVAL '10 days'),
  ((SELECT id FROM users WHERE username = 'vikram_teacher'), 'Dr. Vikram Aditya', 'B.Tech ME Sem 3', 'Thermodynamics', 'Cycle Analysis', 'Analyze the efficiency of an Otto cycle for given parameters.', NOW() + INTERVAL '5 days'),
  ((SELECT id FROM users WHERE username = 'sameer_teacher'), 'Dr. Sameer Verma', 'MBA Sem 2', 'Marketing', 'Consumer Behavior Report', 'Submit a report on consumer buying patterns in the electronics sector.', NOW() + INTERVAL '14 days'),
  ((SELECT id FROM users WHERE username = 'arun_teacher'), 'Prof. Arun Goel', 'MBA Sem 4', 'Human Resources', 'Recruitment Strategy', 'Design a 6-month recruitment plan for a tech startup.', NOW() + INTERVAL '8 days'),
  ((SELECT id FROM users WHERE username = 'swati_teacher'), 'Dr. Swati Gupta', 'B.Sc Biotech Sem 2', 'Genetics', 'Mendelian Crosses', 'Diagram and explain the 9:3:3:1 ratio in dihybrid crosses.', NOW() + INTERVAL '6 days'),
  ((SELECT id FROM users WHERE username = 'priya_teacher'), 'Ms. Priya Singh', 'LLB Sem 1', 'Constitutional Law', 'Fundamental Rights Essay', 'Write a 1500-word essay on the evolution of Article 21.', NOW() + INTERVAL '12 days'),
  ((SELECT id FROM users WHERE username = 'sanjay_teacher'), 'Mr. Sanjay Rawat', 'B.Tech CSE Sem 7', 'Cloud Computing', 'AWS Deployment', 'Deploy a static website on AWS S3 and enable CloudFront.', NOW() + INTERVAL '21 days'),
  ((SELECT id FROM users WHERE username = 'meera_teacher'), 'Dr. Meera Nair', 'MA Buddhist Sem 1', 'Indian Philosophy', 'The Middle Path', 'Critically analyze the concept of the Middle Path in Buddhist ethics.', NOW() + INTERVAL '15 days');

-- 9. HOLIDAYS & EVENTS (10 Records)
INSERT INTO holidays (title, date) VALUES
('Independence Day', '2026-08-15'),
('Gandhi Jayanti', '2026-10-02'),
('Diwali', '2026-11-08'),
('Christmas', '2026-12-25'),
('Republic Day', '2026-01-26')
ON CONFLICT DO NOTHING;

INSERT INTO events (title, date, description) VALUES
('Abhivyanjana 2026', '2026-03-20', 'Annual Cultural Fest of GBU.'),
('ICT Tech Week', '2026-04-10', 'Week-long workshops and hackathons for USICT.'),
('Management Summit', '2026-05-05', 'Guest lectures from industry leaders in USM.'),
('Sports Meet', '2026-11-20', 'Annual inter-school sports competition.'),
('Convocation 2026', '2026-12-10', 'Graduation ceremony for the batch of 2026.')
ON CONFLICT DO NOTHING;

-- 10. ANNOUNCEMENTS (5 Records)
INSERT INTO announcements (title, content, date) VALUES
('Mid-Sem Exams', 'The mid-semester examinations for all courses will begin from 15th March.', '2026-03-01'),
('Hostel Maintenance', 'Water supply in Ramanujan hostel will be suspended for 2 hours on Sunday.', '2026-03-05'),
('Placement Drive', 'Amazon is visiting the campus for recruitment on 25th March.', '2026-03-10'),
('Library Timings', 'Library will remain open 24/7 during the final exam month.', '2026-04-20'),
('New Cafeteria', 'A new organic cafeteria is opening near the School of Management.', '2026-05-01');

-- 11. ATTENDANCE (Samples for today)
INSERT INTO attendance (student_id, student_name, class, section, subject, date, status, teacher_id)
SELECT id, name, class, section, 'Data Structures', CURRENT_DATE, 'Present', (SELECT id FROM users WHERE username = 'rajesh_teacher')
FROM users WHERE role = 'student' AND class = 'B.Tech CSE Sem 3' AND section = 'Section A';

INSERT INTO attendance (student_id, student_name, class, section, subject, date, status, teacher_id)
SELECT id, name, class, section, 'Marketing', CURRENT_DATE, 'Present', (SELECT id FROM users WHERE username = 'sameer_teacher')
FROM users WHERE role = 'student' AND class = 'MBA Sem 2';
