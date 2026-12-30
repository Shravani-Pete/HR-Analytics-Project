# HR Analytics Project

End-to-End HR Analytics Project using **Excel**, **Python**, **SQL**, and **Power BI**.

This repository contains the original dataset, Jupyter Notebook for Python-based exploratory data analysis, SQL analysis script, and Power BI dashboard file (along with a dashboard preview screenshot).

---

## Project Overview

This project brings together four core data analytics tools to examine employee data across departments, job roles, demographics, compensation, experience, education, and attrition. It follows an end-to-end workflow from raw Excel data exploration to Python analysis, relational SQL querying, and interactive Power BI visualization.

## Objectives

- Explore and validate the structure, data types, missing values, and duplicate records of the employee dataset.
- Analyze workforce distribution by department, gender, age group, and education level.
- Examine compensation patterns (`Monthly Income`) across departments, education levels, job roles, and experience levels.
- Investigate employee attrition counts and rates across departments.
- Provide repeatable SQL queries (including window functions and subqueries) for HR reporting.
- Present interactive KPIs, filters, and visuals through a Power BI dashboard.

## Tools & Technologies Used

- **Microsoft Excel** — Original dataset storage (`Company_Data.xlsx`)
- **Python (Jupyter Notebook)** — Data inspection, cleaning checks, analysis, visualizations, and optional MySQL/PDF export (`pandas`, `matplotlib`, `seaborn`, `sqlalchemy`, `pymysql`)
- **SQL (MySQL 8+)** — Database schema creation, aggregations, subqueries, and window functions (`DENSE_RANK()`)
- **Microsoft Power BI** — Interactive HR Analytics Dashboard (`.pbix`)

---

## Repository Structure

```text
HR-Analytics-Project/
├── data/
│   └── Company_Data.xlsx
├── notebooks/
│   └── hr-checkpoint.ipynb
├── sql/
│   └── SQL_file_hr_analytic.sql
├── dashboard/
│   ├── Hr_Analytic_dashbroad.pbix
│   └── image.png
├── .gitignore
└── README.md
```

> **Note:** All original project files are preserved exactly as provided without modification.

---

## Dataset Description

- **File:** [`data/Company_Data.xlsx`](data/Company_Data.xlsx)
- **Worksheet:** `HR data`
- **Structure:** 1,470 employee record rows (rows 2–1471) and 24 columns (`A1:X1471`)

| # | Column Name |
| - | --- |
| 1 | `Employee Number` |
| 2 | `Attrition` |
| 3 | `Business Travel` |
| 4 | `Age Group` |
| 5 | `Department` |
| 6 | `Education Field` |
| 7 | `Employee Count` |
| 8 | `Gender` |
| 9 | `Job Role` |
| 10 | `Marital Status` |
| 11 | `Over Time` |
| 12 | `Age` |
| 13 | `Distance From Home` |
| 14 | `Education` |
| 15 | `Environment Satisfaction` |
| 16 | `Job Level` |
| 17 | `Job Satisfaction` |
| 18 | `Monthly Income` |
| 19 | `Total Working Years` |
| 20 | `Work Life Balance` |
| 21 | `Years At Company` |
| 22 | `Years In Current Role` |
| 23 | `Years Since Last Promotion` |
| 24 | `Years With Curr Manager` |

### Documented Dataset Limitations

Both the Python notebook and SQL script explicitly note that the following fields are **not** included in `Company_Data.xlsx`:
- `Performance Rating`
- `Work Mode` (Remote / Hybrid / Office) — `Business Travel` is not a substitute for work mode.

---

## Python Analysis

- **File:** [`notebooks/hr-checkpoint.ipynb`](notebooks/hr-checkpoint.ipynb)

The Jupyter Notebook includes step-by-step, beginner-friendly sections covering:

1. **Setup & Data Loading:** Importing libraries, loading `Company_Data.xlsx`, and inspecting shape, columns, and info.
2. **Data Quality Checks:** Checking missing values (with placeholder handling if missing values exist in another file), checking and removing duplicates, data types, statistical summary (`describe()`), and `Employee Number` uniqueness.
3. **Exploratory Analysis:**
   - Department-wise employee count and average monthly income
   - Top 10 highest-paid employees
   - Average years of experience (`TotalWorkingYears`) by department
   - Check for `PerformanceRating` column availability
   - Attrition counts and attrition rate by department
   - Employees earning above average monthly income
   - Gender-wise employee distribution (counts and percentages)
   - Education-wise average monthly income
   - Correlation check between `TotalWorkingYears` and `MonthlyIncome`
   - Documentation of the missing `Work Mode` column limitation
4. **Data Visualizations:**
   - Histograms: Salary distribution, Age distribution
   - Box plots: Salary, Experience
   - Count plots: Department, Gender, Education
   - Bar chart: Average salary by department
   - Scatter plot: Experience vs. salary
   - Correlation heatmap and pair plot (`Age`, `MonthlyIncome`, `TotalWorkingYears`, `YearsAtCompany`)
   - Note explaining why a work mode pie chart cannot be generated from this file
5. **Outputs & Optional Database Integration:**
   - Exports cleaned CSV, descriptive statistics, and summary files to `HR_Project_Output/`
   - Generates a business insights text file and a PDF report via `PdfPages`
   - Includes optional MySQL loading code using `sqlalchemy` and `pymysql` (configure your own local database credentials before running)

---

## SQL Analysis

- **File:** [`sql/SQL_file_hr_analytic.sql`](sql/SQL_file_hr_analytic.sql)

The SQL script defines the `projectDA` database and the `employees` table (matching the 24 columns of `Company_Data.xlsx`), followed by analytical and audit queries:

1. Total employees in each department
2. Average monthly salary (`MonthlyIncome`) by department
3. Top 10 highest-paid employees
4. Average years of experience (`TotalWorkingYears`) by department
5. Placeholder note for unavailable `Performance Rating` column
6. Placeholder note for unavailable `Work Mode (Remote/Hybrid/Office)` column
7. Departments with highest employee attrition (employees left, total employees, attrition rate %)
8. Salary ranking within each department using `DENSE_RANK()` (MySQL 8+)
9. Employees earning above the company average monthly salary
10. Gender-wise employee distribution (count and percentage)

**Additional queries included:**
- Education-wise average monthly salary
- Attrition counts
- Salary and experience correlation inputs (`TotalWorkingYears`, `MonthlyIncome`)
- Average `YearsSinceLastPromotion` by department
- Dataset audit (`COUNT(*)` and `SHOW COLUMNS FROM employees`)

---

## Power BI Dashboard

- **Dashboard File:** [`dashboard/Hr_Analytic_dashbroad.pbix`](dashboard/Hr_Analytic_dashbroad.pbix)
- **Preview Image:** [`dashboard/image.png`](dashboard/image.png)

![HR Analytics Dashboard Preview](dashboard/image.png)

> *Note: The preview screenshot above has specific slicer selections active (`Associates Degree` and `Non-Travel`), so the figures shown in the image reflect a filtered subset of the data rather than overall dataset totals.*

### Dashboard Components

- **KPI Cards:** Total Employees, Attrition Rate, Avg Monthly Pay, Average Experience, Highest Salary, Average Performance
- **Interactive Slicers:**
  - Education Level (`Associates Degree`, `Bachelor's Degree`, `Doctoral Degree`, `High School`, `Master's Degree`)
  - Gender (`Female`, `Male`)
  - Marital Status (`Divorced`, `Married`, `Single`)
  - Business Travel (`Non-Travel`, `Travel_Frequently`, `Travel_Rarely`)
  - `Clear all slicers` button
- **Visuals:**
  - Employees by Age Group & Gender
  - Salary Analysis
  - Department Performance
  - Average Performance Rating by Job Role
  - Work Mode Analysis
  - Education Analysis

---

## How to Use This Project

1. **Dataset:** Open `data/Company_Data.xlsx` in Microsoft Excel (or any spreadsheet viewer) to inspect the raw `HR data` worksheet.
2. **Python Notebook:** Open `notebooks/hr-checkpoint.ipynb` in Jupyter Notebook, JupyterLab, or VS Code to review the analysis steps. Update the input file path in the loading cell to point to `data/Company_Data.xlsx` if you choose to run it locally.
3. **SQL Script:** Open `sql/SQL_file_hr_analytic.sql` in MySQL Workbench (MySQL 8+ recommended for `DENSE_RANK()`), create the `projectDA` database and `employees` table, import the dataset, and run the queries.
4. **Power BI Dashboard:** Open `dashboard/Hr_Analytic_dashbroad.pbix` in **Microsoft Power BI Desktop** to explore the full interactive dashboard and clear or adjust slicers.

> **Disclaimer:** Analysis outputs and findings are not hardcoded in this README. Run the notebook/SQL queries or open the `.pbix` file in Power BI Desktop to view unfiltered results directly from the dataset.
