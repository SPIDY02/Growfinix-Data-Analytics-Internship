# Task 4: Data Analysis and Visualization Using Python (Student Performance Dataset)

**Internship:** Growfinix 15-Day Data Analytics Internship (Days 9–11)  
**Tech Stack:** Python, Pandas, NumPy, Matplotlib, Google Colab / Jupyter Notebook, Gemini / ChatGPT AI

## Objective
Load the raw Student Performance dataset in Python, clean and standardize it programmatically using **Pandas** and **NumPy**, compute statistical and category-wise summaries, and generate **Matplotlib** visualizations to compare departments, subjects, grades, and the relationship between attendance and academic performance.

## Files Included
- `task4_student_performance_analysis.ipynb` — Complete, self-contained Jupyter / Google Colab notebook (runs out-of-the-box with embedded outputs and inline Matplotlib charts).
- `task4_student_performance_analysis.py` — Standalone Python script reproducing the full cleaning, analysis, and chart export pipeline.
- `chart1_dept_avg_scores.png` — Grouped bar chart comparing Average Score and Pass Rate by Department.
- `chart2_subject_comparison.png` — Grouped bar chart comparing Math, Science, and English averages by Department.
- `chart3_attendance_vs_score.png` — Scatter plot with NumPy linear trendline and 75% attendance cutoff line.
- `chart4_grade_distribution.png` — Bar chart showing the cohort's Grade Distribution (`A+` through `F`).

## Key Analytical Findings
1. **Strong Attendance–Score Correlation:** NumPy correlation analysis reveals a very strong positive relationship between student attendance and average exam score (`r = 0.93`), clearly visible in the scatter plot trendline.
2. **Department Performance Gap:** Computer Science leads with an **87.2 average** and **100.0% pass rate**, while Mechanical trails at **69.1 average** and **50.0% pass rate**.
3. **Attendance Threshold Impact:** All **5 failing students** sit to the left of the 75% minimum attendance cutoff despite scoring above 40 in every subject.
4. **Grade Distribution:** **16 of 30 students (53.3%)** earned `A+` (6) or `A` (10), while `8` earned `B`, `1` earned `C`, and `5` earned `F`.

## How to Run
1. Upload `task4_student_performance_analysis.ipynb` to **Google Colab** (`colab.research.google.com`) and click **Runtime → Run all**.
2. Or run `python3 task4_student_performance_analysis.py` locally with Pandas, NumPy, and Matplotlib installed.

