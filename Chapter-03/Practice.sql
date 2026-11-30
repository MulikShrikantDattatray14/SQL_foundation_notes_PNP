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
VALUES ('Mulik Shrikant Dattatray', 'Data Analytics', 'ABC1001', 25);
-- Duplicate is allowed in this unconstrained table.
-- Consolidated fixture: two identical rows plus three other records = five.
-- Independent classroom demonstration in Notes.md section 6 uses three identical rows.
INSERT INTO students (name, subject, student_id, age)
VALUES ('Mulik Shrikant Dattatray', 'Data Analytics', 'ABC1001', 25);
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


-- Supplement — Advanced DML, DDL and transactions
-- Run sequentially on a disposable connection, SQLite 3.35+.
-- SQL command categories: Version depends on environment.
SELECT sqlite_version();

-- INSERT SELECT and CTAS: 2 rows.
CREATE TEMP TABLE dml03_source(id INTEGER PRIMARY KEY,k TEXT,a INTEGER,s TEXT); INSERT INTO dml03_source VALUES(101,'A',1500,'Completed'),(102,'B',800,'Failed'),(103,'A',2500,'Completed'); CREATE TEMP TABLE dml03_target(id INTEGER PRIMARY KEY,k TEXT,a INTEGER); INSERT INTO dml03_target SELECT id,k,a FROM dml03_source WHERE s='Completed'; CREATE TEMP TABLE dml03_snapshot AS SELECT * FROM dml03_target; SELECT COUNT(*) FROM dml03_snapshot;

-- UPDATE and conditional updates: 101:1500; 103:2600.
UPDATE dml03_target SET a=CASE WHEN a>=2000 THEN a+100 ELSE a END WHERE k='A'; SELECT id,a FROM dml03_target ORDER BY id;

-- Correlated UPDATE and UPDATE FROM: 101:1550; 103:2600.
CREATE TEMP TABLE dml03_adjust(id INTEGER PRIMARY KEY,delta INTEGER); INSERT INTO dml03_adjust VALUES(101,50); UPDATE dml03_target AS t SET a=a+(SELECT delta FROM dml03_adjust AS s WHERE s.id=t.id) WHERE EXISTS(SELECT 1 FROM dml03_adjust AS s WHERE s.id=t.id); SELECT id,a FROM dml03_target ORDER BY id;

-- DELETE and referential integrity: 1 before rollback; 2 after.
SAVEPOINT dml03_delete; DELETE FROM dml03_target WHERE id=101; SELECT COUNT(*) FROM dml03_target; ROLLBACK TO dml03_delete; RELEASE dml03_delete;

-- ALTER TABLE and DROP: b1,2.
ALTER TABLE dml03_snapshot ADD COLUMN batch_id TEXT DEFAULT 'b1'; ALTER TABLE dml03_snapshot RENAME COLUMN batch_id TO load_batch; SELECT load_batch,COUNT(*) FROM dml03_snapshot GROUP BY load_batch;

-- Transactions and ACID: 4150 unchanged by transfer; rollback restores original values.
SAVEPOINT dml03_transfer; UPDATE dml03_target SET a=a-100 WHERE id=101; UPDATE dml03_target SET a=a+100 WHERE id=103; SELECT SUM(a) FROM dml03_target; ROLLBACK TO dml03_transfer; RELEASE dml03_transfer;

-- SAVEPOINT and error handling: 1560,2600 inside outer; restored 1550,2600.
SAVEPOINT dml03_outer; UPDATE dml03_target SET a=a+10 WHERE id=101; SAVEPOINT dml03_inner; UPDATE dml03_target SET a=a+99 WHERE id=103; ROLLBACK TO dml03_inner; RELEASE dml03_inner; SELECT id,a FROM dml03_target ORDER BY id; ROLLBACK TO dml03_outer; RELEASE dml03_outer;

-- Conflict handling and UPSERT: 101,1600.
INSERT INTO dml03_target VALUES(101,'A',9999) ON CONFLICT(id) DO NOTHING; INSERT INTO dml03_target VALUES(101,'A',1600) ON CONFLICT(id) DO UPDATE SET a=excluded.a; SELECT id,a FROM dml03_target WHERE id=101;

-- Version-aware incremental load: A,3,300; B,1,50.
CREATE TEMP TABLE dml03_current(k TEXT NOT NULL PRIMARY KEY,v INTEGER NOT NULL,a INTEGER); INSERT INTO dml03_current VALUES('A',2,200); WITH stage(id,k,v,a) AS (VALUES(1,'A',1,100),(2,'A',3,300),(3,'B',1,50)),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY v DESC,id DESC) AS rn FROM stage) INSERT INTO dml03_current(k,v,a) SELECT k,v,a FROM r WHERE rn=1 ON CONFLICT(k) DO UPDATE SET v=excluded.v,a=excluded.a WHERE excluded.v>dml03_current.v; SELECT * FROM dml03_current ORDER BY k;

-- MERGE and source-target synchronization: A only before rollback; B restored.
SAVEPOINT dml03_sync; DELETE FROM dml03_current WHERE NOT EXISTS(SELECT 1 FROM (SELECT 'A' AS k) AS src WHERE src.k=dml03_current.k); SELECT * FROM dml03_current; ROLLBACK TO dml03_sync; RELEASE dml03_sync;

-- RETURNING and affected rows: 101,1601; changes=1.
UPDATE dml03_target SET a=a+1 WHERE id=101 RETURNING id,a; SELECT changes();

-- Safe full refresh and validation: 2,4000 before rollback; temporary fixtures cleaned up.
SAVEPOINT dml03_refresh; DELETE FROM dml03_target; INSERT INTO dml03_target SELECT id,k,a FROM dml03_source WHERE s='Completed'; SELECT COUNT(*),SUM(a) FROM dml03_target; ROLLBACK TO dml03_refresh; RELEASE dml03_refresh; DROP TABLE dml03_current; DROP TABLE dml03_adjust; DROP TABLE dml03_snapshot; DROP TABLE dml03_target; DROP TABLE dml03_source;
