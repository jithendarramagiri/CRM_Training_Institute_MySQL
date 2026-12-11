-- ============================================================
-- CRM FOR TRAINING INSTITUTE
-- MySQL 8.0+ | Educational project | Simulated data
-- Run this entire file in MySQL Workbench.
-- ============================================================

DROP DATABASE IF EXISTS training_institute_crm;
CREATE DATABASE training_institute_crm;
USE training_institute_crm;

-- 1. COUNSELORS
CREATE TABLE counselors (
    counselor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    employment_status ENUM('Active','Inactive') NOT NULL DEFAULT 'Active'
);

-- 2. COURSES
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(60) NOT NULL,
    duration_weeks INT NOT NULL CHECK (duration_weeks > 0),
    course_fee DECIMAL(10,2) NOT NULL CHECK (course_fee >= 0),
    course_level ENUM('Beginner','Intermediate','Advanced') NOT NULL DEFAULT 'Beginner',
    course_status ENUM('Active','Inactive') NOT NULL DEFAULT 'Active'
);

-- 3. BATCHES
CREATE TABLE batches (
    batch_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    batch_name VARCHAR(80) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    schedule VARCHAR(50) NOT NULL,
    delivery_mode ENUM('Online','Offline','Hybrid') NOT NULL DEFAULT 'Offline',
    batch_status ENUM('Upcoming','Ongoing','Completed','Cancelled') NOT NULL DEFAULT 'Upcoming',
    CONSTRAINT fk_batches_course FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CHECK (end_date > start_date)
);

-- 4. STUDENT LEADS (prospective students)
CREATE TABLE student_leads (
    lead_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    inquiry_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    source ENUM('Website','Walk-in','Referral','Social Media','Phone','Advertisement') NOT NULL,
    interested_course_id INT NOT NULL,
    assigned_counselor_id INT NULL,
    lead_status ENUM('New','Contacted','Interested','Converted','Lost') NOT NULL DEFAULT 'New',
    city VARCHAR(60) NOT NULL,
    CONSTRAINT fk_lead_course FOREIGN KEY (interested_course_id) REFERENCES courses(course_id),
    CONSTRAINT fk_lead_counselor FOREIGN KEY (assigned_counselor_id) REFERENCES counselors(counselor_id)
);

-- 5. FOLLOW-UPS
CREATE TABLE follow_ups (
    followup_id INT AUTO_INCREMENT PRIMARY KEY,
    lead_id INT NOT NULL,
    counselor_id INT NOT NULL,
    followup_date DATETIME NOT NULL,
    followup_type ENUM('Call','Email','Meeting','WhatsApp') NOT NULL,
    discussion_notes VARCHAR(500) NOT NULL,
    next_followup_date DATE NULL,
    followup_status ENUM('Completed','Scheduled','Missed') NOT NULL DEFAULT 'Completed',
    CONSTRAINT fk_followup_lead FOREIGN KEY (lead_id) REFERENCES student_leads(lead_id),
    CONSTRAINT fk_followup_counselor FOREIGN KEY (counselor_id) REFERENCES counselors(counselor_id)
);

-- 6. ADMISSIONS
CREATE TABLE admissions (
    admission_id INT AUTO_INCREMENT PRIMARY KEY,
    lead_id INT NOT NULL UNIQUE,
    admission_date DATE NOT NULL,
    admission_status ENUM('Confirmed','Cancelled','On Hold') NOT NULL DEFAULT 'Confirmed',
    admission_notes VARCHAR(300),
    CONSTRAINT fk_admission_lead FOREIGN KEY (lead_id) REFERENCES student_leads(lead_id)
);

-- 7. STUDENT ENROLLMENT
CREATE TABLE student_enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    admission_id INT NOT NULL UNIQUE,
    batch_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    enrollment_status ENUM('Active','Completed','Dropped','Deferred') NOT NULL DEFAULT 'Active',
    agreed_fee DECIMAL(10,2) NOT NULL CHECK (agreed_fee >= 0),
    CONSTRAINT fk_enrollment_admission FOREIGN KEY (admission_id) REFERENCES admissions(admission_id),
    CONSTRAINT fk_enrollment_batch FOREIGN KEY (batch_id) REFERENCES batches(batch_id)
);

-- 8. FEE PAYMENTS
CREATE TABLE fee_payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    payment_method ENUM('Cash','UPI','Card','Bank Transfer') NOT NULL,
    payment_status ENUM('Successful','Pending','Failed') NOT NULL DEFAULT 'Successful',
    transaction_reference VARCHAR(80) UNIQUE,
    CONSTRAINT fk_payment_enrollment FOREIGN KEY (enrollment_id) REFERENCES student_enrollments(enrollment_id)
);

-- 9. LEAD CONVERSION AUDIT
CREATE TABLE lead_conversions (
    conversion_id INT AUTO_INCREMENT PRIMARY KEY,
    lead_id INT NOT NULL UNIQUE,
    counselor_id INT NOT NULL,
    conversion_date DATE NOT NULL,
    conversion_channel VARCHAR(50) NOT NULL,
    remarks VARCHAR(300),
    CONSTRAINT fk_conversion_lead FOREIGN KEY (lead_id) REFERENCES student_leads(lead_id),
    CONSTRAINT fk_conversion_counselor FOREIGN KEY (counselor_id) REFERENCES counselors(counselor_id)
);

-- ============================================================
-- SAMPLE DATA (10+ records in major tables)
-- ============================================================

INSERT INTO counselors (first_name,last_name,email,phone,hire_date,employment_status) VALUES
('Ananya','Rao','ananya.rao@skillpath.test','9000000001','2023-04-10','Active'),
('Rahul','Sharma','rahul.sharma@skillpath.test','9000000002','2022-08-15','Active'),
('Priya','Reddy','priya.reddy@skillpath.test','9000000003','2024-01-08','Active'),
('Kiran','Kumar','kiran.kumar@skillpath.test','9000000004','2023-11-20','Active'),
('Sneha','Patel','sneha.patel@skillpath.test','9000000005','2021-06-01','Active'),
('Arjun','Mehta','arjun.mehta@skillpath.test','9000000006','2024-03-12','Active'),
('Divya','Nair','divya.nair@skillpath.test','9000000007','2022-02-17','Active'),
('Vikram','Das','vikram.das@skillpath.test','9000000008','2023-07-25','Active'),
('Meera','Iyer','meera.iyer@skillpath.test','9000000009','2024-05-05','Active'),
('Sanjay','Gupta','sanjay.gupta@skillpath.test','9000000010','2020-09-14','Inactive');

INSERT INTO courses (course_name,category,duration_weeks,course_fee,course_level,course_status) VALUES
('Python Full Stack Development','Programming',24,45000,'Intermediate','Active'),
('Java Full Stack Development','Programming',24,48000,'Intermediate','Active'),
('Data Analytics','Analytics',16,35000,'Beginner','Active'),
('Data Science with Python','Analytics',20,42000,'Intermediate','Active'),
('Frontend Development','Web Development',12,28000,'Beginner','Active'),
('UI/UX Design','Design',10,25000,'Beginner','Active'),
('Cloud Computing','Cloud',16,40000,'Intermediate','Active'),
('Cyber Security Fundamentals','Security',14,32000,'Beginner','Active'),
('SQL and Database Management','Database',8,18000,'Beginner','Active'),
('Generative AI Fundamentals','Artificial Intelligence',8,22000,'Beginner','Active'),
('DevOps Engineering','Cloud',18,44000,'Advanced','Active'),
('Mobile App Development','Programming',16,36000,'Intermediate','Inactive');

INSERT INTO batches (course_id,batch_name,start_date,end_date,schedule,delivery_mode,batch_status) VALUES
(1,'Python-Jan-2026','2026-01-05','2026-06-22','Weekday Morning','Offline','Ongoing'),
(1,'Python-Mar-2026','2026-03-02','2026-08-17','Weekend','Online','Ongoing'),
(2,'Java-Feb-2026','2026-02-02','2026-07-20','Weekday Evening','Offline','Ongoing'),
(3,'Analytics-Jan-2026','2026-01-12','2026-05-04','Weekday Morning','Hybrid','Ongoing'),
(4,'DataScience-Apr-2026','2026-04-06','2026-08-24','Weekend','Online','Ongoing'),
(5,'Frontend-May-2026','2026-05-04','2026-07-27','Weekday Evening','Offline','Ongoing'),
(6,'UIUX-Jun-2026','2026-06-01','2026-08-10','Weekend','Online','Upcoming'),
(7,'Cloud-Feb-2026','2026-02-09','2026-06-01','Weekday Morning','Hybrid','Ongoing'),
(8,'Cyber-Mar-2026','2026-03-16','2026-06-22','Weekday Evening','Offline','Ongoing'),
(9,'SQL-Apr-2026','2026-04-13','2026-06-08','Weekend','Online','Ongoing'),
(10,'GenAI-Jul-2026','2026-07-06','2026-08-31','Weekday Evening','Online','Upcoming'),
(11,'DevOps-Aug-2026','2026-08-03','2026-12-07','Weekend','Offline','Upcoming');

INSERT INTO student_leads
(first_name,last_name,email,phone,inquiry_date,source,interested_course_id,assigned_counselor_id,lead_status,city) VALUES
('Aarav','Reddy','aarav.r@testmail.com','9100000001','2026-01-03','Website',1,1,'Converted','Hyderabad'),
('Ishita','Verma','ishita.v@testmail.com','9100000002','2026-01-05','Referral',2,2,'Converted','Secunderabad'),
('Kabir','Khan','kabir.k@testmail.com','9100000003','2026-01-08','Social Media',3,3,'Converted','Hyderabad'),
('Diya','Shah','diya.s@testmail.com','9100000004','2026-01-10','Walk-in',4,1,'Converted','Warangal'),
('Vihaan','Joshi','vihaan.j@testmail.com','9100000005','2026-01-12','Website',5,4,'Converted','Hyderabad'),
('Anaya','Rao','anaya.r@testmail.com','9100000006','2026-01-15','Advertisement',6,5,'Lost','Vijayawada'),
('Reyansh','Singh','reyansh.s@testmail.com','9100000007','2026-01-18','Phone',7,2,'Converted','Hyderabad'),
('Saanvi','Nair','saanvi.n@testmail.com','9100000008','2026-01-20','Referral',8,6,'Converted','Karimnagar'),
('Advik','Patel','advik.p@testmail.com','9100000009','2026-01-22','Website',9,3,'Converted','Hyderabad'),
('Myra','Iyer','myra.i@testmail.com','9100000010','2026-01-25','Social Media',10,7,'New','Nizamabad'),
('Arnav','Das','arnav.d@testmail.com','9100000011','2026-02-02','Walk-in',1,8,'Converted','Hyderabad'),
('Tara','Gupta','tara.g@testmail.com','9100000012','2026-02-04','Website',3,9,'Contacted','Guntur'),
('Rudra','Mehta','rudra.m@testmail.com','9100000013','2026-02-06','Referral',2,4,'Converted','Hyderabad'),
('Kiara','Pillai','kiara.p@testmail.com','9100000014','2026-02-09','Phone',5,5,'Interested','Kurnool'),
('Atharv','Jain','atharv.j@testmail.com','9100000015','2026-02-12','Advertisement',7,6,'Lost','Hyderabad');

INSERT INTO follow_ups
(lead_id,counselor_id,followup_date,followup_type,discussion_notes,next_followup_date,followup_status) VALUES
(1,1,'2026-01-04 10:00:00','Call','Explained Python course syllabus','2026-01-06','Completed'),
(2,2,'2026-01-06 11:30:00','Meeting','Discussed Java course and placement support','2026-01-08','Completed'),
(3,3,'2026-01-09 12:00:00','WhatsApp','Shared analytics course brochure','2026-01-12','Completed'),
(4,1,'2026-01-11 15:00:00','Call','Confirmed interest in data science','2026-01-13','Completed'),
(5,4,'2026-01-13 10:30:00','Email','Sent frontend curriculum','2026-01-16','Completed'),
(6,5,'2026-01-16 14:00:00','Call','Lead not interested currently',NULL,'Completed'),
(7,2,'2026-01-19 16:00:00','Meeting','Explained cloud learning path','2026-01-21','Completed'),
(8,6,'2026-01-21 09:30:00','Call','Asked for cyber security course details','2026-01-24','Completed'),
(9,3,'2026-01-23 13:00:00','WhatsApp','Shared SQL course fee details','2026-01-25','Completed'),
(10,7,'2026-01-26 11:00:00','Email','Sent GenAI course overview','2026-01-29','Scheduled'),
(11,8,'2026-02-03 10:00:00','Call','Discussed Python batch timings','2026-02-05','Completed'),
(12,9,'2026-02-05 12:00:00','Meeting','Explained analytics course outcomes','2026-02-08','Completed'),
(13,4,'2026-02-07 15:00:00','Call','Confirmed Java admission','2026-02-09','Completed'),
(14,5,'2026-02-10 10:30:00','WhatsApp','Shared frontend project details','2026-02-13','Scheduled'),
(15,6,'2026-02-13 17:00:00','Call','No response from prospective student',NULL,'Missed');

INSERT INTO admissions (lead_id,admission_date,admission_status,admission_notes) VALUES
(1,'2026-01-06','Confirmed','Joined Python Full Stack'),
(2,'2026-01-08','Confirmed','Joined Java Full Stack'),
(4,'2026-01-13','Confirmed','Joined Data Science'),
(7,'2026-01-21','Confirmed','Joined Cloud Computing'),
(9,'2026-01-25','Confirmed','Joined SQL and Database'),
(11,'2026-02-05','Confirmed','Joined Python Full Stack'),
(13,'2026-02-09','Confirmed','Joined Java Full Stack'),
(3,'2026-02-12','Confirmed','Joined Data Analytics'),
(5,'2026-02-14','Confirmed','Joined Frontend Development'),
(8,'2026-02-16','Confirmed','Joined Cyber Security');

INSERT INTO student_enrollments (admission_id,batch_id,enrollment_date,enrollment_status,agreed_fee) VALUES
(1,1,'2026-01-06','Active',45000),
(2,3,'2026-01-08','Active',48000),
(3,5,'2026-01-13','Active',42000),
(4,8,'2026-01-21','Active',40000),
(5,10,'2026-01-25','Active',18000),
(6,2,'2026-02-05','Active',45000),
(7,3,'2026-02-09','Active',48000),
(8,4,'2026-02-12','Active',35000),
(9,6,'2026-02-14','Active',28000),
(10,9,'2026-02-16','Active',32000);

INSERT INTO fee_payments (enrollment_id,payment_date,amount,payment_method,payment_status,transaction_reference) VALUES
(1,'2026-01-06',15000,'UPI','Successful','TXN-CRM-001'),
(1,'2026-02-06',10000,'UPI','Successful','TXN-CRM-002'),
(2,'2026-01-08',20000,'Card','Successful','TXN-CRM-003'),
(2,'2026-02-08',10000,'Bank Transfer','Successful','TXN-CRM-004'),
(3,'2026-01-13',20000,'Cash','Successful','TXN-CRM-005'),
(3,'2026-02-13',10000,'UPI','Pending','TXN-CRM-006'),
(4,'2026-01-21',15000,'UPI','Successful','TXN-CRM-007'),
(5,'2026-01-25',18000,'Card','Successful','TXN-CRM-008'),
(6,'2026-02-05',15000,'UPI','Successful','TXN-CRM-009'),
(6,'2026-03-05',10000,'Cash','Successful','TXN-CRM-010'),
(7,'2026-02-09',20000,'Bank Transfer','Successful','TXN-CRM-011'),
(7,'2026-03-09',10000,'UPI','Failed','TXN-CRM-012'),
(8,'2026-02-12',10000,'UPI','Successful','TXN-CRM-013'),
(9,'2026-02-14',12000,'Card','Successful','TXN-CRM-014'),
(10,'2026-02-16',10000,'Cash','Successful','TXN-CRM-015');

INSERT INTO lead_conversions (lead_id,counselor_id,conversion_date,conversion_channel,remarks) VALUES
(1,1,'2026-01-06','Phone','Converted after course counseling'),
(2,2,'2026-01-08','In-person','Converted after campus visit'),
(4,1,'2026-01-13','Phone','Converted after fee discussion'),
(7,2,'2026-01-21','In-person','Converted after demo session'),
(9,3,'2026-01-25','WhatsApp','Converted after follow-up'),
(11,8,'2026-02-05','Phone','Converted after batch details'),
(13,4,'2026-02-09','In-person','Converted after counseling'),
(3,3,'2026-02-12','WhatsApp','Converted after analytics course discussion'),
(5,4,'2026-02-14','Phone','Converted after frontend demo'),
(8,6,'2026-02-16','In-person','Converted after security workshop');

-- ============================================================
-- PRACTICAL SQL QUERIES (10+ core queries)
-- ============================================================

-- Q1 SELECT + WHERE: active leads
SELECT lead_id, CONCAT(first_name,' ',last_name) AS student_name, source, lead_status
FROM student_leads WHERE lead_status IN ('New','Contacted','Interested');

-- Q2 DISTINCT + ORDER BY: inquiry sources
SELECT DISTINCT source FROM student_leads ORDER BY source;

-- Q3 INSERT: add a new lead (sample transaction-safe example)
INSERT INTO student_leads
(first_name,last_name,email,phone,source,interested_course_id,assigned_counselor_id,lead_status,city)
VALUES ('Nikhil','Rao','nikhil.rao@testmail.com','9100000099','Website',1,1,'New','Hyderabad');

-- Q4 UPDATE: change lead status
UPDATE student_leads SET lead_status='Contacted' WHERE lead_id=10;

-- Q5 DELETE: remove a duplicate/incorrect lead only if it has no dependent records
-- This demonstration targets the extra lead inserted in Q3.
DELETE FROM student_leads WHERE email='nikhil.rao@testmail.com';

-- Q6 Aggregate: total leads
SELECT COUNT(*) AS total_leads FROM student_leads;

-- Q7 GROUP BY + HAVING: sources with at least 2 leads
SELECT source, COUNT(*) AS lead_count
FROM student_leads GROUP BY source HAVING COUNT(*) >= 2 ORDER BY lead_count DESC;

-- Q8 String functions: normalize/display student names
SELECT CONCAT(UPPER(LEFT(first_name,1)), LOWER(SUBSTRING(first_name,2))) AS formatted_first_name,
       UPPER(city) AS city_name
FROM student_leads;

-- Q9 Date functions: monthly inquiries
SELECT DATE_FORMAT(inquiry_date,'%Y-%m') AS inquiry_month, COUNT(*) AS inquiries
FROM student_leads GROUP BY DATE_FORMAT(inquiry_date,'%Y-%m') ORDER BY inquiry_month;

-- Q10 CASE: classify lead age
SELECT lead_id, CONCAT(first_name,' ',last_name) AS student_name,
CASE
  WHEN DATEDIFF(CURDATE(), inquiry_date) <= 7 THEN 'Recent'
  WHEN DATEDIFF(CURDATE(), inquiry_date) <= 30 THEN 'Follow-up Due'
  ELSE 'Older Lead'
END AS lead_age_category
FROM student_leads;

-- Q11 JOIN: lead with course and counselor
SELECT l.lead_id, CONCAT(l.first_name,' ',l.last_name) AS student,
       c.course_name, CONCAT(co.first_name,' ',co.last_name) AS counselor
FROM student_leads l
JOIN courses c ON l.interested_course_id=c.course_id
LEFT JOIN counselors co ON l.assigned_counselor_id=co.counselor_id;

-- Q12 Subquery: leads interested in courses above average fee
SELECT lead_id, first_name, last_name, interested_course_id
FROM student_leads
WHERE interested_course_id IN (SELECT course_id FROM courses WHERE course_fee > (SELECT AVG(course_fee) FROM courses));

-- ============================================================
-- 10 PRACTICAL JOIN QUERIES
-- ============================================================

-- JOIN 1 INNER JOIN: leads and interested course
SELECT l.lead_id, l.first_name, c.course_name
FROM student_leads l INNER JOIN courses c ON l.interested_course_id=c.course_id;

-- JOIN 2 LEFT JOIN: all leads including leads without follow-ups
SELECT l.lead_id, l.first_name, f.followup_id, f.followup_date
FROM student_leads l LEFT JOIN follow_ups f ON l.lead_id=f.lead_id
ORDER BY l.lead_id;

-- JOIN 3 RIGHT JOIN: all courses, including courses with no leads
SELECT c.course_name, l.lead_id, l.first_name
FROM student_leads l RIGHT JOIN courses c ON l.interested_course_id=c.course_id
ORDER BY c.course_name;

-- JOIN 4 SELF JOIN: counselors hired before another counselor
SELECT c1.first_name AS earlier_hire, c2.first_name AS later_hire
FROM counselors c1 JOIN counselors c2
ON c1.hire_date < c2.hire_date
ORDER BY c1.hire_date, c2.hire_date;

-- JOIN 5 multiple-table: admissions, leads, enrollments, batches, courses
SELECT a.admission_id, CONCAT(l.first_name,' ',l.last_name) AS student,
       co.course_name, b.batch_name, e.agreed_fee
FROM admissions a
JOIN student_leads l ON a.lead_id=l.lead_id
JOIN student_enrollments e ON a.admission_id=e.admission_id
JOIN batches b ON e.batch_id=b.batch_id
JOIN courses co ON b.course_id=co.course_id;

-- JOIN 6: follow-up activity by counselor
SELECT co.first_name, co.last_name, COUNT(f.followup_id) AS total_followups
FROM counselors co LEFT JOIN follow_ups f ON co.counselor_id=f.counselor_id
GROUP BY co.counselor_id, co.first_name, co.last_name
ORDER BY total_followups DESC;

-- JOIN 7: payments by student
SELECT l.first_name, l.last_name, p.payment_date, p.amount, p.payment_status
FROM fee_payments p
JOIN student_enrollments e ON p.enrollment_id=e.enrollment_id
JOIN admissions a ON e.admission_id=a.admission_id
JOIN student_leads l ON a.lead_id=l.lead_id
ORDER BY l.last_name, p.payment_date;

-- JOIN 8: counselor conversion details
SELECT co.first_name, co.last_name, lc.conversion_date, l.first_name AS student
FROM lead_conversions lc
JOIN counselors co ON lc.counselor_id=co.counselor_id
JOIN student_leads l ON lc.lead_id=l.lead_id;

-- JOIN 9: course enrollment totals
SELECT c.course_name, COUNT(e.enrollment_id) AS enrolled_students
FROM courses c
LEFT JOIN batches b ON c.course_id=b.course_id
LEFT JOIN student_enrollments e ON b.batch_id=e.batch_id
GROUP BY c.course_id,c.course_name
ORDER BY enrolled_students DESC;

-- JOIN 10: total successful payment per enrollment
SELECT e.enrollment_id, l.first_name, e.agreed_fee,
       COALESCE(SUM(CASE WHEN p.payment_status='Successful' THEN p.amount ELSE 0 END),0) AS paid_amount
FROM student_enrollments e
JOIN admissions a ON e.admission_id=a.admission_id
JOIN student_leads l ON a.lead_id=l.lead_id
LEFT JOIN fee_payments p ON e.enrollment_id=p.enrollment_id
GROUP BY e.enrollment_id,l.first_name,e.agreed_fee;

-- ============================================================
-- 5 PRACTICAL SUBQUERIES
-- ============================================================

-- SUBQUERY 1: leads interested in courses costing more than average
SELECT lead_id, first_name, last_name
FROM student_leads
WHERE interested_course_id IN
 (SELECT course_id FROM courses WHERE course_fee > (SELECT AVG(course_fee) FROM courses));

-- SUBQUERY 2: counselors with more follow-ups than the average counselor
SELECT counselor_id, first_name, last_name
FROM counselors
WHERE counselor_id IN (
 SELECT counselor_id FROM follow_ups
 GROUP BY counselor_id
 HAVING COUNT(*) > (SELECT AVG(followup_count) FROM
   (SELECT COUNT(*) AS followup_count FROM follow_ups GROUP BY counselor_id) AS counselor_counts)
);

-- SUBQUERY 3: courses that have never received an enrollment
SELECT course_id, course_name FROM courses c
WHERE NOT EXISTS (
 SELECT 1 FROM batches b JOIN student_enrollments e ON b.batch_id=e.batch_id
 WHERE b.course_id=c.course_id
);

-- SUBQUERY 4: students whose successful payments exceed the average successful payment
SELECT DISTINCT l.lead_id,l.first_name,l.last_name
FROM student_leads l
JOIN admissions a ON l.lead_id=a.lead_id
JOIN student_enrollments e ON a.admission_id=e.admission_id
JOIN fee_payments p ON e.enrollment_id=p.enrollment_id
WHERE p.payment_status='Successful'
AND p.amount > (SELECT AVG(amount) FROM fee_payments WHERE payment_status='Successful');

-- SUBQUERY 5: second-highest course fee
SELECT MAX(course_fee) AS second_highest_course_fee
FROM courses
WHERE course_fee < (SELECT MAX(course_fee) FROM courses);

-- ============================================================
-- BUSINESS REPORTS (5)
-- ============================================================

-- REPORT 1: Daily inquiry report
SELECT inquiry_date, COUNT(*) AS total_inquiries,
       SUM(lead_status='Converted') AS converted_leads
FROM student_leads
GROUP BY inquiry_date ORDER BY inquiry_date;

-- REPORT 2: Counselor performance report
SELECT co.counselor_id, CONCAT(co.first_name,' ',co.last_name) AS counselor_name,
       COUNT(DISTINCT l.lead_id) AS assigned_leads,
       COUNT(DISTINCT lc.conversion_id) AS conversions,
       ROUND(100*COUNT(DISTINCT lc.conversion_id)/NULLIF(COUNT(DISTINCT l.lead_id),0),2) AS conversion_percentage
FROM counselors co
LEFT JOIN student_leads l ON co.counselor_id=l.assigned_counselor_id
LEFT JOIN lead_conversions lc ON co.counselor_id=lc.counselor_id AND lc.lead_id=l.lead_id
GROUP BY co.counselor_id,co.first_name,co.last_name
ORDER BY conversion_percentage DESC;

-- REPORT 3: Overall admission conversion percentage
SELECT COUNT(DISTINCT lc.lead_id) AS converted_leads,
       (SELECT COUNT(*) FROM student_leads) AS total_leads,
       ROUND(100*COUNT(DISTINCT lc.lead_id)/(SELECT COUNT(*) FROM student_leads),2) AS conversion_percentage
FROM lead_conversions lc;

-- REPORT 4: Pending fee report (successful payments reduce balance)
SELECT e.enrollment_id, CONCAT(l.first_name,' ',l.last_name) AS student_name,
       c.course_name, e.agreed_fee,
       COALESCE(SUM(CASE WHEN p.payment_status='Successful' THEN p.amount ELSE 0 END),0) AS amount_paid,
       e.agreed_fee-COALESCE(SUM(CASE WHEN p.payment_status='Successful' THEN p.amount ELSE 0 END),0) AS pending_amount
FROM student_enrollments e
JOIN admissions a ON e.admission_id=a.admission_id
JOIN student_leads l ON a.lead_id=l.lead_id
JOIN batches b ON e.batch_id=b.batch_id
JOIN courses c ON b.course_id=c.course_id
LEFT JOIN fee_payments p ON e.enrollment_id=p.enrollment_id
GROUP BY e.enrollment_id,l.first_name,l.last_name,c.course_name,e.agreed_fee
HAVING pending_amount > 0
ORDER BY pending_amount DESC;

-- REPORT 5: Course-wise student enrollment report
SELECT c.course_name, COUNT(e.enrollment_id) AS total_enrollments,
       COALESCE(SUM(e.agreed_fee),0) AS total_agreed_fee
FROM courses c
LEFT JOIN batches b ON c.course_id=b.course_id
LEFT JOIN student_enrollments e ON b.batch_id=e.batch_id
GROUP BY c.course_id,c.course_name
ORDER BY total_enrollments DESC,c.course_name;

-- ============================================================
-- VIEWS (minimum 2)
-- ============================================================

CREATE VIEW vw_lead_details AS
SELECT l.lead_id, CONCAT(l.first_name,' ',l.last_name) AS student_name,
       l.email,l.phone,l.inquiry_date,l.source,l.lead_status,
       c.course_name, CONCAT(co.first_name,' ',co.last_name) AS counselor_name
FROM student_leads l
JOIN courses c ON l.interested_course_id=c.course_id
LEFT JOIN counselors co ON l.assigned_counselor_id=co.counselor_id;

CREATE VIEW vw_student_fee_balance AS
SELECT e.enrollment_id, CONCAT(l.first_name,' ',l.last_name) AS student_name,
       c.course_name,e.agreed_fee,
       COALESCE(SUM(CASE WHEN p.payment_status='Successful' THEN p.amount ELSE 0 END),0) AS paid_amount,
       e.agreed_fee-COALESCE(SUM(CASE WHEN p.payment_status='Successful' THEN p.amount ELSE 0 END),0) AS balance_amount
FROM student_enrollments e
JOIN admissions a ON e.admission_id=a.admission_id
JOIN student_leads l ON a.lead_id=l.lead_id
JOIN batches b ON e.batch_id=b.batch_id
JOIN courses c ON b.course_id=c.course_id
LEFT JOIN fee_payments p ON e.enrollment_id=p.enrollment_id
GROUP BY e.enrollment_id,l.first_name,l.last_name,c.course_name,e.agreed_fee;

-- View usage
SELECT * FROM vw_lead_details;
SELECT * FROM vw_student_fee_balance WHERE balance_amount > 0;

-- ============================================================
-- TRANSACTIONS: COMMIT and ROLLBACK
-- ============================================================

-- COMMIT example: payment is saved permanently.
START TRANSACTION;
INSERT INTO fee_payments
(enrollment_id,payment_date,amount,payment_method,payment_status,transaction_reference)
VALUES (5,'2026-04-01',1000,'UPI','Successful','TXN-CRM-COMMIT-001');
COMMIT;

-- ROLLBACK example: test payment is cancelled and not saved.
START TRANSACTION;
INSERT INTO fee_payments
(enrollment_id,payment_date,amount,payment_method,payment_status,transaction_reference)
VALUES (5,'2026-04-02',500,'Cash','Successful','TXN-CRM-ROLLBACK-001');
ROLLBACK;

-- ============================================================
-- STORED PROCEDURES (additional practice)
-- ============================================================

DELIMITER //
CREATE PROCEDURE GetLeadsByStatus(IN p_status VARCHAR(20))
BEGIN
    SELECT lead_id,first_name,last_name,email,lead_status
    FROM student_leads
    WHERE lead_status=p_status
    ORDER BY inquiry_date DESC;
END //

CREATE PROCEDURE GetEnrollmentFeeSummary(IN p_enrollment_id INT)
BEGIN
    SELECT e.enrollment_id,e.agreed_fee,
           COALESCE(SUM(CASE WHEN p.payment_status='Successful' THEN p.amount ELSE 0 END),0) AS paid_amount,
           e.agreed_fee-COALESCE(SUM(CASE WHEN p.payment_status='Successful' THEN p.amount ELSE 0 END),0) AS pending_amount
    FROM student_enrollments e
    LEFT JOIN fee_payments p ON e.enrollment_id=p.enrollment_id
    WHERE e.enrollment_id=p_enrollment_id
    GROUP BY e.enrollment_id,e.agreed_fee;
END //
DELIMITER ;

-- Procedure calls
CALL GetLeadsByStatus('Interested');
CALL GetEnrollmentFeeSummary(1);

-- ============================================================
-- TRIGGER: prevent payment greater than outstanding balance
-- ============================================================

DELIMITER //
CREATE TRIGGER trg_validate_payment
BEFORE INSERT ON fee_payments
FOR EACH ROW
BEGIN
    DECLARE v_fee DECIMAL(10,2);
    DECLARE v_paid DECIMAL(10,2);
    SELECT agreed_fee INTO v_fee
    FROM student_enrollments WHERE enrollment_id=NEW.enrollment_id;
    SELECT COALESCE(SUM(amount),0) INTO v_paid
    FROM fee_payments
    WHERE enrollment_id=NEW.enrollment_id AND payment_status='Successful';
    IF NEW.payment_status='Successful' AND (v_paid + NEW.amount) > v_fee THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT='Payment exceeds the remaining enrollment fee';
    END IF;
END //
DELIMITER ;

-- ============================================================
-- INDEXES + PERFORMANCE CHECK
-- ============================================================

CREATE INDEX idx_leads_inquiry_date ON student_leads(inquiry_date);
CREATE INDEX idx_leads_status ON student_leads(lead_status);
CREATE INDEX idx_followups_lead_date ON follow_ups(lead_id,followup_date);
CREATE INDEX idx_payments_enrollment_status ON fee_payments(enrollment_id,payment_status);

-- Compare execution plans (run before/after index creation for demonstration)
EXPLAIN SELECT * FROM student_leads WHERE inquiry_date >= '2026-02-01';
EXPLAIN SELECT * FROM fee_payments WHERE enrollment_id=1 AND payment_status='Successful';

-- Useful validation checks
SELECT 'counselors' AS table_name,COUNT(*) AS records FROM counselors
UNION ALL SELECT 'courses',COUNT(*) FROM courses
UNION ALL SELECT 'batches',COUNT(*) FROM batches
UNION ALL SELECT 'student_leads',COUNT(*) FROM student_leads
UNION ALL SELECT 'follow_ups',COUNT(*) FROM follow_ups
UNION ALL SELECT 'admissions',COUNT(*) FROM admissions
UNION ALL SELECT 'student_enrollments',COUNT(*) FROM student_enrollments
UNION ALL SELECT 'fee_payments',COUNT(*) FROM fee_payments
UNION ALL SELECT 'lead_conversions',COUNT(*) FROM lead_conversions;
