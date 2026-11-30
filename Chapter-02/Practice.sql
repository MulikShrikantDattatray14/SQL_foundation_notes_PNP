-- Chapter 2: Data types and constraints. Use a fresh database, SQLite 3.37.0+.
PRAGMA foreign_keys = ON;
PRAGMA foreign_keys;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL CHECK (LENGTH(TRIM(employee_name)) > 0),
    email TEXT NOT NULL UNIQUE,
    age INTEGER NOT NULL CHECK (age >= 18),
    salary_paise INTEGER NOT NULL CHECK (salary_paise >= 0),
    department_id INTEGER NOT NULL,
    joining_date TEXT NOT NULL,
    employment_status TEXT DEFAULT 'Active'
        CHECK (employment_status IN ('Active', 'Inactive')),
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
) STRICT;
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    employee_id INTEGER NOT NULL,
    duration_days INTEGER CHECK (duration_days > 0),
    project_status TEXT DEFAULT 'Pending'
        CHECK (project_status IN ('Pending', 'In Progress', 'Completed')),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
) STRICT;
INSERT INTO departments VALUES (1, 'IT'), (2, 'HR'), (3, 'Sales');
INSERT INTO employees (
    employee_id, employee_name, email, age,
    salary_paise, department_id, joining_date
) VALUES
    (101, 'Rahul', 'rahul@example.com', 25, 5000000, 1, '2026-01-10'),
    (102, 'Priya', 'priya@example.com', 27, 7000000, 1, '2026-02-15'),
    (103, 'Amit', 'amit@example.com', 24, 6000000, 2, '2026-03-20'),
    (104, 'Neha', 'neha@example.com', 26, 5500000, 3, '2026-04-25');
INSERT INTO projects (project_id, project_name, employee_id, duration_days)
VALUES (1, 'Sales Dashboard', 101, 30), (2, 'Data Pipeline', 102, 45),
       (3, 'Revenue Analysis', 101, 20), (4, 'HR Analytics', 103, 15);
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
-- Intentionally invalid statements: uncomment and execute individually.
-- UPDATE employees SET employee_name = NULL WHERE employee_id = 101;
-- UPDATE employees SET email = 'priya@example.com' WHERE employee_id = 101;
-- UPDATE employees SET age = 15 WHERE employee_id = 101;
-- UPDATE employees SET employee_id = 102 WHERE employee_id = 101;
-- UPDATE employees SET department_id = 99 WHERE employee_id = 101;
PRAGMA table_info(employees);
PRAGMA foreign_key_list(employees);
PRAGMA index_list(employees);
SELECT sql FROM sqlite_schema WHERE name = 'employees';
PRAGMA foreign_key_check;
-- Further demonstrations from the notes:
CREATE TABLE character_demo (fixed_name CHAR(10), variable_name VARCHAR(10));
INSERT INTO character_demo VALUES ('Rahul','Rahul'), ('Abhishek Singh','Abhishek Singh');
SELECT fixed_name, LENGTH(fixed_name), variable_name, LENGTH(variable_name) FROM character_demo;
SELECT CAST('0987654321' AS INTEGER), '0987654321';
SELECT (0.1 + 0.2) = 0.3;
SELECT DATE('2026-11-30 20:30:45'), TIME('2026-11-30 20:30:45'),
       DATETIME('2026-11-30 14:30:00','+5 hours','+30 minutes');
CREATE TABLE typing_demo (age INTEGER);
INSERT INTO typing_demo VALUES (25), ('30'), ('Unknown');
SELECT age, TYPEOF(age) FROM typing_demo;
SELECT NULL = NULL;
CREATE TABLE employee_emails (employee_id INTEGER, email TEXT UNIQUE);
INSERT INTO employee_emails VALUES (101, 'rahul@example.com'), (103, NULL), (104, NULL);
CREATE TABLE default_age_demo (employee_id INTEGER PRIMARY KEY, employee_name TEXT, age INTEGER DEFAULT 20);
INSERT INTO default_age_demo VALUES (101,'Rahul',25);
INSERT INTO default_age_demo (employee_id,employee_name) VALUES (102,'Priya');
INSERT INTO default_age_demo VALUES (103,'Amit',NULL);
SELECT * FROM default_age_demo;
CREATE TABLE check_demo (age INTEGER CHECK (age >= 18));
INSERT INTO check_demo VALUES (NULL);
CREATE TABLE student_demo (student_id INTEGER PRIMARY KEY, student_name TEXT);
INSERT INTO student_demo (student_name) VALUES ('Rahul');
INSERT INTO student_demo VALUES (NULL,'Priya');
SELECT * FROM student_demo;


-- Lecture 14 supplement
SELECT LENGTH('Mulik Shrikant Dattatray'), LENGTH('Shrikant '), LENGTH(NULL);
SELECT QUOTE(SUBSTR('Mulik Shrikant Dattatray',7,9)),LENGTH(SUBSTR('Mulik Shrikant Dattatray',7,9));
SELECT DATE('2023-01-01','-8 days'),DATE('2023-01-01','+1 month');
SELECT DATETIME('2023-01-01','+2 hours'),DATETIME('2023-01-01'),DATE(CURRENT_TIMESTAMP);


-- Numerical precision supplement
SELECT 5/2,5.0/2,-5/2,TYPEOF(5/2),TYPEOF(5.0/2);
SELECT (35/100)*100,100.0*35/100,CAST(35/100 AS REAL),CAST(35 AS REAL)/100;
SELECT 100.0*35/NULLIF(0,0),NULL/2;
SELECT '12'+3,'abc'+3,'12'||3;
SELECT CAST('12abc' AS INTEGER),CAST('abc' AS INTEGER),CAST('12.9' AS INTEGER),CAST('123e+5' AS INTEGER),CAST('123e+5' AS REAL),CAST(NULL AS INTEGER);
SELECT 10='10','100'<'20',CAST('100' AS INTEGER)<CAST('20' AS INTEGER);
CREATE TABLE precision_affinity_demo(v DECIMAL(10,2));
INSERT INTO precision_affinity_demo VALUES('10'),(3.14159),(3.0);
SELECT v,TYPEOF(v),v='10' FROM precision_affinity_demo ORDER BY v;
SELECT TYPEOF(9223372036854775807+1);
-- Intentionally fails: WITH t(v) AS (VALUES(9223372036854775807),(1)) SELECT SUM(v) FROM t;
WITH t(v) AS (VALUES(9223372036854775807),(1)) SELECT TOTAL(v) FROM t;
WITH t(v) AS (VALUES(NULL)) SELECT SUM(v),TOTAL(v),AVG(v) FROM t;
SELECT ROUND(1.234,2), (2*100.0+8*50)/10, (100+50)/2.0;
WITH lines(price,qty) AS (VALUES(100,2),(50,8)) SELECT SUM(price*qty)*1.0/NULLIF(SUM(qty),0) FROM lines;
