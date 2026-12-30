
CREATE DATABASE IF NOT EXISTS projectDA;
USE projectDA;

DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    EmployeeNumber BIGINT,
    Attrition VARCHAR(10),
    BusinessTravel VARCHAR(50),
    AgeGroup VARCHAR(30),
    Department VARCHAR(100),
    EducationField VARCHAR(100),
    EmployeeCount INT,
    Gender VARCHAR(20),
    JobRole VARCHAR(100),
    MaritalStatus VARCHAR(30),
    OverTime VARCHAR(10),
    Age INT,
    DistanceFromHome INT,
    Education VARCHAR(50),
    EnvironmentSatisfaction INT,
    JobLevel INT,
    JobSatisfaction INT,
    MonthlyIncome DECIMAL(12,2),
    TotalWorkingYears INT,
    WorkLifeBalance INT,
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT
);


/* 1. Total employees in each department */
SELECT Department, COUNT(*) AS TotalEmployees
FROM employees
GROUP BY Department
ORDER BY TotalEmployees DESC;

/* 2. Average salary department-wise (MonthlyIncome is the salary field) */
SELECT Department, ROUND(AVG(MonthlyIncome), 2) AS AverageMonthlySalary
FROM employees
GROUP BY Department
ORDER BY AverageMonthlySalary DESC;

/* 3. Top 10 highest-paid employees */
SELECT EmployeeNumber, Department, JobRole, MonthlyIncome
FROM employees
ORDER BY MonthlyIncome DESC
LIMIT 10;

/* 4. Average years of experience by department */
SELECT Department, ROUND(AVG(TotalWorkingYears), 2) AS AverageExperienceYears
FROM employees
GROUP BY Department
ORDER BY AverageExperienceYears DESC;

/* 5. Highest performance rating — unavailable in supplied workbook */
SELECT 'Performance Rating column is not available in Company Data.xlsx' AS Information;

/* 6. Work mode count — unavailable; BusinessTravel is not a substitute */
SELECT 'Work Mode (Remote/Hybrid/Office) column is not available in Company Data.xlsx' AS Information;

/* 7. Departments with highest employee attrition */
SELECT
    Department,
    SUM(CASE WHEN LOWER(Attrition) = 'yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    COUNT(*) AS TotalEmployees,
    ROUND(
        100.0 * SUM(CASE WHEN LOWER(Attrition) = 'yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 2
    ) AS AttritionRatePercent
FROM employees
GROUP BY Department
ORDER BY AttritionRatePercent DESC;

/* 8. Rank employees by salary within each department (MySQL 8+) */
SELECT
    EmployeeNumber, Department, JobRole, MonthlyIncome,
    DENSE_RANK() OVER (
        PARTITION BY Department ORDER BY MonthlyIncome DESC
    ) AS SalaryRankWithinDepartment
FROM employees
ORDER BY Department, SalaryRankWithinDepartment;

/* 9. Employees earning above company average salary */
SELECT EmployeeNumber, Department, JobRole, MonthlyIncome
FROM employees
WHERE MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM employees)
ORDER BY MonthlyIncome DESC;

/* 10. Gender-wise employee distribution */
SELECT
    Gender,
    COUNT(*) AS EmployeeCount,
    ROUND(100.0 * COUNT(*) / NULLIF((SELECT COUNT(*) FROM employees), 0), 2) AS Percentage
FROM employees
GROUP BY Gender
ORDER BY EmployeeCount DESC;

/* Additional analysis: Education-wise average salary */
SELECT Education, ROUND(AVG(MonthlyIncome), 2) AS AverageMonthlySalary
FROM employees
GROUP BY Education
ORDER BY Education;

/* Additional analysis: Attrition counts */
SELECT Attrition, COUNT(*) AS EmployeeCount
FROM employees
GROUP BY Attrition;

/* Additional analysis: Salary and experience correlation inputs */
SELECT EmployeeNumber, Department, TotalWorkingYears, MonthlyIncome
FROM employees
ORDER BY TotalWorkingYears DESC;

/* Additional analysis: Promotion tenure proxy (not actual promotion history) */
SELECT Department, ROUND(AVG(YearsSinceLastPromotion), 2) AS AvgYearsSinceLastPromotion
FROM employees
GROUP BY Department
ORDER BY AvgYearsSinceLastPromotion;

/* Dataset audit: verify actual fields and record count */
SELECT COUNT(*) AS ImportedEmployeeRows FROM employees;
SHOW COLUMNS FROM employees;
