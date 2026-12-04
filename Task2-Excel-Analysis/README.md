# Task 2: Data Analysis Using Excel Formulas, Pivot Summaries & Charts

**Internship:** Growfinix 15-Day Data Analytics Internship  
**Tech Stack:** Microsoft Excel, Excel Formulas, Pivot Summaries, Charts, Gemini / ChatGPT AI

## Objective
Analyze the cleaned 30-student performance dataset from Task 1 using Excel formulas (`SUM`, `AVERAGE`, `COUNTIF`, `COUNTIFS`, `AVERAGEIF`, `IF`, `AND`), category-wise Pivot-style summaries, and comparison charts to uncover academic performance trends and attendance drivers.

## Files Included
- `task2_student_performance_analysis.xlsx` — Multi-sheet Excel analysis workbook containing:
  1. **Analysis & Charts**: Top-level KPI cards (Total Students, Class Average, Pass Rate, Top Performers), Subject-Wise Performance table (`SUM`, `AVERAGE`, `MAX`, `MIN`, `COUNTIF`), and two embedded charts (*Average Score by Department* and *Student Count by Grade*).
  2. **Pivot Summaries**: Dynamic category-wise breakdown tables by **Department**, **Gender**, and **Grade Distribution** using `COUNTIF`, `COUNTIFS`, and `AVERAGEIF`, paired with AI-assisted insights.
  3. **Cleaned Data**: All 30 standardized student records with automated `Total_Score`, `Average_Score`, `Result`, `Grade`, and `Performance_Tier` formulas.

## Key Formulas Used
- `=SUM(G5:I5)` and `=AVERAGE(G5:I5)` — Student total and average exam scores.
- `=IF(AND(G5>=40,H5>=40,I5>=40,F5>=0.75),"Pass","Fail")` — Pass/Fail evaluation combining minimum exam marks and 75% attendance rule.
- `=COUNTIF(...)` & `=COUNTIFS(...)` — Counting students by Department, Gender, Grade, and Pass status.
- `=AVERAGEIF(...)` — Comparing average attendance and scores across departments and genders.

## Key Findings
1. **Top Performing Department:** Computer Science leads with a **100% pass rate** and the highest average score (**87.2**).
2. **At-Risk Department:** Mechanical has the lowest pass rate (**50.0%**) and lowest average attendance (**73.8%**).
3. **Attendance Is the Main Fail Driver:** All 5 failing students scored above 40 in every subject but missed the **75% attendance requirement**.
4. **High Achievers:** Over half of the cohort (**16 of 30 students**) achieved an **A+ or A** grade.

## How AI Helped
- Suggested `AVERAGEIF` and `COUNTIFS` structures to build portable Pivot-style summaries that update automatically.
- Helped interpret the link between attendance thresholds and pass rates across departments.
