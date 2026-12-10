VARCHAR(10) NOT NULL,
    dept_id         VARCHAR(10) NOT NULL,
    enrollment_date DATE        NOT NULL,
    attendance_pct  INT         NOT NULL,
    math_score      INT         NOT NULL,
    science_score   INT  -- ============================================================================
-- Task 3: Database Analysis Using SQL (Student Performance Dataset)
-- Growfinix 15-Day Data Analytics Internship (Days 6-8)
-- Compatible with: MySQL 8+, MySQL Workbench, SQLite, DB Fiddle, SQLiteOnline
-- ============================================================================

-- 1. Create Relational Tables
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id   VARCHAR(10) PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    dept_head VARCHAR(60) NOT NULL,
    building  VARCHAR(20) NOT NULL
);

CREATE TABLE students (
    student_id      VARCHAR(10) PRIMARY KEY,
    student_name    VARCHAR(60) NOT NULL,
    gender        NOT NULL,
    english_score   INT         NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- 2. Insert Department Lookup Records
INSERT INTO departments (dept_id, dept_name, dept_head, building) VALUES
    ('CS', 'Computer Science', 'Dr. Ramesh Krishnan', 'Block A'),
    ('ECE', 'Electronics', 'Dr. Meenakshi Sundaram', 'Block B'),
    ('IT', 'Information Tech', 'Dr. Arvind Narayanan', 'Block C'),
    ('MECH', 'Mechanical', 'Dr. Suresh Babu', 'Block D');

-- 3. Insert Cleaned Student Performance Records (30 Students)
INSERT INTO students (student_id, student_name, gender, dept_id, enrollment_date, attendance_pct, math_score, science_score, english_score) VALUES
    ('STU001', 'Aarav Sharma', 'Male', 'CS', '2026-01-10', 92, 88, 84, 79),
    ('STU002', 'Priya Nair', 'Female', 'ECE', '2026-01-10', 86, 91, 89, 93),
    ('STU003', 'Rohan Verma', 'Male', 'MECH', '2026-01-11', 78, 82, 74, 71),
    ('STU004', 'Ananya Iyer', 'Female', 'CS', '2026-01-12', 95, 94, 92, 90),
    ('STU005', 'Karthik Menon', 'Male', 'IT', '2026-01-12', 81, 76, 80, 75),
    ('STU006', 'Sneha Patel', 'Female', 'CS', '2026-01-13', 89, 85, 82, 88),
    ('STU007', 'Vikram Rao', 'Male', 'MECH', '2026-01-14', 72, 100, 68, 65),
    ('STU008', 'Meera Krishnan', 'Female', 'ECE', '2026-01-14', 94, 90, 93, 91),
    ('STU009', 'Arjun Das', 'Male', 'IT', '2026-01-15', 83, 79, 82, 77),
    ('STU010', 'Divya Gupta', 'Female', 'CS', '2026-01-15', 91, 87, 85, 89),
    ('STU011', 'Siddharth Joshi', 'Male', 'MECH', '2026-01-16', 68, 58, 62, 60),
    ('STU012', 'Kavya Reddy', 'Female', 'CS', '2026-01-17', 96, 95, 94, 92),
    ('STU013', 'Nikhil Kumar', 'Male', 'ECE', '2026-01-17', 77, 72, 70, 68),
    ('STU014', 'Pooja Singh', 'Female', 'IT', '2026-01-18', 86, 82, 79, 84),
    ('STU015', 'Rahul Mehta', 'Male', 'CS', '2026-01-18', 88, 84, 86, 81),
    ('STU016', 'Ishita Bose', 'Female', 'ECE', '2026-01-19', 85, 74, 82, 78),
    ('STU017', 'Aditya Kulkarni', 'Male', 'MECH', '2026-01-19', 79, 69, 71, 67),
    ('STU018', 'Neha Agarwal', 'Female', 'CS', '2026-01-20', 93, 92, 88, 94),
    ('STU019', 'Varun Pillai', 'Male', 'IT', '2026-01-20', 74, 65, 67, 63),
    ('STU020', 'Tanvi Desai', 'Female', 'ECE', '2026-01-21', 90, 86, 89, 85),
    ('STU021', 'Manish Tiwari', 'Male', 'MECH', '2026-01-21', 64, 52, 55, 58),
    ('STU022', 'Shruti Bansal', 'Female', 'CS', '2026-01-22', 87, 81, 83, 80),
    ('STU023', 'Deepak Chawla', 'Male', 'IT', '2026-01-22', 80, 75, 73, 76),
    ('STU024', 'Ritika Malhotra', 'Female', 'ECE', '2026-01-23', 100, 88, 90, 87),
    ('STU025', 'Harsh Vardhan', 'Male', 'CS', '2026-01-23', 84, 78, 81, 79),
    ('STU026', 'Anjali Mishra', 'Female', 'MECH', '2026-01-24', 82, 77, 75, 80),
    ('STU027', 'Pranav Saxena', 'Male', 'CS', '2026-01-24', 91, 89, 91, 86),
    ('STU028', 'Swati Kapoor', 'Female', 'IT', '2026-01-25', 86, 82, 82, 85),
    ('STU029', 'Kunal Bhatia', 'Male', 'ECE', '2026-01-25', 71, 61, 59, 64),
    ('STU030', 'Simran Kaur', 'Female', 'CS', '2026-01-26', 95, 93, 95, 91);

-- Query 1: Top 5 Students by Average Exam Score (SELECT, ORDER BY, LIMIT)
SELECT
    s.student_id,
    s.student_name,
    d.dept_name,
    (s.math_score + s.science_score + s.english_score) AS total_score,
    ROUND((s.math_score + s.science_score + s.english_score) / 3.0, 1) AS avg_score
FROM students s
INNER JOIN departments d ON s.dept_id = d.dept_id
ORDER BY avg_score DESC, s.attendance_pct DESC
LIMIT 5;

-- Query 2: At-Risk Students Below 75% Attendance (WHERE, ORDER BY)
SELECT
    s.student_id,
    s.student_name,
    d.dept_name,
    s.attendance_pct,
    ROUND((s.math_score + s.science_score + s.english_score) / 3.0, 1) AS avg_score
FROM students s
INNER JOIN departments d ON s.dept_id = d.dept_id
WHERE s.attendance_pct < 75
ORDER BY s.attendance_pct ASC;

-- Query 3: Department-Wise Performance Summary (INNER JOIN, GROUP BY, Aggregates)
SELECT
    d.dept_name,
    COUNT(s.student_id) AS student_count,
    ROUND(AVG(s.attendance_pct), 1) AS avg_attendance,
    ROUND(AVG(s.math_score), 1) AS avg_math,
    ROUND(AVG(s.science_score), 1) AS avg_science,
    ROUND(AVG(s.english_score), 1) AS avg_english,
    ROUND(AVG((s.math_score + s.science_score + s.english_score) / 3.0), 1) AS overall_avg
FROM departments d
INNER JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY overall_avg DESC;

-- Query 4: Pass Rate by Department Using CASE WHEN (JOIN, GROUP BY, Aggregates)
SELECT
    d.dept_name,
    COUNT(*) AS total_students,
    SUM(CASE WHEN s.math_score >= 40 AND s.science_score >= 40
              AND s.english_score >= 40 AND s.attendance_pct >= 75
             THEN 1 ELSE 0 END) AS pass_count,
    ROUND(100.0 * SUM(CASE WHEN s.math_score >= 40 AND s.science_score >= 40
                            AND s.english_score >= 40 AND s.attendance_pct >= 75
                           THEN 1 ELSE 0 END) / COUNT(*), 1) AS pass_rate_pct
FROM departments d
INNER JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY pass_rate_pct DESC;

-- Query 5: High-Performing Departments with Avg Score >= 80 (JOIN, GROUP BY, HAVING)
SELECT
    d.dept_name,
    d.dept_head,
    d.building,
    COUNT(s.student_id) AS students,
    ROUND(AVG((s.math_score + s.science_score + s.english_score) / 3.0), 1) AS dept_avg
FROM departments d
INNER JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id, d.dept_name, d.dept_head, d.building
HAVING AVG((s.math_score + s.science_score + s.english_score) / 3.0) >= 80
ORDER BY dept_avg DESC;

-- Query 6: Gender-Wise Performance Comparison (GROUP BY, Aggregates)
SELECT
    gender,
    COUNT(*) AS student_count,
    ROUND(AVG(attendance_pct), 1) AS avg_attendance,
    ROUND(AVG((math_score + science_score + english_score) / 3.0), 1) AS avg_score,
    SUM(CASE WHEN attendance_pct >= 75 AND math_score >= 40
              AND science_score >= 40 AND english_score >= 40
             THEN 1 ELSE 0 END) AS passed_students
FROM students
GROUP BY gender
ORDER BY avg_score DESC;

-- Query 7: Grade Distribution Across All 30 Students (CASE WHEN, GROUP BY)
SELECT
    CASE
        WHEN attendance_pct < 75 OR math_score < 40 OR science_score < 40 OR english_score < 40 THEN 'F'
        WHEN (math_score + science_score + english_score) / 3.0 >= 90 THEN 'A+'
        WHEN (math_score + science_score + english_score) / 3.0 >= 80 THEN 'A'
        WHEN (math_score + science_score + english_score) / 3.0 >= 70 THEN 'B'
        WHEN (math_score + science_score + english_score) / 3.0 >= 60 THEN 'C'
        ELSE 'D'
    END AS grade,
    COUNT(*) AS student_count
FROM students
GROUP BY grade
ORDER BY student_count DESC;

-- Query 8: Students Scoring Above Their Own Department Average (JOIN + Subquery)
SELECT
    s.student_id,
    s.student_name,
    d.dept_name,
    ROUND((s.math_score + s.science_score + s.english_score) / 3.0, 1) AS student_avg,
    dept_stats.dept_avg
FROM students s
INNER JOIN departments d ON s.dept_id = d.dept_id
INNER JOIN (
    SELECT
        dept_id,
        ROUND(AVG((math_score + science_score + english_score) / 3.0), 1) AS dept_avg
    FROM students
    GROUP BY dept_id
) dept_stats ON s.dept_id = dept_stats.dept_id
WHERE (s.math_score + s.science_score + s.english_score) / 3.0 > dept_stats.dept_avg
ORDER BY d.dept_name, student_avg DESC;