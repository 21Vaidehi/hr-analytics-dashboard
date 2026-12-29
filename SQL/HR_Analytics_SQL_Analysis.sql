create DATABASE hr_analytics;
USE hr_analytics;
USE hr_analytics;

DESCRIBE hr_employee_attrition_01;
USE hr_analytics;

SHOW TABLES;
SELECT TABLE_SCHEMA, TABLE_NAME
FROM information_schema.tables
WHERE TABLE_SCHEMA = 'hr_analytics';
USE hr_analytics;

DESCRIBE `_hr_employee_attrition_01`;
SELECT * FROM hr_analytics._hr_employee_attrition_01 LIMIT 10;
SELECT COUNT(*) AS Total_Employees
FROM hr_analytics.`_hr_employee_attrition_01`;
ALTER TABLE hr_analytics.`_hr_employee_attrition_01`
MODIFY COLUMN MaritalStatus VARCHAR(20);
DESCRIBE hr_analytics.`_hr_employee_attrition_01`;
DESCRIBE hr_analytics.`_hr_employee_attrition_01`;
ALTER TABLE hr_analytics.`_hr_employee_attrition_01`
CHANGE COLUMN `﻿Age` Age INT;
DESCRIBE hr_analytics.`_hr_employee_attrition_01`;
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';
TRUNCATE TABLE hr_analytics.`_hr_employee_attrition_01`	
SHOW VARIABLES LIKE 'secure_file_priv';
SHOW VARIABLES LIKE 'secure_file_priv';
LOAD DATA LOCAL INFILE 'D:/hr_dashboard/_HR_Employee_Attrition_01.csv'
INTO TABLE hr_analytics.`_hr_employee_attrition_01`
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
SELECT COUNT(*) AS Total_Employees
FROM hr_analytics.`_hr_employee_attrition_01`;
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
SELECT COUNT(*) AS Total_Employees
FROM hr_analytics.`_hr_employee_attrition_01`;
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT EmployeeNumber) AS Unique_Employees
FROM hr_analytics.`_hr_employee_attrition_01`;
SELECT
    EmployeeNumber,
    COUNT(*) AS Duplicate_Count
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1
LIMIT 10;
TRUNCATE TABLE hr_analytics.`_hr_employee_attrition_01`;
LOAD DATA LOCAL INFILE 'D:/hr_dashboard/_HR_Employee_Attrition_01.csv'
INTO TABLE hr_analytics.`_hr_employee_attrition_01`
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS Total_Employees
FROM hr_analytics.`_hr_employee_attrition_01`;

SELECT *
FROM hr_analytics.`_hr_employee_attrition_01`
LIMIT 10;

SELECT
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    SUM(CASE WHEN Attrition = 'No' THEN 1 ELSE 0 END) AS Active_Employees,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`;

SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY Department
ORDER BY Attrition_Rate DESC;

SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY Department
ORDER BY Attrition_Rate DESC;

SELECT
    JobRole,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;

SELECT
    `Age Group`,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY `Age Group`
ORDER BY Attrition_Rate DESC;

SELECT
    SalaryBand,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY SalaryBand
ORDER BY Attrition_Rate DESC;

SELECT
    `Tenure Group`,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY `Tenure Group`
ORDER BY Attrition_Rate DESC;

SELECT
    OverTimeStatus,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY OverTimeStatus
ORDER BY Attrition_Rate DESC;

SELECT
    Gender,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY Gender
ORDER BY Attrition_Rate DESC;

SELECT
    MaritalStatus,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_analytics.`_hr_employee_attrition_01`
GROUP BY MaritalStatus
ORDER BY Attrition_Rate DESC;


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
