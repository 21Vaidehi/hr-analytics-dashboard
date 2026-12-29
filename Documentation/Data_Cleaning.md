# Data Cleaning – HR Analytics Project

## Dataset Overview
- Dataset: IBM HR Analytics Employee Attrition & Performance
- Total Records: 1,470 employees
- Original Columns: 35

## Data Cleaning Using Power Query

The following cleaning steps were performed:

1. Removed unnecessary columns:
   - EmployeeCount
   - Over18

2. Cleaned text columns using Trim and Clean to remove unwanted spaces and characters.

3. Checked EmployeeNumber for duplicate and missing values.

4. Checked column quality to identify errors and empty values.

5. Created four additional columns:
   - Age Group
   - SalaryBand
   - Tenure Group
   - OverTimeStatus

## Data Validation
- Final columns: 37
- Employee records: 1,470
- Column quality: 100% valid, 0% errors, 0% empty in the final check.

## Tool Used
- Microsoft Excel
- Power Query

## Purpose
The cleaned dataset was used for Excel dashboard creation and SQL-based employee attrition analysis.

## Dataset Note
This is a fictional sample dataset used for educational and analytical purposes. It does not represent actual IBM employee records.
