CREATE DATABASE HR_Analytics;
USE HR_Analytics;

SELECT *  FROM dbo.HR_Employee_Attrition;

-- EMPLOYEE STATISTICS AND ATTRITION COUNT RATE
SELECT COUNT(EmployeeNumber) As Total_Employee,
COUNT(CASE WHEN attrition = 0 then 1 end) as Active_Employees,
COUNT(CASE WHEN attrition = 1 then 1 end) as Employee_left,
CAST(
    COUNT(CASE WHEN Attrition = 1 THEN 1 END) * 100.0
    / COUNT(*) 
AS DECIMAL(10,2)) AS Attrition_Rate
FROM dbo.HR_Employee_Attrition;

-- DEPARTMENT WISE ATTRITION
SELECT Department,COUNT(EmployeeNumber) As Total_Employee,
COUNT(CASE WHEN attrition = 1 then 1 end) as Employee_left,
CAST(
    COUNT(CASE WHEN Attrition = 1 THEN 1 END) * 100.0
    / COUNT(*) 
AS DECIMAL(10,2)) AS Attrition_Rate
FROM dbo.HR_Employee_Attrition
Group BY Department;


-- GENDER WISE ATTRITION
SELECT Gender,COUNT(EmployeeNumber) As Total_Employee,
COUNT(CASE WHEN attrition = 1 then 1 end) as Employee_left,
CAST(
    COUNT(CASE WHEN Attrition = 1 THEN 1 END) * 100.0
    / COUNT(*) 
AS DECIMAL(10,2)) AS Attrition_Rate
FROM dbo.HR_Employee_Attrition
Group BY Gender;

-- AGE WISE ATTRITION
SELECT CASE
    WHEN Age < 25 THEN 'Under 25'
    WHEN Age BETWEEN 25 AND 34 THEN '25-34'
    WHEN Age BETWEEN 35 AND 44 THEN '35-44'
    WHEN Age BETWEEN 45 AND 54 THEN '45-54'
    ELSE '55+'
END as Age_Group,
COUNT(EmployeeNumber) As Total_Employee,
COUNT(CASE WHEN attrition = 1 then 1 end) as Employee_left,
CAST(
    COUNT(CASE WHEN Attrition = 1 THEN 1 END) * 100.0
    / COUNT(*) 
AS DECIMAL(10,2)) AS Attrition_Rate
FROM dbo.HR_Employee_Attrition
Group BY CASE
    WHEN Age < 25 THEN 'Under 25'
    WHEN Age BETWEEN 25 AND 34 THEN '25-34'
    WHEN Age BETWEEN 35 AND 44 THEN '35-44'
    WHEN Age BETWEEN 45 AND 54 THEN '45-54'
    ELSE '55+'
END;

-- JOB ROLE ANALYSIS
SELECT JobRole,COUNT(EmployeeNumber) As Total_Employee,
COUNT(CASE WHEN attrition = 1 then 1 end) as Employee_left,
CAST(
    COUNT(CASE WHEN Attrition = 1 THEN 1 END) * 100.0
    / COUNT(*) 
AS DECIMAL(10,2)) AS Attrition_Rate
FROM dbo.HR_Employee_Attrition
Group BY JobRole;

-- SALARY ANALYSIS
SELECT CASE
    WHEN MonthlyIncome < 5000 THEN 'Low'
    WHEN MonthlyIncome BETWEEN 5000 AND 9999 THEN 'Medium'
    WHEN MonthlyIncome BETWEEN 10000 AND 15000 THEN 'High'
    ELSE 'Very High'
END AS Salary_Slab,
COUNT(EmployeeNumber) As Total_Employee,
COUNT(CASE WHEN attrition = 1 then 1 end) as Employee_left,
CAST(
    COUNT(CASE WHEN Attrition = 1 THEN 1 END) * 100.0
    / COUNT(*) 
AS DECIMAL(10,2)) AS Attrition_Rate
FROM dbo.HR_Employee_Attrition
Group BY CASE
    WHEN MonthlyIncome < 5000 THEN 'Low'
    WHEN MonthlyIncome BETWEEN 5000 AND 9999 THEN 'Medium'
    WHEN MonthlyIncome BETWEEN 10000 AND 15000 THEN 'High'
    ELSE 'Very High'
END 


-- OVERTIME ANALYSIS
SELECT CASE
    WHEN Overtime = 1 THEN 'Yes_Overtime'
    ELSE 'No_Overtime'
END AS Overtime,
COUNT(EmployeeNumber) As Total_Employee,
COUNT(CASE WHEN attrition = 1 then 1 end) as Employee_left,
CAST(
    COUNT(CASE WHEN Attrition = 1 THEN 1 END) * 100.0
    / COUNT(*) 
AS DECIMAL(10,2)) AS Attrition_Rate
FROM dbo.HR_Employee_Attrition
Group BY CASE
    WHEN Overtime = 1 THEN 'Yes_Overtime'
    ELSE 'No_Overtime'
END


-- EXPERIENCE ANALYSIS

SELECT CASE
    WHEN YearsAtCompany <= 2 THEN 'Fresher'
    WHEN YearsAtCompany BETWEEN 3 AND 5  THEN 'Early Career'
    WHEN YearsAtCompany BETWEEN 6 AND 10  THEN 'Mid Career'
    WHEN YearsAtCompany BETWEEN 11 AND 20  THEN 'Experienced'
    ELSE 'Senior'
END AS Experience_Group,
COUNT(EmployeeNumber) As Total_Employee,
COUNT(CASE WHEN attrition = 1 then 1 end) as Employee_left,
CAST(
    COUNT(CASE WHEN Attrition = 1 THEN 1 END) * 100.0
    / COUNT(*) 
AS DECIMAL(10,2)) AS Attrition_Rate
FROM dbo.HR_Employee_Attrition
Group BY CASE
    WHEN YearsAtCompany <= 2 THEN 'Fresher'
    WHEN YearsAtCompany BETWEEN 3 AND 5  THEN 'Early Career'
    WHEN YearsAtCompany BETWEEN 6 AND 10  THEN 'Mid Career'
    WHEN YearsAtCompany BETWEEN 11 AND 20  THEN 'Experienced'
    ELSE 'Senior'
END

-- JOB SATISFACTION ANALYSIS

SELECT CASE 
    WHEN JobSatisfaction = 1 THEN 'Low'
    WHEN JobSatisfaction = 2 THEN 'Medium'
    WHEN JobSatisfaction = 3 THEN 'High'
    ELSE 'Very High'
END AS Job_Satisfaction,
COUNT(EmployeeNumber) As Total_Employee,
COUNT(CASE WHEN attrition = 1 then 1 end) as Employee_left,
CAST(
    COUNT(CASE WHEN Attrition = 1 THEN 1 END) * 100.0
    / COUNT(*) 
AS DECIMAL(10,2)) AS Attrition_Rate
FROM dbo.HR_Employee_Attrition
Group BY  CASE 
    WHEN JobSatisfaction = 1 THEN 'Low'
    WHEN JobSatisfaction = 2 THEN 'Medium'
    WHEN JobSatisfaction = 3 THEN 'High'
    ELSE 'Very High'
END