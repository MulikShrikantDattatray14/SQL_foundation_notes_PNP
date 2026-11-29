-- Chapter 3: Run on a fresh SQLite database.
PRAGMA foreign_keys = ON;
CREATE TABLE students (
    name TEXT,
    subject TEXT,
    age INTEGER,
    student_id TEXT
);
-- Explicit columns may be in a different order from the table.
INSERT INTO students (name, subject, student_id, age)
VALUES ('Durgesh', 'Data Analytics', 'ABC1001', 25);
-- Duplicate is allowed in this unconstrained table.
INSERT INTO students (name, subject, student_id, age)
VALUES ('Durgesh', 'Data Analytics', 'ABC1001', 25);
-- Positional multi-row INSERT follows table order.
INSERT INTO students VALUES
    ('Abhishek', 'Data Analytics', 26, 'ABC1002'),
    ('Rahul', 'Data Engineering', 28, 'QWE110'),
    ('Puja', 'Analytics', 29, 'QWE233');
SELECT CHANGES(); -- 3
SELECT * FROM students;
SELECT COUNT(*) AS total_students FROM students; -- 5

CREATE TABLE employee (
    employee_id INTEGER PRIMARY KEY,
    employee_salary REAL NOT NULL,
    employee_name TEXT UNIQUE,
    employee_age INTEGER CHECK (employee_age > 24),
    city TEXT DEFAULT 'Bangalore'
);
INSERT INTO employee VALUES (101, 100000, 'Abhishek', 25, 'Lucknow');
INSERT INTO employee (employee_id, employee_name, employee_age, employee_salary)
VALUES (102, 'Abhishek Singh', 29, 200000);
SELECT * FROM employee;

CREATE TABLE department (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT,
    employee_id INTEGER,
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id)
);
INSERT INTO department VALUES
    (2011, 'Data Analytics', 101),
    (2012, 'Data Engineering', 102),
    (2013, 'Reporting', 101);
SELECT * FROM department;
PRAGMA foreign_key_list(department);
PRAGMA foreign_key_check; -- no rows

-- Expected failures: run individually by uncommenting one at a time.
-- INSERT INTO students VALUES ('Puja', 'Analytics', 29);
-- INSERT INTO employee VALUES (105, 90000, 'Amit', 25);
-- INSERT INTO employee VALUES (105, 90000, 'Amit', 21, 'Pune');
-- INSERT INTO employee VALUES (105, 90000, 'Amit', 24, 'Pune');
-- INSERT INTO employee VALUES (101, 120000, 'Rahul', 29, 'Pune');
-- INSERT INTO employee VALUES (103, 120000, 'Abhishek', 29, 'Pune');
-- INSERT INTO employee VALUES (105, NULL, 'Amit', 28, 'Pune');
-- INSERT INTO employee (employee_id, employee_name, employee_age) VALUES (105, 'Amit', 28);
-- INSERT INTO department VALUES (2014, 'Invalid Department', 106);

-- Optional demonstrations, independent of the main employee table.
CREATE TABLE default_demo (id INTEGER PRIMARY KEY, city TEXT DEFAULT 'Bangalore');
INSERT INTO default_demo DEFAULT VALUES;
INSERT INTO default_demo (city) VALUES (NULL);
SELECT * FROM default_demo; -- Bangalore and NULL

CREATE TABLE mapping_demo (name TEXT, subject TEXT, age INTEGER, student_id TEXT);
INSERT INTO mapping_demo VALUES ('Rahul', 'Analytics', 'ABC1003', 25);
SELECT *, TYPEOF(age), TYPEOF(student_id) FROM mapping_demo;
