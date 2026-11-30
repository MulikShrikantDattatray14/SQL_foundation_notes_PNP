# SQL Mastery — Chapter 3: Creating Tables and Inserting Records

**Level:** Beginner to strong fundamentals  
**SQL dialect:** SQLite  
**Source:** PNP Lecture 3  
**Objective:** Practically implement database concepts, data types and constraints learned in Chapters 1 and 2.

# PART A — CREATING DATABASES AND TABLES

## 1. Creating and selecting a database

### 1.1 Traditional database creation

The lecture uses Microsoft SQL Server and SSMS.

```sql
CREATE DATABASE sql_class_3;
USE sql_class_3;
```

The first statement creates the database; the second selects the database context. An existing database name generally causes an error when created again. Use the existing database or choose a different name; do not delete data unnecessarily.

### 1.2 SQLite equivalent

SQLite has no CREATE DATABASE or USE statement. Open a database file in DB Browser for SQLite or use the terminal:

```bash
sqlite3 sql_class_3.db
```

Inside the SQLite shell, `.open sql_class_3.db` is a shell command, not SQL. Opening an existing file does not create a duplicate database.

> **Quick revision:** Confirm the database context before creating tables. SQLite opens files directly.

## 2. Creating a table without constraints

### 2.1 Syntax

```sql
CREATE TABLE table_name (
    column1 data_type,
    column2 data_type,
    column3 data_type
);
```

Columns are defined using a name and a declared type, separated by commas.

### 2.2 Students table

| Column | Traditional type | SQLite type |
|---|---|---|
| name | VARCHAR(20) (classroom); VARCHAR(30) (adapted example) | TEXT |
| subject | VARCHAR | TEXT |
| age | INT | INTEGER |
| student_id | VARCHAR | TEXT |

```sql
CREATE TABLE students (
    name TEXT,
    subject TEXT,
    age INTEGER,
    student_id TEXT
);
```

The original SQL Server declaration was VARCHAR(20). The adapted illustrative full name contains 24 characters including spaces, so use VARCHAR(30) for that example in a rigidly typed system. SQLite TEXT needs no declared maximum. No constraints have been applied. Names and subjects are text; age is a numerical quantity; student IDs may contain letters or leading zeros. Student ID can also be an integer when the identifier design calls for it. Choose based on meaning and representation, not solely on whether arithmetic is required.

### 2.3 Structure versus records

The table now has four columns and zero rows. CREATE TABLE defines structure, not data. INTEGER does not require a character length. SQLite supports signed 64-bit integers. VARCHAR(n) length is not enforced automatically in SQLite; use CHECK(LENGTH(...)) if needed.

> **Quick revision:** CREATE TABLE creates an empty structure. Column names, types and optional constraints describe its design.

## 3. SELECT * and semicolons

```sql
SELECT * FROM students;
```

SELECT retrieves information; * means all columns; FROM identifies the source. Without WHERE, all rows are returned. An empty table returns no records.

A semicolon ends a statement. Some editors execute a selected single statement without a semicolon; multiple SQLite statements need proper separation.

```sql
SELECT * FROM students;
SELECT name FROM students;
```

Without the separator between these statements, SQLite reports a syntax error. Always use semicolons. Editor colours are syntax highlighting; they do not necessarily indicate invalid identifiers. Avoid reserved keywords as names.

> **Quick revision:** SELECT * retrieves all columns; no WHERE means all rows; semicolons separate statements.

# PART B — INSERTING RECORDS

## 4. INSERT INTO introduction

INSERT INTO adds records to a table. Two methods: explicitly list target columns, or use the table's defined column order without a list.

## 5. Method 1 — INSERT with column names

### 5.1 Syntax and first record

```sql
INSERT INTO students (name, subject, student_id, age)
VALUES ('Mulik Shrikant Dattatray', 'Data Analytics', 'ABC1001', 25);
SELECT * FROM students;
```

| name | subject | age | student_id |
|---|---|---:|---|
| Mulik Shrikant Dattatray | Data Analytics | 25 | ABC1001 |

Strings use single quotes; integer literals do not require quotes. Values map to the explicit column list, not the table definition. SELECT * displays the original table column order.

```mermaid
flowchart LR
 A[name] --> B["'Mulik Shrikant Dattatray'"]
 C[subject] --> D["'Data Analytics'"]
 E[student_id] --> F["'ABC1001'"]
 G[age] --> H[25]
```

### 5.2 Reordering columns

```sql
INSERT INTO students (age, student_id, name, subject)
VALUES (26, 'ABC1002', 'Abhishek', 'Data Analytics');
```

Valid: column order can differ from CREATE TABLE, provided the corresponding values match.

### 5.3 Incorrect mapping

```sql
INSERT INTO students (name, subject, age, student_id)
VALUES ('Rahul', 'Data Analytics', 'ABC1003', 25);
```

This incorrectly puts the student ID into age and age into student_id. Strongly typed systems may reject the query. Ordinary SQLite may accept it due to dynamic typing; STRICT tables help reject incompatible types. See [interactive mapping](Flashcards.html#mapping).

## 6. Duplicate records in an unconstrained table

Running the same INSERT repeatedly creates repeated records if no relevant constraint prevents it.

```sql
INSERT INTO students (name, subject, student_id, age)
VALUES ('Mulik Shrikant Dattatray', 'Data Analytics', 'ABC1001', 25);
```

For this independent demonstration, start with an empty table and execute the INSERT three times. The classroom sequence subsequently included Abhishek as a fourth record (three identical rows plus one additional row):

| name | subject | age | student_id |
|---|---|---:|---|
| Mulik Shrikant Dattatray | Data Analytics | 25 | ABC1001 |
| Mulik Shrikant Dattatray | Data Analytics | 25 | ABC1001 |
| Mulik Shrikant Dattatray | Data Analytics | 25 | ABC1001 |

```sql
SELECT COUNT(*) AS total_records FROM students;
```

The table above displays only the three repeated records before the additional Abhishek insert. The consolidated practical in section 20 and Practice.sql instead inserts two identical rows and three other records, for five total. Do not run all independent examples consecutively and expect the same counts.

There is no PRIMARY KEY or UNIQUE constraint on student_id. INSERT adds a row, not an automatic update. See [duplicate simulation](Flashcards.html#duplicates).

> **Quick revision:** Repeated INSERT can create duplicates unless prevented by constraints.

## 7. Method 2 — INSERT without column names

```sql
INSERT INTO students
VALUES ('Rahul', 'Data Engineering', 28, 'QWE110');
```

The values must match the original table order: name, subject, age, student_id.

| Position | Column | Value |
|---|---|---|
| 1 | name | Rahul |
| 2 | subject | Data Engineering |
| 3 | age | 28 |
| 4 | student_id | QWE110 |

### 7.1 Limitations

- Values must follow the defined table column order.
- All four positions must be supplied.

```sql
-- Incorrect: three values for four columns
INSERT INTO students VALUES ('Puja', 'Analytics', 29);
```

Expected error: table students has 4 columns but 3 values were supplied.

```sql
-- Valid because student_id is nullable:
INSERT INTO students VALUES ('Puja', 'Analytics', 29, NULL);
```

Explicit NULL supplies a value position; it is not the same as omitting it.

## 8. Multi-row INSERT

```sql
INSERT INTO students VALUES
    ('Rahul', 'Data Engineering', 28, 'QWE110'),
    ('Puja', 'Analytics', 29, 'QWE233'),
    ('Amit', 'SQL', 24, 'ABC1005');
```

Each parenthesised group is one record; commas separate groups. Both insertion methods support multiple rows.

```sql
INSERT INTO students (name, subject, age, student_id)
VALUES
    ('Rahul', 'Data Engineering', 28, 'QWE110'),
    ('Puja', 'Analytics', 29, 'QWE233');
SELECT CHANGES();
```

CHANGES() is an additional SQLite feature that reports directly affected rows from the latest INSERT/UPDATE/DELETE; the above returns 2. Multi-row INSERT reduces repetitive code and can reduce statement overhead.

## 9. Method 1 vs Method 2

| Feature | Explicit column list | No column list |
|---|---|---|
| Column order | User-defined | Table-defined |
| Values match | Listed columns | All table columns |
| Omit selected columns | Yes | No, not by skipping positions |
| Defaults for omitted columns | Yes | Cannot skip a position |
| Multiple rows | Supported | Supported |
| Readability | Generally better | Compact |
| Schema change resilience | Generally better | More fragile |

Prefer explicit column names for production. Identify table, columns, values, constraints, then execute and verify.

> **Quick revision:** Column list controls mapping. No list means table order. Both support multiple rows. Explicit NULL is different from omission.

# PART C — CREATING TABLES WITH CONSTRAINTS

## 10. Employee table with constraints

The lecture demonstrates five constraints in a single employee table. The instructor's displayed insertion order is employee_id, employee_salary, employee_name, employee_age, city. We use that order explicitly; the transcript contains some inconsistent spoken ordering.

```sql
CREATE TABLE employee (
    employee_id INTEGER PRIMARY KEY,
    employee_salary REAL NOT NULL,
    employee_name TEXT UNIQUE,
    employee_age INTEGER CHECK (employee_age > 24),
    city TEXT DEFAULT 'Bangalore'
);
```

| Column | Type | Constraint | Purpose |
|---|---|---|---|
| employee_id | INTEGER | PRIMARY KEY | Unique identity |
| employee_salary | REAL | NOT NULL | Salary must be present |
| employee_name | TEXT | UNIQUE | Prevent duplicate non-NULL names |
| employee_age | INTEGER | CHECK (>24) | Age strictly greater than 24 |
| city | TEXT | DEFAULT 'Bangalore' | Supply city when omitted |

Column definition pattern: column_name data_type constraint(s). Constraints are not mandatory for every column, but should reflect business requirements. The name uniqueness and default city here are teaching examples, not universally appropriate real-world rules. REAL salary follows the lecture; exact money can use integer paise as discussed in Chapter 2.

## 11. Multiple constraints on a column

```sql
CREATE TABLE employee_rules (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL UNIQUE
        CHECK (LENGTH(TRIM(employee_name)) > 0),
    employee_age INTEGER NOT NULL CHECK (employee_age > 24)
);
```

A column can have multiple relevant constraints. UNIQUE + NOT NULL gives unique non-null values, but is not literally a PRIMARY KEY declaration. A table has one primary-key definition and may have several unique constraints. Foreign keys can coexist with other suitable constraints. Do not add constraints indiscriminately.

## 12. Constraint testing — wrong number of values and CHECK

```sql
-- Invalid: five columns but four supplied values
INSERT INTO employee VALUES (101, 100000, 'Abhishek', 21);
```

There are two conceptual issues: city is missing from the positional list, and age 21 violates the age check. SQLite rejects the statement at the column-count stage. Correcting age alone does not fix the missing value.

```sql
-- Still invalid: only four values
INSERT INTO employee VALUES (101, 100000, 'Abhishek', 25);
-- Correct number of values, but invalid age
INSERT INTO employee VALUES (101, 100000, 'Abhishek', 21, 'Lucknow');
-- Valid
INSERT INTO employee VALUES (101, 100000, 'Abhishek', 25, 'Lucknow');
```

| Age | CHECK(employee_age > 24) |
|---:|---|
| 21 | Rejected |
| 24 | Rejected |
| 25 | Accepted |
| 29 | Accepted |

See [interactive constraint test](Flashcards.html#employee-test).

The integer literal 100000 is acceptable in a REAL-affinity salary column. SQLite can represent it as a REAL value.

## 13. VARCHAR length error in the original lecture

The instructor encounters a truncation error after declaring VARCHAR without an explicit length in SQL Server. The lecture describes it as zero length; in SQL Server the default length in declarations is generally 1 when omitted, not zero. A longer city such as Lucknow can therefore exceed that length. The instructor recreates the table with explicit lengths and a new name (employee_one).

SQLite does not enforce a VARCHAR length declaration and does not have this same failure. We use TEXT. If length is required, declare a CHECK.

```sql
CREATE TABLE city_demo (
    city TEXT CHECK (LENGTH(city) <= 20)
);
```

This correction is specific to the dialect difference; the core lesson is to define suitable column types and lengths. Do not delete an existing populated table just to change its definition.

## 14. PRIMARY KEY and UNIQUE in practice

After inserting employee ID 101 with name Abhishek, running the same insertion again fails because it duplicates both identity and name. The reported error may identify one of the violated constraints.

```sql
-- Duplicate primary key: fails
INSERT INTO employee VALUES (101, 120000, 'Rahul', 29, 'Pune');
-- Duplicate name: fails
INSERT INTO employee VALUES (103, 120000, 'Abhishek', 29, 'Pune');
```

Use separate invalid examples to isolate each constraint. SQLite UNIQUE permits multiple NULL names if NOT NULL is absent. INTEGER PRIMARY KEY can auto-generate IDs when omitted or NULL is supplied.

## 15. DEFAULT in practice

To use the default city, explicitly list only the four columns whose values are supplied.

```sql
INSERT INTO employee (
    employee_id, employee_name, employee_age, employee_salary
)
VALUES (102, 'Abhishek Singh', 29, 200000);
SELECT * FROM employee;
```

| employee_id | employee_salary | employee_name | employee_age | city |
|---:|---:|---|---:|---|
| 101 | 100000 | Abhishek | 25 | Lucknow |
| 102 | 200000 | Abhishek Singh | 29 | Bangalore |

The default city is supplied automatically because city is omitted from the explicit column list.

```sql
-- Explicit NULL is not a request for the default:
INSERT INTO employee VALUES (104, 90000, 'Neha', 27, NULL);
```

This stores NULL because city is nullable. SQLite does not support an individual DEFAULT keyword in a VALUES tuple. It does support INSERT INTO table_name DEFAULT VALUES when the entire row can be supplied by defaults/automatic values.

```sql
CREATE TABLE default_demo (
    id INTEGER PRIMARY KEY,
    city TEXT DEFAULT 'Bangalore'
);
INSERT INTO default_demo DEFAULT VALUES;
```

This last example is additional SQLite-specific knowledge.

> **Quick revision:** Omit the column using an explicit list to get its default. Passing NULL does not ordinarily activate the default.

## 16. NOT NULL and CHECK practical edge cases

```sql
-- Missing salary: NOT NULL failure
INSERT INTO employee (employee_id, employee_name, employee_age)
VALUES (105, 'Amit', 28);
-- Explicit NULL salary: NOT NULL failure
INSERT INTO employee VALUES (105, NULL, 'Amit', 28, 'Pune');
-- CHECK boundary: fails
INSERT INTO employee VALUES (105, 90000, 'Amit', 24, 'Pune');
```

In ordinary SQLite, CHECK(age > 24) does not reject NULL by itself; use NOT NULL when age is mandatory. Ordinary SQLite type affinity is not rigid type validation. STRICT tables or explicit type checks help enforce appropriate types.

# PART D — FOREIGN KEY PRACTICAL

## 17. Parent and child tables

The lecture uses employee as the parent and department as the child. The child employee_id references the parent employee_id. This is a teaching model; in a typical company schema the departments table is often the parent of employees, as shown in Chapter 2.

```mermaid
erDiagram
 EMPLOYEE o|--o{ DEPARTMENT : referenced_by
 EMPLOYEE {
  int employee_id PK
  real employee_salary
  text employee_name UK
  int employee_age
  text city
 }
 DEPARTMENT {
  int department_id PK
  text department_name
  int employee_id FK
 }
```

## 18. Creating the child table

Enable foreign key enforcement for the SQLite connection before a transaction.

```sql
PRAGMA foreign_keys = ON;
CREATE TABLE department (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT,
    employee_id INTEGER,
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id)
);
```

FOREIGN KEY specifies the child column; REFERENCES specifies the parent table and key. Here, the available parent employee IDs are 101 and 102 after the core lecture inserts.

## 19. Valid and invalid foreign keys

```sql
-- Invalid: employee 106 does not exist
INSERT INTO department VALUES (2011, 'Data Analytics', 106);
-- Valid: employee 101 exists
INSERT INTO department VALUES (2011, 'Data Analytics', 101);
-- Valid: employee 102 exists
INSERT INTO department VALUES (2012, 'Data Engineering', 102);
-- Valid: a reference may repeat
INSERT INTO department VALUES (2013, 'Reporting', 101);
```

Expected invalid error: FOREIGN KEY constraint failed.

| Foreign key | Result (with enforcement on) |
|---|---|
| 101 | Accepted |
| 102 | Accepted |
| 106 | Rejected |
| 101 again | Accepted |
| NULL | Accepted if nullable |

Foreign keys preserve referential integrity. They prevent invalid references rather than requiring every foreign key to be unique. See [interactive foreign-key demo](Flashcards.html#fk-demo).

```sql
PRAGMA foreign_key_list(department);
PRAGMA foreign_key_check;
```

The latter returns no rows when there are no violations. These inspection commands are SQLite-specific additions.

# PART E — CONSOLIDATED PRACTICE AND REVISION

## 20. Complete hands-on SQLite practical

Use a fresh database to avoid conflicts with earlier chapters. Run [Practice.sql](Practice.sql) on a new database, then run the commented invalid queries one at a time.

```sql
PRAGMA foreign_keys = ON;

CREATE TABLE students (
    name TEXT,
    subject TEXT,
    age INTEGER,
    student_id TEXT
);

INSERT INTO students (name, subject, student_id, age)
VALUES ('Mulik Shrikant Dattatray', 'Data Analytics', 'ABC1001', 25);

INSERT INTO students (name, subject, student_id, age)
VALUES ('Mulik Shrikant Dattatray', 'Data Analytics', 'ABC1001', 25);

INSERT INTO students VALUES
    ('Abhishek', 'Data Analytics', 26, 'ABC1002'),
    ('Rahul', 'Data Engineering', 28, 'QWE110'),
    ('Puja', 'Analytics', 29, 'QWE233');

SELECT * FROM students;

CREATE TABLE employee (
    employee_id INTEGER PRIMARY KEY,
    employee_salary REAL NOT NULL,
    employee_name TEXT UNIQUE,
    employee_age INTEGER CHECK (employee_age > 24),
    city TEXT DEFAULT 'Bangalore'
);

INSERT INTO employee VALUES (101, 100000, 'Abhishek', 25, 'Lucknow');

INSERT INTO employee (
    employee_id, employee_name, employee_age, employee_salary
) VALUES (102, 'Abhishek Singh', 29, 200000);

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

SELECT * FROM employee;
SELECT * FROM department;
PRAGMA foreign_key_check;
```

Expected on a fresh database: 5 students (two identical rows, i.e. one extra duplicate copy, and three other records), 2 employees, 3 department rows, zero foreign key violations. This consolidated script is separate from the classroom three-copy demonstration in section 6.

## 21. Thinking approach for practical questions

```mermaid
flowchart TD
 A[Identify target table and business requirements] --> B[Choose data types]
 B --> C[Apply relevant constraints]
 C --> D[CREATE TABLE]
 D --> E[INSERT with correct column-value mapping]
 E --> F[Validate count, type, constraints and parent references]
 F --> G[SELECT and verify results]
```

When an INSERT fails, check: table existence, number of values, mapping/order, data types, NOT NULL, UNIQUE/PRIMARY KEY, CHECK, and FOREIGN KEY. Default values depend on omitted columns, not missing positions.

## 22. Interview revision and active recall

[Flashcards with revealable answers](Flashcards.md) · [Interactive learning and simulations](Flashcards.html) (download and open in browser).

## 23. Mastery checklist

[Mastery checklist](Mastery-Checklist.md) · [Interactive checklist](Flashcards.html#mastery).

## Final revision sheet

| Requirement | Syntax |
|---|---|
| Create table | CREATE TABLE name (...) |
| Retrieve all | SELECT * FROM name; |
| Explicit insert | INSERT INTO name (a,b) VALUES (1,2); |
| Positional insert | INSERT INTO name VALUES (1,2); |
| Multi-row insert | INSERT INTO name (a,b) VALUES (1,2),(3,4); |
| Unique identity | INTEGER PRIMARY KEY |
| Mandatory value | NOT NULL |
| Prevent duplicates | UNIQUE |
| Validate condition | CHECK (age > 24) |
| Default value | DEFAULT 'Bangalore' |
| Related key | FOREIGN KEY (id) REFERENCES parent(id) |
| Enable FK | PRAGMA foreign_keys = ON; |

SQLite-specific clarifications and examples supplement the lecture, which was demonstrated using SQL Server. References: [INSERT](https://www.sqlite.org/lang_insert.html), [CREATE TABLE](https://www.sqlite.org/lang_createtable.html), [Datatypes](https://www.sqlite.org/datatype3.html), [Foreign keys](https://www.sqlite.org/foreignkeys.html).

[Back to master index](../README.md)


## Supplement — Advanced DML, DDL and transactions

Supplementary synthetic examples; run Practice.sql supplement in order on a disposable connection with SQLite 3.35+ (fixture names reserved for practice). Original lecture content preserved. Chapter 13 covers deterministic deletion and stale-version prevention.

### SQL command categories
DDL defines structures; DML modifies records; SELECT retrieves; TCL manages transaction boundaries. DQL/DML classification varies. SQLite has no native TRUNCATE, MERGE, GRANT or REVOKE.

```sql
SELECT sqlite_version();
```
Expected: Version depends on environment.

### INSERT SELECT and CTAS
INSERT INTO SELECT loads an existing schema by positional mapping and enforces destination constraints. CTAS creates a table with inferred declared types but no inherited constraints, indexes or triggers. TEMP tables persist within connection, unlike statement-scoped CTEs.

```sql
CREATE TEMP TABLE dml03_source(id INTEGER PRIMARY KEY,k TEXT,a INTEGER,s TEXT); INSERT INTO dml03_source VALUES(101,'A',1500,'Completed'),(102,'B',800,'Failed'),(103,'A',2500,'Completed'); CREATE TEMP TABLE dml03_target(id INTEGER PRIMARY KEY,k TEXT,a INTEGER); INSERT INTO dml03_target SELECT id,k,a FROM dml03_source WHERE s='Completed'; CREATE TEMP TABLE dml03_snapshot AS SELECT * FROM dml03_target; SELECT COUNT(*) FROM dml03_snapshot;
```
Expected: 2 rows.

### UPDATE and conditional updates
UPDATE changes existing records; omitted WHERE targets all rows. Preview exact predicate with SELECT. CASE supports different assignments. Expressions normally read original row values; use explicit NULL policy.

```sql
UPDATE dml03_target SET a=CASE WHEN a>=2000 THEN a+100 ELSE a END WHERE k='A'; SELECT id,a FROM dml03_target ORDER BY id;
```
Expected: 101:1500; 103:2600.

### Correlated UPDATE and UPDATE FROM
Use correlated scalar lookup plus EXISTS guard for unmatched rows. SQLite UPDATE FROM since 3.33; if multiple source rows match one target, chosen source is arbitrary. Preaggregate or deduplicate source deterministically.

```sql
CREATE TEMP TABLE dml03_adjust(id INTEGER PRIMARY KEY,delta INTEGER); INSERT INTO dml03_adjust VALUES(101,50); UPDATE dml03_target AS t SET a=a+(SELECT delta FROM dml03_adjust AS s WHERE s.id=t.id) WHERE EXISTS(SELECT 1 FROM dml03_adjust AS s WHERE s.id=t.id); SELECT id,a FROM dml03_target ORDER BY id;
```
Expected: 101:1550; 103:2600.

### DELETE and referential integrity
DELETE removes rows, WHERE optional; preview first. Foreign keys can restrict, cascade or set NULL depending on definitions and enforcement. DELETE without WHERE preserves structure, not necessarily identity sequence. TRUNCATE is not SQLite syntax; dialect semantics differ.

```sql
SAVEPOINT dml03_delete; DELETE FROM dml03_target WHERE id=101; SELECT COUNT(*) FROM dml03_target; ROLLBACK TO dml03_delete; RELEASE dml03_delete;
```
Expected: 1 before rollback; 2 after.

### ALTER TABLE and DROP
SQLite supports rename table/column, add column, drop column (3.35+); restrictions apply for constraints and dependencies. Complex changes may require table rebuild; preserve constraints/indexes/triggers, validate foreign keys. DROP TABLE removes structure and rows. IF EXISTS does not make destructive commands safe.

```sql
ALTER TABLE dml03_snapshot ADD COLUMN batch_id TEXT DEFAULT 'b1'; ALTER TABLE dml03_snapshot RENAME COLUMN batch_id TO load_batch; SELECT load_batch,COUNT(*) FROM dml03_snapshot GROUP BY load_batch;
```
Expected: b1,2.

### Transactions and ACID
Atomicity all-or-nothing transaction; consistency preserves defined constraints/invariants when application logic is correct; isolation controls concurrent visibility; durability committed changes survive under appropriate storage/settings. SQLite autocommit outside explicit transaction, single writer; BEGIN DEFERRED default, IMMEDIATE reserves write transaction; COMMIT persists, ROLLBACK undoes. Failed statement does not always roll back entire transaction.

```sql
SAVEPOINT dml03_transfer; UPDATE dml03_target SET a=a-100 WHERE id=101; UPDATE dml03_target SET a=a+100 WHERE id=103; SELECT SUM(a) FROM dml03_target; ROLLBACK TO dml03_transfer; RELEASE dml03_transfer;
```
Expected: 4150 unchanged by transfer; rollback restores original values.

### SAVEPOINT and error handling
SAVEPOINT names nested recovery points. ROLLBACK TO undoes later changes but keeps savepoint active; RELEASE removes savepoint, outermost release commits if no enclosing transaction. Use application error handling; check affected rows and business invariants, rollback on failure.

```sql
SAVEPOINT dml03_outer; UPDATE dml03_target SET a=a+10 WHERE id=101; SAVEPOINT dml03_inner; UPDATE dml03_target SET a=a+99 WHERE id=103; ROLLBACK TO dml03_inner; RELEASE dml03_inner; SELECT id,a FROM dml03_target ORDER BY id; ROLLBACK TO dml03_outer; RELEASE dml03_outer;
```
Expected: 1560,2600 inside outer; restored 1550,2600.

### Conflict handling and UPSERT
SQLite UPSERT 3.24+ uses ON CONFLICT(unique key) DO NOTHING or DO UPDATE. excluded refers to proposed input. INSERT OR IGNORE may suppress other applicable constraint violations; REPLACE can delete existing rows and insert new ones, with FK/trigger consequences. Prefer targeted conflict policy.

```sql
INSERT INTO dml03_target VALUES(101,'A',9999) ON CONFLICT(id) DO NOTHING; INSERT INTO dml03_target VALUES(101,'A',1600) ON CONFLICT(id) DO UPDATE SET a=excluded.a; SELECT id,a FROM dml03_target WHERE id=101;
```
Expected: 101,1600.

### Version-aware incremental load
Deduplicate staging keys by version and stable tie-breaker, then UPSERT only newer versions. Equal version conflicts need explicit policy. INSERT SELECT with ON CONFLICT should include WHERE true or real predicate to avoid SQLite parser ambiguity. Unique NOT NULL business key required for idempotency.

```sql
CREATE TEMP TABLE dml03_current(k TEXT NOT NULL PRIMARY KEY,v INTEGER NOT NULL,a INTEGER); INSERT INTO dml03_current VALUES('A',2,200); WITH stage(id,k,v,a) AS (VALUES(1,'A',1,100),(2,'A',3,300),(3,'B',1,50)),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY v DESC,id DESC) AS rn FROM stage) INSERT INTO dml03_current(k,v,a) SELECT k,v,a FROM r WHERE rn=1 ON CONFLICT(k) DO UPDATE SET v=excluded.v,a=excluded.a WHERE excluded.v>dml03_current.v; SELECT * FROM dml03_current ORDER BY k;
```
Expected: A,3,300; B,1,50.

### MERGE and source-target synchronization
MERGE in other dialects may handle matched updates and unmatched inserts/deletes; exact syntax varies. SQLite uses targeted UPSERT plus separate DELETE when full authoritative snapshot requires removal. Never delete absent keys from partial incremental batch. Wrap related statements in transaction.

```sql
SAVEPOINT dml03_sync; DELETE FROM dml03_current WHERE NOT EXISTS(SELECT 1 FROM (SELECT 'A' AS k) AS src WHERE src.k=dml03_current.k); SELECT * FROM dml03_current; ROLLBACK TO dml03_sync; RELEASE dml03_sync;
```
Expected: A only before rollback; B restored.

### RETURNING and affected rows
SQLite RETURNING since 3.35 returns modified rows for top-level INSERT/UPDATE/DELETE; output order not guaranteed, not usable as a CTE result in SQLite, does not report auxiliary trigger/FK changes. changes() reports direct changes from most recent DML; not equivalent to full business validation.

```sql
UPDATE dml03_target SET a=a+1 WHERE id=101 RETURNING id,a; SELECT changes();
```
Expected: 101,1601; changes=1.

### Safe full refresh and validation
Stage data, validate keys/counts and expected totals, then replace target contents transactionally. Avoid DROP/CTAS if target constraints must survive. Empty source may signal upstream failure rather than legitimate empty dataset; validate first. Use bound parameters in application SQL.

```sql
SAVEPOINT dml03_refresh; DELETE FROM dml03_target; INSERT INTO dml03_target SELECT id,k,a FROM dml03_source WHERE s='Completed'; SELECT COUNT(*),SUM(a) FROM dml03_target; ROLLBACK TO dml03_refresh; RELEASE dml03_refresh; DROP TABLE dml03_current; DROP TABLE dml03_adjust; DROP TABLE dml03_snapshot; DROP TABLE dml03_target; DROP TABLE dml03_source;
```
Expected: 2,4000 before rollback; temporary fixtures cleaned up.
