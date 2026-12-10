# Task 3: Database Analysis Using SQL (Student Performance Database)

**Internship:** Growfinix 15-Day Data Analytics Internship (Days 6–8)  
**Tech Stack:** SQL, MySQL / SQLite, Relational Database Design, Gemini / ChatGPT AI

## Objective
Import the cleaned 30-student performance dataset into a normalized relational database (`departments` and `students`) and write SQL queries using `SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`, aggregate functions (`COUNT`, `SUM`, `AVG`), `CASE WHEN`, subqueries, and `INNER JOIN` operations to answer academic performance questions.

## Files Included
- `task3_student_performance.sql` — Complete runnable SQL script containing schema creation (`CREATE TABLE` with Primary & Foreign Keys), sample data inserts (4 departments + 30 students), and 8 analytical queries.
- `task3_sql_query_outputs.txt` — Verified output tables for all 8 SQL queries.

## Database Schema
1. **`departments`** (`dept_id` PK, `dept_name`, `dept_head`, `building`) — 4 academic departments.
2. **`students`** (`student_id` PK, `student_name`, `gender`, `dept_id` FK, `enrollment_date`, `attendance_pct`, `math_score`, `science_score`, `english_score`) — 30 cleaned student records linked to `departments`.

## SQL Queries Covered
1. **Top 5 Students (`SELECT`, `INNER JOIN`, `ORDER BY`, `LIMIT`)** — Ranks top scorers led by Kavya Reddy (`93.7`), Simran Kaur (`93.0`), and Ananya Iyer (`92.0`).
2. **At-Risk Students (`WHERE`, `ORDER BY`)** — Flags all 5 students with attendance below 75% (who fail the attendance rule despite passing exam scores).
3. **Department Performance Summary (`INNER JOIN`, `GROUP BY`, `AVG`, `COUNT`)** — Compares average attendance and subject scores across all 4 departments.
4. **Department Pass Rates (`CASE WHEN`, `SUM`, `GROUP BY`)** — Confirms Computer Science leads at **100.0%**, followed by Electronics (**85.7%**), Information Tech (**83.3%**), and Mechanical (**50.0%**).
5. **High-Performing Departments (`HAVING`)** — Filters departments averaging `>= 80` (**Computer Science: 87.2** and **Electronics: 81.0**) with their department heads and buildings.
6. **Gender-Wise Breakdown (`GROUP BY`, `AVG`)** — Compares attendance and average scores across Female (`86.7`) and Male (`73.3`) cohorts.
7. **Grade Distribution (`CASE WHEN`, `GROUP BY`)** — Summarizes grade counts (`A+: 6`, `A: 10`, `B: 8`, `C: 1`, `F: 5`).
8. **Above-Department-Average Students (`JOIN` + Subquery)** — Identifies all 16 students outperforming their own department's average.

## How AI Helped
- Helped design the two-table relational schema (`departments` + `students`) with a Foreign Key for realistic `JOIN` practice.
- Verified `CASE WHEN` pass-rate logic and subquery structure for MySQL/SQLite compatibility.
