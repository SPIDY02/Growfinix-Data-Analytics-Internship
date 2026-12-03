Task 1: Data Collection and Data Cleaning (Student Performance Dataset)
​Internship: Growfinix 15-Day Data Analytics Internship (Days 1–3)
Tech Stack: Microsoft Excel, CSV Dataset, Gemini / ChatGPT AI
​Objective
​Collect a sample Student Performance dataset containing common real-world data quality issues, diagnose those issues using Excel and AI assistance, and produce a clean, standardized, analysis-ready workbook.
​Files Included
​task1_raw_student_performance.csv — Raw dataset (34 rows) containing intentional duplicates, missing values, inconsistent formats, and out-of-range values.
​task1_student_performance_cleaned.xlsx — Complete Excel workbook with three sheets:
​1. Data Quality Summary: Live KPI cards, Cleaning Audit Log, and a Before vs. After comparison chart.
​2. Raw Data: Original messy records with color-coded highlights on every flagged issue.
​3. Cleaned Data: 30 standardized student records sorted by Student_ID, with automated Excel formulas (SUM, AVERAGE, IF, AND) for Total Score, Average Score, Pass/Fail Result, and Grade.
​Data Quality Issues Identified & Cleaned
​1. Duplicate Records (4 rows): Identified repeated entries (STU004, STU011, STU019, STU025) and removed them using Excel's Data → Remove Duplicates on Student_ID.
​2. Missing Values (5 cells): Filtered blank cells in Attendance_Pct, Math_Score, Science_Score, and English_Score, then imputed them with the column median (Attendance: 86%, Math: 82, Science: 82, English: 80) to avoid distortion from outliers.
​3. Invalid / Out-of-Range Entries (3 cells):
​STU007: Math_Score = 108 → capped at 100.
​STU016: Science_Score = -12 → replaced with subject median (82).
​STU024: Attendance_Pct = 115 → capped at 100%.
​4. Inconsistent Text & Formatting:
​Cleaned extra spaces and capitalization in Student_Name using TRIM() and PROPER().
​Standardized Gender (M, male, F, female) to Male / Female.
​Standardized Department abbreviations (cs, Comp Sci, ece, mech, IT) to Computer Science, Electronics, Mechanical, and Information Tech.
​5. Inconsistent Date Formats: Converted mixed date formats (DD/MM/YYYY, Mon DD, YYYY, YYYY-MM-DD) into ISO format (YYYY-MM-DD).
​How AI Helped
​Diagnosed which cleaning rules were safest (e.g., median vs. mean imputation for skewed exam scores).
​Suggested Excel formulas (TRIM, PROPER, MEDIAN, IF, AND) and data validation boundaries (0–100) to prevent future entry errors.
​How to Reproduce
​1. Open task1_raw_student_performance.csv in Microsoft Excel.
​2. Review the highlighted issues in the Raw Data tab of task1_student_performance_cleaned.xlsx.
​3. Inspect the formulas and filters in the Cleaned Data tab and the automated audit metrics in Data Quality Summary.
