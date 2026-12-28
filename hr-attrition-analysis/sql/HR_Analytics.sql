-- STEP 1: Create database
CREATE DATABASE hr_analytics;

-- STEP 2: Create employees table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    gender VARCHAR(20),
    age INT,
    department VARCHAR(50),
    job_role VARCHAR(50),
    joining_date DATE,
    salary NUMERIC(12,2),
    education VARCHAR(50),
    city VARCHAR(50)
);

-- STEP 3: Create attendance table
CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    attendance_date DATE,
    status VARCHAR(20),
    working_hours NUMERIC(4,2)
);

-- STEP 4: Create attrition table
CREATE TABLE attrition (
    employee_id INT PRIMARY KEY REFERENCES employees(employee_id),
    exit_date DATE,
    exit_reason VARCHAR(100),
    attrition_status VARCHAR(20)
);

-- Import Employees.csv, then Attendance_cleaned.csv, then Attrition.csv

-- DATA QUALITY CHECKS
SELECT employee_id, COUNT(*)
FROM employees
GROUP BY employee_id
HAVING COUNT(*) > 1;

SELECT *
FROM employees
WHERE employee_name IS NULL
   OR department IS NULL
   OR salary IS NULL;

SELECT *
FROM attendance
WHERE working_hours < 0;

-- HR ANALYTICS QUERIES

-- 1. Total employees
SELECT COUNT(*) AS total_employees FROM employees;

-- 2. Department-wise headcount
SELECT department, COUNT(*) AS employee_count
FROM employees GROUP BY department ORDER BY employee_count DESC;

-- 3. Average salary by department
SELECT department, ROUND(AVG(salary), 2) AS average_salary
FROM employees GROUP BY department;

-- 4. Gender distribution
SELECT gender, COUNT(*) AS employees
FROM employees GROUP BY gender;

-- 5. Employees earning above ₹60,000
SELECT * FROM employees WHERE salary > 60000;

-- 6. Department-wise maximum salary
SELECT department, MAX(salary) AS maximum_salary
FROM employees GROUP BY department;

-- 7. Employee tenure
SELECT employee_name, joining_date, AGE(CURRENT_DATE, joining_date) AS experience
FROM employees;

-- 8. Attrition by department
SELECT e.department, COUNT(a.employee_id) AS employees_left
FROM employees e JOIN attrition a ON e.employee_id = a.employee_id
GROUP BY e.department;

-- 9. Average salary of employees who left
SELECT ROUND(AVG(e.salary), 2) AS avg_salary
FROM employees e JOIN attrition a ON e.employee_id = a.employee_id;

-- 10. Employees ranked by salary within departments
SELECT employee_name, department, salary,
       DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS salary_rank
FROM employees;

-- 11. Employees with salary above their department average
SELECT *
FROM (
    SELECT *, AVG(salary) OVER (PARTITION BY department) AS dept_avg_salary
    FROM employees
) sub
WHERE salary > dept_avg_salary;

-- 12. Attendance summary
SELECT employee_id, COUNT(*) AS total_days,
       COUNT(*) FILTER (WHERE status = 'Present') AS present_days,
       COUNT(*) FILTER (WHERE status = 'Absent') AS absent_days,
       COUNT(*) FILTER (WHERE status = 'Leave') AS leave_days
FROM attendance GROUP BY employee_id;

-- 13. Attendance percentage
SELECT employee_id,
       ROUND(COUNT(*) FILTER (WHERE status = 'Present') * 100.0 / NULLIF(COUNT(*), 0), 2) AS attendance_percentage
FROM attendance GROUP BY employee_id;

-- 14. Attrition by exit reason
SELECT exit_reason, COUNT(*) AS total_exits
FROM attrition GROUP BY exit_reason ORDER BY total_exits DESC;

-- 15. Monthly employee exits
SELECT DATE_TRUNC('month', exit_date)::DATE AS exit_month, COUNT(*) AS employees_left
FROM attrition GROUP BY exit_month ORDER BY exit_month;
