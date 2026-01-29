create database task9_sql_queries;
use task9_sql_queries;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary INT
);
INSERT INTO employees VALUES
(1, 'Siddhanth', 'HR', 30000),
(2, 'Jagadeesh', 'IT', 50000),
(3, 'Shannmukh', 'IT', 60000),
(4, 'Deepak', 'Finance', 45000),
(5, 'Rohith', 'HR', 35000);
select * from employees;
SELECT emp_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);
SELECT department, avg_salary
FROM (
    SELECT department, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department
) AS dept_avg;
SELECT emp_name,
       salary,
       (SELECT AVG(salary) FROM employees) AS avg_salary
FROM employees;
SELECT emp_name, department, salary
FROM employees e1
WHERE salary > (
    SELECT AVG(salary)
    FROM employees e2
    WHERE e1.department = e2.department
);
SELECT e.emp_name, e.department, e.salary
FROM employees e
JOIN (
    SELECT department, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department
) d
ON e.department = d.department
WHERE e.salary > d.avg_salary;
SELECT emp_name
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);
SELECT emp_name
FROM employees
WHERE department IN (
    SELECT department
    FROM employees
    GROUP BY department
    HAVING COUNT(*) > 1
);
select emp_name
from employees
WHERE salary IN (SELECT salary FROM employees);