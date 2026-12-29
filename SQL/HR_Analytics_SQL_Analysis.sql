-- ============================================
-- HR ANALYTICS PROJECT
-- Tool: MySQL
-- Dataset: IBM HR Employee Attrition
-- Total Employees: 1470
-- Total Columns: 37
-- Objective: Analyze employee attrition patterns
-- ============================================

USE hr_analytics;


-- 1. OVERALL EMPLOYEE ATTRITION
SELECT
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    SUM(CASE WHEN Attrition = 'No' THEN 1 ELSE 0 END) AS Active_Employees,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`;


-- 2. ATTRITION BY DEPARTMENT
SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY Department
ORDER BY Attrition_Rate DESC;


-- 3. ATTRITION BY JOB ROLE
SELECT
    JobRole,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;


-- 4. ATTRITION BY AGE GROUP
SELECT
    `Age Group`,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY `Age Group`
ORDER BY Attrition_Rate DESC;


-- 5. ATTRITION BY SALARY BAND
SELECT
    SalaryBand,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY SalaryBand
ORDER BY Attrition_Rate DESC;


-- 6. ATTRITION BY COMPANY TENURE
SELECT
    `Tenure Group`,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY `Tenure Group`
ORDER BY Attrition_Rate DESC;


-- 7. ATTRITION BY OVERTIME STATUS
SELECT
    OverTimeStatus,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY OverTimeStatus
ORDER BY Attrition_Rate DESC;


-- 8. ATTRITION BY GENDER
SELECT
    Gender,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY Gender
ORDER BY Attrition_Rate DESC;


-- 9. ATTRITION BY MARITAL STATUS
SELECT
    MaritalStatus,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY MaritalStatus
ORDER BY Attrition_Rate DESC;
