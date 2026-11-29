-- Chapter 1: Run on a fresh SQLite practice database.
-- Example: sqlite3 data_city.db < Practice.sql
CREATE TABLE IF NOT EXISTS employees (
    emp_id INTEGER PRIMARY KEY,
    emp_name TEXT,
    department TEXT,
    salary REAL
);

INSERT INTO employees (emp_id, emp_name, department, salary)
VALUES
    (101, 'Rahul', 'HR', 5000),
    (102, 'Priya', 'IT', 7000),
    (103, 'Amit', 'IT', 8000),
    (104, 'Neha', 'HR', 6000),
    (105, 'Rohit', 'Sales', 4000);

SELECT * FROM employees;
SELECT emp_name, salary FROM employees;
SELECT * FROM employees WHERE department = 'IT';
SELECT * FROM employees WHERE salary > 5000;
SELECT * FROM employees ORDER BY salary ASC;
SELECT * FROM employees ORDER BY salary DESC;
SELECT COUNT(*) AS total_employees, SUM(salary) AS total_salary,
       AVG(salary) AS average_salary, MIN(salary) AS minimum_salary,
       MAX(salary) AS maximum_salary
FROM employees;
SELECT department, SUM(salary) AS total_salary
FROM employees GROUP BY department;
SELECT emp_name, salary, salary * 12 AS annual_salary FROM employees;
SELECT COUNT(*) AS total_employees, SUM(salary) AS total_salary FROM employees;
SELECT department, COUNT(*) AS total_employees, AVG(salary) AS average_salary
FROM employees GROUP BY department;
PRAGMA table_info(employees);
SELECT name FROM sqlite_schema WHERE type = 'table';
