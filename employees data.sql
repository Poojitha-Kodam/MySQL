-- ===========================================================
-- DATABASE & TABLE SETUP
-- ===========================================================
CREATE DATABASE IF NOT EXISTS real_emps;
USE real_emps;

DROP TABLE IF EXISTS employees_real;

CREATE TABLE employees_real (
    EmployeeID VARCHAR(20),
    FirstName VARCHAR(100),
    LastName VARCHAR(100),
    Gender VARCHAR(100),
    DateOfBirth DATE,
    Email VARCHAR(100),
    PhoneNumber VARCHAR(20),
    Department VARCHAR(100),
    JobTitle VARCHAR(100),
    JoiningDate DATE,
    Salary INT,
    City VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100),
    PerformanceScore VARCHAR(100)
);

-- ===========================================================
-- BASIC QUERIES (1–10)
-- ===========================================================
-- 1. Retrieve all employee details
SELECT * FROM employees_real;

-- 2. Display first 10 employees
SELECT * FROM employees_real LIMIT 10;

-- 3. EmployeeID, FirstName, LastName of all employees
SELECT EmployeeID, FirstName, LastName FROM employees_real;

-- 4. Unique list of departments
SELECT DISTINCT Department FROM employees_real;

-- 5. Employees in IT department
SELECT * FROM employees_real WHERE Department = 'IT';

-- 6. Employees with salary > 80,000
SELECT * FROM employees_real WHERE Salary > 80000;

-- 7. Employees whose first name starts with ‘A’
SELECT * FROM employees_real WHERE FirstName LIKE 'A%';

-- 8. Employees from New York
SELECT * FROM employees_real WHERE City = 'New York';

-- 9. Total employees in the company
SELECT COUNT(EmployeeID) FROM employees_real;

-- 10. Employees who joined after 1st Jan 2020
SELECT * FROM employees_real WHERE JoiningDate > '2020-01-01';


-- ===========================================================
-- INTERMEDIATE QUERIES (11–25)
-- ===========================================================
-- 11. Finance employees earning more than 60,000
SELECT * FROM employees_real
WHERE Department = 'Finance' AND Salary > 60000;

-- 12. Maximum salary
SELECT MAX(Salary) AS MaxSalary FROM employees_real;

-- 13. Minimum salary
SELECT MIN(Salary) AS MinSalary FROM employees_real;

-- 14. Average salary
SELECT AVG(Salary) AS AvgSalary FROM employees_real;

-- 15. Employees per department
SELECT Department, COUNT(EmployeeID) AS EmpCount
FROM employees_real
GROUP BY Department;

-- 16. Employees ordered by joining date (latest first)
SELECT * FROM employees_real ORDER BY JoiningDate DESC;

-- 17. Employees with “Excellent” performance
SELECT * FROM employees_real WHERE PerformanceScore = 'Excellent';

-- 18. Top 5 highest-paid employees
SELECT * FROM employees_real ORDER BY Salary DESC LIMIT 5;

-- 19. Employees whose last name ends with ‘n’
SELECT * FROM employees_real WHERE LastName LIKE '%n';

-- 20. Employees who joined between 2018 and 2022
SELECT * FROM employees_real
WHERE JoiningDate BETWEEN '2018-01-01' AND '2022-12-31';

-- 21. Employees with NULL phone numbers
SELECT * FROM employees_real WHERE PhoneNumber IS NULL;

-- 22. Employees with salary between 50,000 and 90,000
SELECT * FROM employees_real WHERE Salary BETWEEN 50000 AND 90000;

-- 23. Cities with more than 10 employees
SELECT City, COUNT(EmployeeID) AS EmpCount
FROM employees_real
GROUP BY City
HAVING EmpCount > 10;

-- 24. Employees from HR or Marketing
SELECT * FROM employees_real
WHERE Department IN ('HR', 'Marketing');

-- 25. Employees by performance score
SELECT PerformanceScore, COUNT(EmployeeID) AS EmpCount
FROM employees_real
GROUP BY PerformanceScore;


-- ===========================================================
-- ADVANCED QUERIES (26–40)
-- ===========================================================
-- 26. Second-highest salary
SELECT MAX(Salary) AS SecondHighest
FROM employees_real
WHERE Salary < (SELECT MAX(Salary) FROM employees_real);

-- 27. Employees with duplicate last names
SELECT * FROM employees_real
WHERE LastName IN (
    SELECT LastName FROM employees_real
    GROUP BY LastName HAVING COUNT(*) > 1
);

-- 28. Top 3 departments by average salary
SELECT Department, AVG(Salary) AS AvgSalary
FROM employees_real
GROUP BY Department
ORDER BY AvgSalary DESC
LIMIT 3;

-- 29. Employees excluding “Poor” performers
SELECT * FROM employees_real WHERE PerformanceScore <> 'Poor';

-- 30. Employees with “an” in first name
SELECT * FROM employees_real WHERE FirstName LIKE '%an%';

-- 31. Employees with same city & department
SELECT * FROM employees_real
WHERE (City, Department) IN (
    SELECT City, Department FROM employees_real
    GROUP BY City, Department HAVING COUNT(*) > 1
);

-- 32. Department with maximum employees
SELECT Department, COUNT(EmployeeID) AS EmpCount
FROM employees_real
GROUP BY Department
ORDER BY EmpCount DESC
LIMIT 1;

-- 33. Employees whose joining month = birth month
SELECT * FROM employees_real
WHERE MONTH(DateOfBirth) = MONTH(JoiningDate);

-- 34. Salary range (max - min)
SELECT (MAX(Salary) - MIN(Salary)) AS SalaryRange FROM employees_real;

-- 35. Employees with salary above company average
SELECT * FROM employees_real
WHERE Salary > (SELECT AVG(Salary) FROM employees_real);

-- 36. Employees joined in last 3 years
SELECT * FROM employees_real
WHERE JoiningDate >= CURDATE() - INTERVAL 3 YEAR;

-- 37. Dept-wise max & min salaries
SELECT Department, MAX(Salary) AS MaxSal, MIN(Salary) AS MinSal
FROM employees_real
GROUP BY Department;

-- 38. Employees with phone ending “00”
SELECT * FROM employees_real WHERE PhoneNumber LIKE '%00';

-- 39. Top 5 oldest employees
SELECT * FROM employees_real
ORDER BY DateOfBirth ASC
LIMIT 5;

-- 40. Employees count by state
SELECT State, COUNT(EmployeeID) AS EmpCount
FROM employees_real
GROUP BY State
ORDER BY EmpCount DESC;


-- ===========================================================
-- VIEWS FOR POWER BI
-- ===========================================================
CREATE OR REPLACE VIEW view_total_employees AS
SELECT COUNT(EmployeeID) AS TotalEmployees FROM employees_real;

CREATE OR REPLACE VIEW view_avg_salary AS
SELECT ROUND(AVG(Salary),2) AS AvgSalary FROM employees_real;

CREATE OR REPLACE VIEW view_employees_by_department AS
SELECT Department, COUNT(EmployeeID) AS TotalEmployees
FROM employees_real
GROUP BY Department;

CREATE OR REPLACE VIEW view_gender_distribution AS
SELECT Gender, COUNT(EmployeeID) AS GenderCount
FROM employees_real
GROUP BY Gender;

CREATE OR REPLACE VIEW view_top_5_paid AS
SELECT * FROM employees_real
ORDER BY Salary DESC
LIMIT 5;

CREATE OR REPLACE VIEW view_performance_by_department AS
SELECT Department, PerformanceScore, COUNT(*) AS EmpCount
FROM employees_real
GROUP BY Department, PerformanceScore;

CREATE OR REPLACE VIEW view_joining_trends_by_year AS
SELECT YEAR(JoiningDate) AS JoinYear, 
COUNT(*) AS NumEmployees, 
SUM(COUNT(*)) OVER (ORDER BY YEAR(JoiningDate)) AS CumulativeHeadcount
FROM employees_real
GROUP BY YEAR(JoiningDate)
ORDER BY JoinYear;

CREATE OR REPLACE VIEW view_avg_salary_by_department AS
SELECT Department, ROUND(AVG(Salary),2) AS AvgSalary
FROM employees_real
GROUP BY Department;

CREATE OR REPLACE VIEW view_gender_salary_gap AS
SELECT Gender, COUNT(*) AS EmployeeCount, ROUND(AVG(Salary),2) AS AvgSalary
FROM employees_real
GROUP BY Gender;

CREATE OR REPLACE VIEW view_salary_bands AS
SELECT CASE 
        WHEN Salary < 50000 THEN 'Low'
        WHEN Salary BETWEEN 50000 AND 100000 THEN 'Mid'
        ELSE 'High'
       END AS SalaryBand,
       COUNT(*) AS EmployeeCount
FROM employees_real
GROUP BY SalaryBand;

CREATE OR REPLACE VIEW view_joining_trend_yoy_change AS
SELECT JoinYear, NumEmployees,
       LAG(NumEmployees) OVER (ORDER BY JoinYear) AS PrevYearCount,
       ROUND(((NumEmployees - LAG(NumEmployees) OVER (ORDER BY JoinYear)) /
              LAG(NumEmployees) OVER (ORDER BY JoinYear)) * 100, 2) AS YoYChangePct
FROM (
    SELECT YEAR(JoiningDate) AS JoinYear, COUNT(*) AS NumEmployees
    FROM employees_real
    GROUP BY YEAR(JoiningDate)
) AS trends;

CREATE OR REPLACE VIEW view_top_performing_departments AS
SELECT Department, COUNT(*) AS ExcellentCount
FROM employees_real
WHERE PerformanceScore = 'Excellent'
GROUP BY Department
ORDER BY ExcellentCount DESC;

CREATE OR REPLACE VIEW view_performance_rating_counts AS
SELECT PerformanceScore, COUNT(*) AS EmployeeCount
FROM employees_real
GROUP BY PerformanceScore;

CREATE OR REPLACE VIEW view_salary_vs_performance AS
SELECT PerformanceScore, ROUND(AVG(Salary),2) AS AvgSalary
FROM employees_real
GROUP BY PerformanceScore;

CREATE OR REPLACE VIEW view_department_performance_summary AS
SELECT 
    Department,
    AVG(
      CASE PerformanceScore
        WHEN 'Excellent' THEN 4
        WHEN 'Good' THEN 3
        WHEN 'Average' THEN 2
        WHEN 'Poor' THEN 1
      END
    ) AS AvgPerformanceRating,
    COUNT(*) AS EmployeeCount
FROM employees_real
GROUP BY Department;


CREATE OR REPLACE VIEW view_salary_band_by_department AS
SELECT Department,
       CASE 
         WHEN Salary < 50000 THEN 'Low'
         WHEN Salary BETWEEN 50000 AND 100000 THEN 'Mid'
         ELSE 'High'
       END AS SalaryBand,
       COUNT(*) AS EmployeeCount
FROM employees_real
GROUP BY Department, SalaryBand;

-- ===========================================================
-- ADVANCED HR / FINANCE INSIGHTS VIEWS
-- ===========================================================

-- 1. Headcount Growth Over Time (Cumulative Employees)
CREATE OR REPLACE VIEW view_headcount_growth AS
SELECT 
    YEAR(JoiningDate) AS JoinYear,
    COUNT(*) AS NewHires,
    SUM(COUNT(*)) OVER (ORDER BY YEAR(JoiningDate)) AS CumulativeEmployees
FROM employees_real
GROUP BY YEAR(JoiningDate)
ORDER BY JoinYear;


-- 2. Average Tenure of Employees (in Years)
-- Tenure = Years between JoiningDate and Current Date
CREATE OR REPLACE VIEW view_avg_tenure AS
SELECT 
    ROUND(AVG(TIMESTAMPDIFF(YEAR, JoiningDate, CURDATE())), 2) AS AvgTenureYears
FROM employees_real;


-- 3. Department-wise Salary Burden (Total Payroll Cost per Department)
CREATE OR REPLACE VIEW view_salary_expense_by_department AS
SELECT 
    Department,
    SUM(Salary) AS TotalSalaryExpense,
    ROUND(AVG(Salary), 2) AS AvgDeptSalary,
    COUNT(EmployeeID) AS TotalEmployees
FROM employees_real
GROUP BY Department
ORDER BY TotalSalaryExpense DESC;

-- ===========================================================
-- USER MANAGEMENT (FOR POWER BI CONNECTION) - OPTIONAL
-- ===========================================================
-- Create Power BI user (read-only)
CREATE USER IF NOT EXISTS 'powerbi'@'localhost'
IDENTIFIED WITH mysql_native_password BY 'powerbi123';

GRANT SELECT ON real_emps.* TO 'powerbi'@'localhost';
FLUSH PRIVILEGES;

drop table employees_real;
SHOW FULL TABLES IN real_emps WHERE TABLE_TYPE LIKE 'VIEW';
