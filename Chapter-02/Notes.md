# SQL Mastery — Chapter 2: Data Types and Constraints

**Level:** Beginner to strong fundamentals  
**SQL dialect:** SQLite  
**Source:** PNP Lecture 2 — Data Types and Constraints  
**Objective:** Choose appropriate data types, define rules for stored data and create reliable relational database tables.

In Chapter 1, we understood databases, RDBMS, SQL, database architecture and the basic syntax for creating tables. In Chapter 2 we study the two building blocks required before creating a table.

```mermaid
flowchart TD
 T[Creating a table] --> D["Data types: What kind of data can we store?"]
 T --> C["Constraints: What rules must the data follow?"]
 D --> A["INTEGER, TEXT, REAL"]
 C --> B["PRIMARY KEY, NOT NULL"]
```

# PART A — DATA TYPES

## 1. Introduction to data types

### 1.1 What is a data type?

A **data type describes the kind of value that can be stored or processed.**

The instructor uses a container analogy: just as we select an appropriate container to store water, we choose an appropriate type to represent information. Names are text, ages are integers and measurements may be real numbers.

### 1.2 Why do we need data types?

| Column | Example value | Intended SQLite type |
|---|---|---|
| employee_id | 101 | INTEGER |
| employee_name | Rahul | TEXT |
| age | 25 | INTEGER |
| salary | 50000.50 | REAL (illustrative; see exact money below) |
| phone_number | '0987654321' | TEXT |
| joining_date | '2026-01-15' | TEXT |

Data types help us represent information correctly, perform suitable calculations, compare values and design meaningful schemas. Strongly typed systems restrict accepted types; SQLite has flexible typing by default.

### 1.3 Character vs string

A character is an individual symbol, e.g. A, B, C, 7 or @. A string is a sequence of characters, e.g. Rahul, Mulik Shrikant Dattatray, Data Engineering or SQL123. String literals use single quotes.

```sql
SELECT 'Mulik Shrikant Dattatray';
SELECT LENGTH('Mulik Shrikant Dattatray') AS name_length;
```

Output: 23.

> **Quick revision**
> - Data type describes the kind of value being represented.
> - Character = individual symbol; string = sequence of characters.
> - String literals use single quotes.
> - LENGTH() returns the length of a text value.

## 2. String data types — CHAR and VARCHAR

Both CHAR and VARCHAR are traditional database declarations used to store strings.

### 2.1 CHAR — Fixed-length character type

In systems implementing fixed-length character types, CHAR(n) represents a fixed-length field. n is its declared length.

```sql
-- Illustrative traditional type declarations:
CHAR(10)
CHAR(20)
CHAR(30)
```

Suppose employee_name is CHAR(10) and we store Abhishek (eight characters). Traditional fixed-length behaviour generally pads shorter strings with spaces.

```text
|A|b|h|i|s|h|e|k|·|·|
  8 characters    2 padding spaces
```

Dots indicate padding spaces, not literal periods. Physical storage and padding depend on the database engine.

### 2.2 What happens when the value exceeds the declared length?

| Input | Length | Traditional CHAR(10) behaviour |
|---|---:|---|
| Rahul | 5 | Fits, with padding |
| Abhishek | 8 | Fits, with padding |
| 1234567890 | 10 | Fits exactly |
| 12345678901 | 11 | Exceeds length |

Many databases reject oversized values; some configurations truncate or handle them differently. SQLite does not automatically enforce CHAR(10).

### 2.3 When should we use CHAR?

| Information | Expected length | Traditional type |
|---|---:|---|
| Indian domestic mobile number, digits only | 10 | CHAR(10) |
| Indian PIN code | 6 | CHAR(6) |
| Country code | 2 | CHAR(2) |
| Fixed-length product code | 8 | CHAR(8) |

Use fixed-length types where the format really is fixed. For international phone numbers or changing formats, variable-length text may be more appropriate.

## 3. VARCHAR — Variable-length character type

### 3.1 What is VARCHAR?

VARCHAR(n) is a traditional variable-length character field with a declared maximum length. Example: employee_name VARCHAR(30).

If we store Mulik Shrikant Dattatray, the actual content contains 23 characters, with seven positions remaining within the declared limit. VARCHAR generally does not pad to the maximum length. In the original classroom VARCHAR(20) example, a 16-character name stores 16 characters rather than 20. The adapted full name exceeds a traditional 20-character limit. There can be additional length metadata.

### 3.2 Understanding variable-length storage

The cinema-hall analogy from the lecture (17:55–18:42): a hall can accommodate 20 people but only 13 arrive, leaving seven unused seats. The instructor imagines removing the seven unused chairs before arrival. A fixed-length arrangement reserves the full conceptual capacity; a variable-length arrangement represents the occupied portion. This is a conceptual analogy, not a literal description of physical database allocation.

```text
CHAR(30):    Mulik Shrikant Dattatray·······
VARCHAR(30): Mulik Shrikant Dattatray
```

See the [interactive CHAR/VARCHAR demonstration](Flashcards.html#string-demo). It is a conceptual demonstration of traditional behaviour, not SQLite's actual physical storage format.

### 3.3 When should we use VARCHAR?

Names, email addresses, addresses, product names and city names have varying lengths. For example Rahul and Abhishek Singh, Pune and Bengaluru.

## 4. CHAR vs VARCHAR — Important interview concept

| Feature | CHAR | VARCHAR |
|---|---|---|
| Full form | Character | Variable character |
| Length | Fixed | Variable |
| Padding | Generally padded | Generally not padded |
| Suitable for | Fixed-length values | Variable-length values |
| Example | PIN code | Employee name |
| Storage efficiency | May waste capacity with short values | Generally better for varying lengths |
| Performance | Engine/workload dependent | Engine/workload dependent |

### 4.1 Is CHAR always faster than VARCHAR?

The instructor associates fixed-length storage with simpler handling and variable-length storage with additional length management. This is not a universal performance rule: the database engine, storage format, indexes, workload and data volume matter. Remember fixed versus variable length rather than guaranteed speed.

### 4.2 Maximum length of CHAR and VARCHAR

The lecture mentions CHAR 255 and VARCHAR 65,535. These are MySQL-related limits, not universal SQL limits; effective VARCHAR maximum depends on row size, encoding and other columns. SQL Server and other databases differ. SQLite does not enforce these declared lengths in the same way. Choose realistic limits based on business requirements, not an assumption that names cannot exceed a particular length.

> **Quick revision**
> - CHAR = fixed-length; VARCHAR = variable-length.
> - Traditional CHAR generally pads shorter values.
> - VARCHAR is useful for names, emails and addresses.
> - Length limits and performance are database-specific.

## 5. CHAR and VARCHAR in SQLite

### 5.1 How does SQLite handle CHAR and VARCHAR?

Both declarations receive TEXT affinity. SQLite does not automatically pad CHAR or enforce declared VARCHAR length.

```sql
CREATE TABLE character_demo (
    fixed_name CHAR(10),
    variable_name VARCHAR(10)
);
INSERT INTO character_demo VALUES ('Rahul', 'Rahul');

SELECT fixed_name, LENGTH(fixed_name) AS char_length,
       variable_name, LENGTH(variable_name) AS varchar_length
FROM character_demo;
```

| fixed_name | char_length | variable_name | varchar_length |
|---|---:|---|---:|
| Rahul | 5 | Rahul | 5 |

### 5.2 Does SQLite enforce VARCHAR length?

```sql
INSERT INTO character_demo
VALUES ('Abhishek Singh', 'Abhishek Singh');
```

Accepted despite the declared length of 10.

### 5.3 Enforce a maximum length with CHECK

```sql
CREATE TABLE employee_names (
    employee_name TEXT CHECK (LENGTH(employee_name) <= 30)
);
CREATE TABLE required_names (
    employee_name TEXT NOT NULL CHECK (LENGTH(employee_name) <= 30)
);
```

### 5.4 Enforce exact length

```sql
CREATE TABLE contact_details (
    phone_number TEXT NOT NULL CHECK (LENGTH(phone_number) = 10),
    pin_code TEXT NOT NULL CHECK (LENGTH(pin_code) = 6)
);
CREATE TABLE phone_details (
    phone_number TEXT NOT NULL
        CHECK (LENGTH(phone_number) = 10
               AND phone_number NOT GLOB '*[^0-9]*')
);
```

Length alone does not ensure all characters are digits. GLOB performs pattern matching; the second check rejects any non-ASCII digit.

> **Quick revision — SQLite**
> - CHAR and VARCHAR both receive TEXT affinity.
> - Neither automatic CHAR padding nor VARCHAR length enforcement occurs.
> - Prefer TEXT and CHECK(LENGTH(...)) for length rules.

## 6. Integer data types — INT and BIGINT

### 6.1 What is an integer?

A whole number without a fractional component, such as -100, 0, 25, 5000 or 100000. Ages, quantities and order counts are examples.

### 6.2 INT vs BIGINT

| Property | INT (typical signed) | BIGINT (typical signed) |
|---|---:|---:|
| Storage | 4 bytes | 8 bytes |
| Minimum | -2,147,483,648 | -9,223,372,036,854,775,808 |
| Maximum | 2,147,483,647 | 9,223,372,036,854,775,807 |
| Use | Ordinary whole numbers | Very large whole numbers |

Traditional systems may need BIGINT for identifiers in applications processing billions of transactions.

### 6.3 Integer data types in SQLite

SQLite INTEGER supports signed 64-bit integers; INT and BIGINT declarations both receive INTEGER affinity. Physical integer storage can vary with value size.

```sql
CREATE TABLE employee_age (employee_id INTEGER, age INTEGER);
INSERT INTO employee_age VALUES (101, 25);
SELECT * FROM employee_age;
```

Output: employee_id 101, age 25.

### 6.4 Should every number be stored as INTEGER?

| Information | Recommended SQLite type | Reason |
|---|---|---|
| Age | INTEGER | Numerical comparison and calculation |
| Quantity | INTEGER | Arithmetic |
| Employee ID | INTEGER or TEXT | Identifier format |
| Phone number | TEXT | Identifier |
| PIN code | TEXT | Postal identifier |
| Bank account number | TEXT | Preserve representation |
| Aadhaar number | TEXT | Identifier |

The lecture advises considering whether calculations are required. More generally, choose based on the meaning of the data: age is normally numerical even if we do not currently calculate with it.

### 6.5 Why store phone numbers as text?

```sql
SELECT CAST('0987654321' AS INTEGER) AS number_value,
       '0987654321' AS text_value;
```

| number_value | text_value |
|---:|---|
| 987654321 | 0987654321 |

Integer conversion loses leading zeros. Text also preserves country prefixes, spaces and hyphens. See [interactive identifier demo](Flashcards.html#number-demo).

> **Quick revision**
> - INTEGER stores whole numbers.
> - Traditional INT is commonly 32-bit; BIGINT commonly 64-bit.
> - SQLite INTEGER supports signed 64-bit integers.
> - Digits alone do not make a value a numerical quantity.
> - Phone numbers and PIN codes generally belong in TEXT.

## 7. Decimal data types — FLOAT and REAL

### 7.1 What is a decimal value?

Numbers may contain fractional components, e.g. 23.4, 67.89, 100.50, 457.68. The lecture introduces FLOAT for these values.

### 7.2 When do we use floating-point types?

Temperatures (36.7), weight (75.45), height (180.5), distance (12.75), average rating (4.6) and percentage (85.75).

### 7.3 FLOAT in SQLite

SQLite uses REAL for floating-point numbers. FLOAT and DOUBLE declarations generally receive REAL affinity.

```sql
CREATE TABLE measurements (
    measurement_id INTEGER,
    weight REAL,
    temperature REAL
);
INSERT INTO measurements VALUES (1, 75.45, 36.7);
SELECT * FROM measurements;
```

Output: 1, 75.45, 36.7.

### 7.4 Precision and scale

A traditional exact decimal declaration is DECIMAL(10,2).

```text
12345678 . 90
^^^^^^^^   ^^
8 before   scale 2
Precision: 10 total digits
```

Precision = total digits; scale = digits after the decimal point. The lecture introduces size and decimal places. Exact decimal syntax differs across databases. SQLite DECIMAL(10,2) does not automatically enforce precision or scale.

### 7.5 Should we use REAL for financial calculations?

Floating-point arithmetic is approximate, so it is not ideal for exact money calculations.

```sql
SELECT 0.1 + 0.2;
SELECT (0.1 + 0.2) = 0.3;
```

The first result may display as 0.3; the second returns 0 (false) due to binary floating-point representation.

For exact monetary calculations, store integer minor currency units, such as paise.

| Amount | Paise |
|---:|---:|
| ₹100.50 | 10050 |
| ₹499.99 | 49999 |
| ₹50000.75 | 5000075 |

```sql
CREATE TABLE salaries (employee_id INTEGER, salary_paise INTEGER);
INSERT INTO salaries VALUES (101, 5000075);
SELECT employee_id, salary_paise / 100.0 AS salary_rupees FROM salaries;
```

Output: 101, 50000.75. Integer storage avoids ordinary floating-point addition/subtraction errors within the supported integer range; dividing by 100.0 is for display.

> **Quick revision**
> - FLOAT/REAL represent floating-point values.
> - SQLite uses REAL.
> - Precision = total digits; scale = fractional digits.
> - Floating-point arithmetic is approximate.
> - For exact money arithmetic, integer paise is useful.

## 8. Date and time data types

### 8.1 DATE

Calendar date without time, commonly YYYY-MM-DD, e.g. 2026-11-30. Useful for date of birth and joining date.

### 8.2 DATETIME

Combination of date and time, e.g. 2026-11-30 20:30:45. Fractional seconds can also be represented: 2026-11-30 20:30:45.954 (954 milliseconds). Useful for orders, transactions, appointments and events.

### 8.3 TIMESTAMP

A timestamp represents time associated with an event: creation, modification, transaction, system event, pipeline ingestion or audit logging. Dedicated TIMESTAMP types may be configured to receive the current time automatically on insertion. This depends on the database and definition; it is not universal.

## 9. DATETIME vs TIMESTAMP

### 9.1 Traditional database comparison (MySQL-style)

| Feature | DATETIME | TIMESTAMP |
|---|---|---|
| Stores | Date and time | Date and time |
| Typical MySQL year range | 1000–9999 | 1970–2038 UTC |
| Time zone handling in MySQL | No automatic time zone conversion | Time zone conversion |
| Automatic current time | Can be configured | Can be configured |
| Common use | Business dates and appointments | Event times and audit information |
| Performance | Implementation dependent | Implementation dependent |

### 9.2 Year 2038 problem

Traditional signed 32-bit Unix timestamps count seconds since 1970-01-01 00:00:00 UTC. Their finite range causes the 2038 overflow problem. Modern representations can use wider integers; the limitation is not universal.

### 9.3 Is TIMESTAMP always faster?

No. The lecture connects smaller range to speed, but the range alone does not determine query performance. Storage, indexes, implementation and workload matter.

### 9.4 Practical data engineering example

An order occurs at 8 PM; the pipeline loads it at 8:05 PM.

```mermaid
flowchart LR
 A["8:00 PM — Order placed (event time)"] -->|5-minute delay| B["8:05 PM — Data loaded (ingestion time)"]
```

| Column | Value (same time zone) |
|---|---|
| event_time | 2026-11-30 20:00:00 |
| ingested_at | 2026-11-30 20:05:00 |

Event time is when the business activity occurs. Ingestion time is when the destination receives the record. Automatic insertion time does not necessarily capture the original event.

## 10. Date and time handling in SQLite

### 10.1 Does SQLite have dedicated date/time storage classes?

No. SQLite represents date/time using TEXT (standard formatted strings), INTEGER (Unix timestamp, commonly seconds) or REAL (Julian day number). Our beginner exercises use consistent formatted TEXT.

### 10.2 Creating date columns

```sql
CREATE TABLE employee_dates (
    employee_id INTEGER,
    date_of_birth TEXT,
    joining_date TEXT
);
INSERT INTO employee_dates VALUES (101, '1997-10-14', '2026-01-15');
```

Dates are quoted string literals.

### 10.3 Date and time functions

| Function | Purpose |
|---|---|
| DATE() | Formatted date |
| TIME() | Formatted time |
| DATETIME() | Formatted date and time |
| STRFTIME() | Format/extract date information |
| UNIXEPOCH() | Unix timestamp |

```sql
SELECT DATE('2026-11-30 20:30:45');     -- 2026-11-30
SELECT TIME('2026-11-30 20:30:45');     -- 20:30:45
SELECT DATETIME('2026-11-30 20:30:45'); -- 2026-11-30 20:30:45
```

### 10.4 Automatically capture current timestamp

```sql
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    food_name TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO orders (order_id, food_name) VALUES (1, 'Pizza');
SELECT * FROM orders;
```

Illustrative result: 1, Pizza, 2026-11-30 14:30:00. Actual timestamp depends on execution time. CURRENT_TIMESTAMP returns UTC.

### 10.5 UTC vs IST

IST = UTC + 5 hours 30 minutes.

```sql
SELECT DATETIME('2026-11-30 14:30:00', '+5 hours', '+30 minutes')
    AS indian_time;
```

Output: 2026-11-30 20:00:00. Storing consistent UTC timestamps and converting for display is often useful.

### 10.6 Can a timestamp be modified?

```sql
UPDATE orders SET created_at = '2026-11-30 14:35:00' WHERE order_id = 1;
```

Yes, subject to permissions and constraints. Avoid changing audit or creation timestamps without a valid reason.

> **Quick revision**
> - DATE = calendar date; DATETIME = date and time.
> - TIMESTAMP represents event time information.
> - SQLite has no dedicated date/time storage class.
> - Use formatted TEXT consistently.
> - DEFAULT CURRENT_TIMESTAMP captures creation time in UTC.
> - Event time differs from ingestion time.

## 11. SQLite storage classes and type affinity

### 11.1 Five storage classes

| Storage class | Stores | Example |
|---|---|---|
| NULL | Unknown/missing value | NULL |
| INTEGER | Whole numbers | 25 |
| REAL | Floating-point numbers | 25.75 |
| TEXT | Strings | 'Rahul' |
| BLOB | Binary data | X'4142' |

### 11.2 What is type affinity?

A column's preferred type. Ordinary SQLite tables are dynamically typed: the declaration influences conversion and storage rather than rigidly restricting every value.

| Affinity | Example declarations |
|---|---|
| INTEGER | INT, INTEGER, BIGINT |
| TEXT | TEXT, CHAR, VARCHAR |
| REAL | REAL, FLOAT, DOUBLE |
| NUMERIC | DECIMAL, BOOLEAN, DATE, DATETIME |
| BLOB | BLOB or no declared type |

NUMERIC is an affinity, not a separate storage class.

### 11.3 TYPEOF()

```sql
SELECT TYPEOF(100), TYPEOF(100.50), TYPEOF('100'), TYPEOF(NULL);
```

Output: integer, real, text, null.

### 11.4 Dynamic typing example

```sql
CREATE TABLE typing_demo (age INTEGER);
INSERT INTO typing_demo VALUES (25), ('30'), ('Unknown');
SELECT age, TYPEOF(age) AS actual_type FROM typing_demo;
```

| age | actual_type |
|---|---|
| 25 | integer |
| 30 | integer |
| Unknown | text |

Ordinary SQLite can store non-convertible text in an INTEGER-affinity column.

### 11.5 STRICT tables

SQLite 3.37.0+ supports STRICT tables with more restrictive typing.

```sql
CREATE TABLE strict_employees (employee_id INTEGER PRIMARY KEY, age INTEGER) STRICT;
INSERT INTO strict_employees VALUES (101, 25); -- accepted
INSERT INTO strict_employees VALUES (102, 'Unknown'); -- rejected
```

Type affinity and STRICT are additional SQLite-specific concepts.

> **Quick revision**
> - Five storage classes and five affinities are distinct concepts.
> - SQLite ordinary tables are dynamically typed.
> - TYPEOF() inspects actual storage class.
> - STRICT provides stronger type enforcement.

# PART B — CONSTRAINTS

## 12. Introduction to constraints

### 12.1 What is a constraint?

A **constraint is a rule applied to a table or column to maintain valid, consistent and reliable data.** Employee IDs should be unique; names present; registered emails unique; age valid; department existing.

```mermaid
flowchart TD
 I[Incoming data] --> C[Database constraints]
 C -->|Valid| A[Accepted]
 C -->|Invalid| R[Rejected]
```

### 12.2 Main constraints covered

| Constraint | Purpose |
|---|---|
| NOT NULL | Requires a non-NULL value |
| UNIQUE | Prevents duplicate non-NULL values |
| DEFAULT | Supplies a value when omitted |
| CHECK | Validates a condition |
| PRIMARY KEY | Uniquely identifies a record |
| FOREIGN KEY | Maintains relationships |

## 13. Understanding NULL

### 13.1 What is NULL?

NULL represents a missing, absent or unknown value. For example, employee Priya has not provided a phone number.

| employee_id | employee_name | phone_number |
|---:|---|---|
| 101 | Rahul | 9876543210 |
| 102 | Priya | NULL |
| 103 | Amit | 9876543212 |

### 13.2 NULL vs zero vs empty string

| Value | Meaning |
|---|---|
| NULL | Missing or unknown |
| 0 | Numerical zero |
| '' | Empty string |
| ' ' | A string containing a space |
| 'NULL' | Text containing the letters NULL |

The lecture uses an empty-container analogy. More precisely, NULL is an absence marker, not necessarily a reserved block of empty memory.

### 13.3 How do we check for NULL?

```sql
-- Incorrect:
SELECT * FROM employees WHERE phone_number = NULL;
-- Correct:
SELECT * FROM employees WHERE phone_number IS NULL;
SELECT * FROM employees WHERE phone_number IS NOT NULL;
```

### 13.4 Why can't we use =?

Unknown values do not establish equality. If two salaries are unknown, we cannot conclude they are equal.

```sql
SELECT NULL = NULL; -- NULL, not true
```

> **Quick revision**
> - NULL is distinct from zero and empty strings.
> - Use IS NULL / IS NOT NULL.
> - Equality with unknown values returns unknown.

## 14. NOT NULL constraint

### 14.1 Definition and syntax

Prevents a column from storing NULL.

```sql
CREATE TABLE employee_names_demo (
    employee_id INTEGER,
    employee_name TEXT NOT NULL
);
```

### 14.2 Valid insertion

```sql
INSERT INTO employee_names_demo VALUES (101, 'Rahul');
```

### 14.3 Invalid insertion

```sql
INSERT INTO employee_names_demo VALUES (102, NULL);
```

Error: NOT NULL constraint failed.

### 14.4 Omitting the column

```sql
INSERT INTO employee_names_demo (employee_id) VALUES (103);
```

Rejected because no default is specified and the omitted column would be NULL.

### 14.5 Does NOT NULL prevent empty strings?

No. INSERT INTO employee_names_demo VALUES (104, ''); is accepted.

```sql
CREATE TABLE valid_employee_names (
    employee_name TEXT NOT NULL CHECK (LENGTH(TRIM(employee_name)) > 0)
);
```

| Input | NOT NULL only | NOT NULL + CHECK |
|---|---|---|
| Rahul | Accepted | Accepted |
| NULL | Rejected | Rejected |
| '' | Accepted | Rejected |
| '   ' | Accepted | Rejected |

TRIM removes surrounding spaces by default.

> **Quick revision**
> - NOT NULL prevents missing values, not empty strings.
> - Combine with CHECK to enforce additional validity rules.

## 15. UNIQUE constraint

### 15.1 Definition

Prevents duplicate non-NULL values in a column or combination of columns. The lecture uses names, but names can legitimately repeat; email addresses or employee codes are often better examples.

### 15.2 Creating a UNIQUE column

```sql
CREATE TABLE employee_emails (employee_id INTEGER, email TEXT UNIQUE);
INSERT INTO employee_emails VALUES (101, 'rahul@example.com');
INSERT INTO employee_emails VALUES (102, 'rahul@example.com'); -- fails
```

Error: UNIQUE constraint failed.

### 15.3 Can UNIQUE contain NULL?

```sql
INSERT INTO employee_emails VALUES (103, NULL);
INSERT INTO employee_emails VALUES (104, NULL);
```

Both accepted in SQLite unless NOT NULL is also specified.

| employee_id | email | Status |
|---:|---|---|
| 101 | rahul@example.com | Accepted |
| 102 | rahul@example.com | Rejected |
| 103 | NULL | Accepted |
| 104 | NULL | Accepted |

### 15.4 Interactive example

[Try inserting into a UNIQUE column](Flashcards.html#unique-demo). Non-NULL duplicates fail; multiple NULLs pass.

### 15.5 UNIQUE with NOT NULL

```sql
CREATE TABLE registered_employees (
    employee_id INTEGER,
    email TEXT NOT NULL UNIQUE
);
```

> **Quick revision**
> - UNIQUE prevents duplicate non-NULL values.
> - Multiple NULLs are allowed in SQLite.
> - Combine with NOT NULL if the value is mandatory.
> - Apply uniqueness according to actual business requirements.

## 16. DEFAULT constraint

### 16.1 Definition

A predefined value supplied when a column is omitted during insertion. Lecture example: default age 20.

```sql
CREATE TABLE default_age_demo (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT,
    age INTEGER DEFAULT 20
);
```

### 16.2 Explicit value

```sql
INSERT INTO default_age_demo VALUES (101, 'Rahul', 25);
```

### 16.3 Omitted value

```sql
INSERT INTO default_age_demo (employee_id, employee_name) VALUES (102, 'Priya');
```

### 16.4 Explicit NULL

```sql
INSERT INTO default_age_demo VALUES (103, 'Amit', NULL);
```

| employee_id | employee_name | age |
|---:|---|---:|
| 101 | Rahul | 25 |
| 102 | Priya | 20 |
| 103 | Amit | NULL |

DEFAULT does not replace an explicitly supplied NULL under ordinary insertion behaviour. See [interactive default example](Flashcards.html#default-demo).

### 16.5 Real-world uses

| Column | Default |
|---|---|
| order_status | 'Pending' |
| account_status | 'Active' |
| quantity | 1 |
| discount_percentage | 0 |
| created_at | CURRENT_TIMESTAMP |

```sql
CREATE TABLE customer_orders (
    order_id INTEGER PRIMARY KEY,
    quantity INTEGER DEFAULT 1,
    order_status TEXT DEFAULT 'Pending',
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
```

Do not invent an unknown employee's age in real systems. Defaults should represent meaningful business rules.

> **Quick revision**
> - DEFAULT applies to omitted columns.
> - Explicit values override it; explicit NULL remains NULL if allowed.
> - DEFAULT itself does not prevent NULL.

## 17. CHECK constraint

### 17.1 Definition and syntax

Validates a specified condition.

```sql
CREATE TABLE age_validation (
    employee_id INTEGER,
    age INTEGER CHECK (age > 18)
);
```

### 17.2 Age validation

```sql
INSERT INTO age_validation VALUES (101, 25); -- accepted
INSERT INTO age_validation VALUES (102, 17); -- rejected
```

### 17.3 Boundary conditions

| Age | age > 18 | Result |
|---:|---|---|
| 15 | False | Rejected |
| 17 | False | Rejected |
| 18 | False | Rejected |
| 19 | True | Accepted |
| 25 | True | Accepted |

Older than 18 means > 18; at least 18 means >= 18. [Interactive boundary example](Flashcards.html#check-demo).

### 17.4 Multiple conditions

```sql
CREATE TABLE employee_eligibility (
    age INTEGER CHECK (age >= 18 AND age <= 60)
);
CREATE TABLE employee_age_range (
    age INTEGER CHECK (age BETWEEN 18 AND 60)
);
```

BETWEEN includes both boundaries.

### 17.5 Other practical examples

```sql
salary REAL CHECK (salary >= 0)
rating INTEGER CHECK (rating BETWEEN 1 AND 5)
discount REAL CHECK (discount BETWEEN 0 AND 100)
order_status TEXT CHECK (order_status IN ('Pending', 'Completed', 'Cancelled'))
```

These are illustrative column definitions, not standalone statements.

### 17.6 Does CHECK reject NULL?

```sql
CREATE TABLE check_demo (age INTEGER CHECK (age >= 18));
INSERT INTO check_demo VALUES (NULL); -- accepted
CREATE TABLE required_age (
    age INTEGER NOT NULL CHECK (age >= 18)
);
```

A CHECK evaluating to NULL passes in SQLite; add NOT NULL when mandatory. In an ordinary SQLite table, type affinity alone may not prevent invalid text from passing numerical comparisons, so use appropriate type checks or STRICT when needed.

> **Quick revision**
> - CHECK validates conditions and supports comparison/logical operators.
> - Pay attention to boundaries.
> - It can enforce ranges, lengths and categories.
> - NULL may pass; combine with NOT NULL when required.

## 18. PRIMARY KEY constraint

### 18.1 What is a primary key?

A chosen column or combination of columns uniquely identifying each record. Classroom analogy: four Mulik Shrikant Dattatray students have roll numbers 1, 2, 3 and 4. Calling their name matches all four; calling roll number 2 identifies one.

| Roll number | Student name |
|---:|---|
| 1 | Mulik Shrikant Dattatray |
| 2 | Mulik Shrikant Dattatray |
| 3 | Mulik Shrikant Dattatray |
| 4 | Mulik Shrikant Dattatray |

[Interactive identity demonstration](Flashcards.html#pk-demo).

### 18.2 Fundamental properties

Uniqueness and non-nullability. A table has one primary key definition, potentially containing multiple columns.

### 18.3 Syntax

```sql
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT,
    department TEXT
);
INSERT INTO employees VALUES
    (101, 'Rahul', 'IT'), (102, 'Rahul', 'HR'), (103, 'Priya', 'Sales');
```

Employee names may repeat, IDs cannot.

### 18.4 Duplicate primary key

```sql
INSERT INTO employees VALUES (101, 'Amit', 'Finance');
```

Rejected: UNIQUE constraint failed: employees.employee_id.

### 18.5 SQLite-specific behaviour

INTEGER PRIMARY KEY aliases the internal rowid in ordinary rowid tables.

```sql
CREATE TABLE student_demo (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT
);
INSERT INTO student_demo (student_name) VALUES ('Rahul');
INSERT INTO student_demo VALUES (NULL, 'Priya');
```

Both insertions generate IDs; neither stores a NULL integer primary key. Ordinary SQLite non-integer primary keys have a historical exception allowing NULL. Explicit NOT NULL, STRICT or WITHOUT ROWID can enforce the expected rule.

```sql
CREATE TABLE students (
    student_code TEXT PRIMARY KEY NOT NULL,
    student_name TEXT
);
```

### 18.6 Composite primary key

| employee_id | project_id |
|---:|---:|
| 101 | 1 |
| 101 | 2 |
| 102 | 1 |

Individual values can repeat, but the pair must be unique.

```sql
CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    PRIMARY KEY (employee_id, project_id)
);
```

Inserting (101,1) twice fails; (101,2) and (102,1) are allowed.

> **Quick revision**
> - Primary key uniquely identifies a record and is conceptually non-nullable.
> - One definition per table, possibly composite.
> - SQLite INTEGER PRIMARY KEY can generate IDs.
> - Explicit NOT NULL protects non-integer keys in ordinary SQLite tables.

## 19. PRIMARY KEY vs UNIQUE

| Feature | PRIMARY KEY | UNIQUE |
|---|---|---|
| Purpose | Identify records | Prevent duplicate values |
| Duplicate non-NULL | Not allowed | Not allowed |
| NULL | Conceptually not allowed; SQLite exceptions above | Allowed unless NOT NULL |
| Number per table | One definition | Multiple |
| Multiple columns | Supported | Supported |
| Example | Employee ID | Email |

### 19.1 Both constraints together

```sql
CREATE TABLE employee_accounts (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    email TEXT UNIQUE,
    employee_code TEXT UNIQUE
);
```

### 19.2 Why multiple NULLs in UNIQUE?

Unknown emails do not prove the same email address. SQLite treats NULLs as distinct for UNIQUE enforcement.

### 19.3 Interview answer

A primary key identifies each record and is intended to be unique and non-nullable. UNIQUE prevents duplicate values in specified columns. A table has one primary key definition but can have multiple UNIQUE constraints. SQLite UNIQUE permits multiple NULLs.

## 20. FOREIGN KEY constraint

### 20.1 What is a foreign key?

A column or combination of columns referencing a qualifying key in another table or sometimes the same table. It maintains valid relationships.

### 20.2 Parent and child table

Parent: employees.

| employee_id (PK) | employee_name |
|---:|---|
| 1 | Rahul |
| 2 | Priya |
| 3 | Amit |
| 4 | Neha |

Child: projects.

| project_id | employee_id (FK) |
|---:|---:|
| 101 | 1 |
| 102 | 2 |
| 103 | 1 |
| 104 | 4 |

```mermaid
erDiagram
 EMPLOYEES o|--o{ PROJECTS : assigned
 EMPLOYEES {
  int employee_id PK
  text employee_name
 }
 PROJECTS {
  int project_id PK
  int employee_id FK
 }
```

The parent contains the referenced key; the child contains the referencing key. One employee can have many projects.

### 20.3 Why a foreign key?

Employee ID 9 is not in the parent. Assigning a project to 9 creates an invalid relationship. Foreign key enforcement prevents this.

### 20.4 Referential integrity

Maintaining valid relationships between related records: an order references an existing customer; a project an existing employee; an employee an existing department; an order item an existing order.

## 21. FOREIGN KEY implementation in SQLite

### 21.1 Enable enforcement

```sql
PRAGMA foreign_keys = ON;
PRAGMA foreign_keys; -- expected 1
```

Enable for each connection requiring it, before a transaction.

### 21.2 Create parent

```sql
CREATE TABLE employee_master (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL
);
INSERT INTO employee_master VALUES
    (1, 'Rahul'), (2, 'Priya'), (3, 'Amit'), (4, 'Neha');
```

### 21.3 Create child

```sql
CREATE TABLE project_assignments (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT,
    employee_id INTEGER,
    FOREIGN KEY (employee_id) REFERENCES employee_master(employee_id)
);
```

FOREIGN KEY identifies child columns; REFERENCES names the parent table and referenced key.

### 21.4 Valid foreign key

```sql
INSERT INTO project_assignments VALUES (101, 'Sales Dashboard', 1);
```

Accepted: parent 1 exists.

### 21.5 Invalid foreign key

```sql
INSERT INTO project_assignments VALUES (102, 'Data Pipeline', 9);
```

Rejected: FOREIGN KEY constraint failed.

### 21.6 Can foreign keys repeat?

```sql
INSERT INTO project_assignments VALUES (103, 'Revenue Analysis', 1);
```

Accepted: one employee can work on many projects.

### 21.7 Can foreign keys contain NULL?

```sql
INSERT INTO project_assignments VALUES (104, 'Upcoming Project', NULL);
```

Accepted if nullable. Add NOT NULL to require an assignment.

### 21.8 Interactive example

[Try inserting foreign key values](Flashcards.html#fk-demo).

### 21.9 Summary

| Foreign key | Result | Reason |
|---:|---|---|
| 1 | Accepted | Parent exists |
| 2 | Accepted | Parent exists |
| 4 | Accepted | Parent exists |
| 1 again | Accepted | Repetition allowed |
| 9 | Rejected | Parent absent |
| 10 | Rejected | Parent absent |
| NULL | Accepted | If nullable |

### 21.10 Must a foreign key reference only a primary key?

No. SQLite can reference an appropriately defined UNIQUE parent key as well. We primarily use primary-key relationships in beginner practice.

> **Quick revision**
> - FOREIGN KEY maintains referential integrity.
> - Non-NULL foreign keys must match valid parent values when enforcement is active.
> - Foreign keys can repeat and can be nullable.
> - Enable PRAGMA foreign_keys = ON.

## 22. PRIMARY KEY vs FOREIGN KEY

| Feature | PRIMARY KEY | FOREIGN KEY |
|---|---|---|
| Purpose | Identify record | Reference related record |
| Duplicates | Not allowed | Allowed |
| NULL | Conceptually not allowed | Allowed unless prohibited |
| Number per table | One definition | Multiple |
| Role | Entity integrity | Referential integrity |
| Example | employees.employee_id | projects.employee_id |

PRIMARY KEY answers “Who am I?” FOREIGN KEY answers “Whom am I related to?” This is foundational for joins.

## 23. Complete constraints comparison

| Constraint | Prevents NULL? | Prevents duplicates? | Purpose |
|---|---|---|---|
| NOT NULL | Yes | No | Mandatory value |
| UNIQUE | No | Yes, non-NULL | Uniqueness |
| DEFAULT | No | No | Automatic default |
| CHECK | Depends on condition | No | Validate rules |
| PRIMARY KEY | Conceptually yes | Yes | Identity |
| FOREIGN KEY | No | No | Valid reference |

SQLite key and NULL exceptions above apply.

### 23.1 Column-level vs table-level constraints

```sql
CREATE TABLE students_demo (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT UNIQUE
);
CREATE TABLE students_demo_two (
    student_id INTEGER,
    student_name TEXT NOT NULL,
    email TEXT,
    PRIMARY KEY (student_id),
    UNIQUE (email)
);
```

Table-level declarations are useful for multi-column constraints.

## 24. Hands-on SQLite practical — Complete company database

Use a fresh database with SQLite 3.37.0+ to avoid conflicting examples. The complete runnable script is [Practice.sql](Practice.sql).

### 24.1 Database design

```mermaid
erDiagram
 DEPARTMENTS ||--o{ EMPLOYEES : contains
 EMPLOYEES ||--o{ PROJECTS : assigned
 DEPARTMENTS {
  int department_id PK
  text department_name UK
 }
 EMPLOYEES {
  int employee_id PK
  text employee_name
  text email UK
  int age
  int salary_paise
  int department_id FK
  text joining_date
  text employment_status
  text created_at
 }
 PROJECTS {
  int project_id PK
  text project_name
  int employee_id FK
  int duration_days
  text project_status
 }
```

Simplified practice model: one department has many employees; one employee can be assigned many projects.

### Step 1: Enable foreign keys

```sql
PRAGMA foreign_keys = ON;
```

### Step 2: Create departments

```sql
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);
```

### Step 3: Create employees

```sql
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
```

### Step 4: Create projects

```sql
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    employee_id INTEGER NOT NULL,
    duration_days INTEGER CHECK (duration_days > 0),
    project_status TEXT DEFAULT 'Pending'
        CHECK (project_status IN ('Pending', 'In Progress', 'Completed')),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
) STRICT;
```

### Step 5: Insert departments

```sql
INSERT INTO departments VALUES (1, 'IT'), (2, 'HR'), (3, 'Sales');
```

### Step 6: Insert employees

```sql
INSERT INTO employees (
    employee_id, employee_name, email, age,
    salary_paise, department_id, joining_date
) VALUES
    (101, 'Rahul', 'rahul@example.com', 25, 5000000, 1, '2026-01-10'),
    (102, 'Priya', 'priya@example.com', 27, 7000000, 1, '2026-02-15'),
    (103, 'Amit', 'amit@example.com', 24, 6000000, 2, '2026-03-20'),
    (104, 'Neha', 'neha@example.com', 26, 5500000, 3, '2026-04-25');
```

### Step 7: Insert projects

```sql
INSERT INTO projects (project_id, project_name, employee_id, duration_days)
VALUES
    (1, 'Sales Dashboard', 101, 30),
    (2, 'Data Pipeline', 102, 45),
    (3, 'Revenue Analysis', 101, 20),
    (4, 'HR Analytics', 103, 15);
```

### Step 8: Retrieve records

```sql
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
```

### Step 9: Test constraints individually

The following are intentionally invalid queries. Execute individually to observe errors. All should be rejected with enforcement active.

```sql
-- NOT NULL
UPDATE employees SET employee_name = NULL WHERE employee_id = 101;
-- UNIQUE
UPDATE employees SET email = 'priya@example.com' WHERE employee_id = 101;
-- CHECK
UPDATE employees SET age = 15 WHERE employee_id = 101;
-- PRIMARY KEY
UPDATE employees SET employee_id = 102 WHERE employee_id = 101;
-- FOREIGN KEY
UPDATE employees SET department_id = 99 WHERE employee_id = 101;
```

### Step 10: Inspect constraints

```sql
PRAGMA table_info(employees);
PRAGMA foreign_key_list(employees);
PRAGMA index_list(employees);
SELECT sql FROM sqlite_schema WHERE name = 'employees';
PRAGMA foreign_key_check;
```

The last command returns no rows when there are no foreign key violations.

## 25. Complete conceptual hierarchy

```mermaid
flowchart TD
 T[CREATE TABLE] --> D[Data types]
 T --> C[Constraints]
 D --> X["TEXT: strings; INTEGER: whole numbers; REAL: approximate decimals; NULL: unknown; BLOB: binary"]
 C --> Y["NOT NULL: mandatory; UNIQUE: uniqueness; DEFAULT: predefined value; CHECK: validity; PRIMARY KEY: identity; FOREIGN KEY: reference"]
 X --> R[Reliable database design]
 Y --> R
```

## 26. Chapter 2 — Interview revision and active recall

Try answering independently before revealing the answer.

- [All 65 flashcards with revealable answers](Flashcards.md)
- [Interactive learning page](Flashcards.html): download and open in browser. Reveal, revise again, mastered, navigation, reset, review queue and progress.

## 27. Chapter 2 — Mastery checklist

Mark a concept only when you can explain it in your own words, write SQLite syntax independently and understand common edge cases.

- [Grouped 55-point mastery checklist](Mastery-Checklist.md)
- [Interactive checklist](Flashcards.html#mastery)

# Chapter 2 — Final revision sheet

## Data types

| Requirement | SQLite representation |
|---|---|
| Name, address, email | TEXT |
| Phone number, PIN code | TEXT |
| Age, quantity | INTEGER |
| Weight, temperature | REAL |
| Exact money | INTEGER in minor units |
| Date | Formatted TEXT |
| Date and time | Formatted TEXT |
| Binary data | BLOB |
| Missing information | NULL |

## Constraints

| Requirement | Constraint |
|---|---|
| Value must be present | NOT NULL |
| Value cannot be duplicated | UNIQUE |
| Supply automatic value | DEFAULT |
| Satisfy condition | CHECK |
| Identify record | PRIMARY KEY |
| Maintain relationship | FOREIGN KEY |

## Fundamental CREATE TABLE pattern

```sql
CREATE TABLE table_name (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    age INTEGER CHECK (age >= 18),
    status TEXT DEFAULT 'Active',
    parent_id INTEGER,
    FOREIGN KEY (parent_id) REFERENCES parent_table(id)
);
```

References for SQLite-specific additions and clarifications: [Data types](https://www.sqlite.org/datatype3.html), [CREATE TABLE](https://www.sqlite.org/lang_createtable.html), [Foreign keys](https://www.sqlite.org/foreignkeys.html), [STRICT tables](https://www.sqlite.org/stricttables.html), [Date/time functions](https://www.sqlite.org/lang_datefunc.html).

[Back to chapter index](../README.md)


## Lecture 14 supplement — Text length and date arithmetic

LENGTH is scalar: it measures each text value, unlike COUNT which counts rows or non-NULL values. SQLite LENGTH('Mulik Shrikant Dattatray') = 23 and LENGTH('Shrikant ') = 9, including the trailing space. SQL Server LEN excludes trailing spaces (LEN('Shrikant ') = 8); the substring itself has not lost its space. SQLite SUBSTR('Mulik Shrikant Dattatray',7,9) returns 'Shrikant ', while SUBSTR('Mulik Shrikant Dattatray',7,8) returns 'Shrikant'. LENGTH(NULL) is NULL. For TEXT, LENGTH counts Unicode code points before the first NUL, not bytes.

SQL Server DATEADD(day,-8,'2023-01-01') corresponds to SQLite DATE('2023-01-01','-8 days'), returning 2022-12-24. Positive modifiers add, negative subtract. DATE('2023-01-01','+1 month') returns 2023-02-01; DATETIME('2023-01-01','+2 hours') returns 2023-01-01 02:00:00. Month-end ambiguity needs an explicit business policy. SQLite date/time functions use supported time-value formats; CAST AS DATE is not a date parser. DATE(CURRENT_TIMESTAMP) extracts the UTC date. DATETIME('2023-01-01') supplies midnight (00:00:00), not the unknown actual event time. CURRENT_TIMESTAMP and UTC are already explained above.

The instructor recommends VARCHAR identifiers and suggests memory savings; Chapter 2's existing identifier guidance remains authoritative: integer surrogate IDs can be appropriate, while text preserves leading zeros and alphanumeric external IDs. Storage depends on engine and value, not whether arithmetic is needed.

> Quick revision: LENGTH measures text, DATE/DATETIME with modifiers perform date arithmetic, and a date alone cannot establish an actual event time.


## Supplement — Numerical precision and conversion for coding rounds

### Integer division and arithmetic order
SQLite integer/integer division truncates toward zero: 5/2=2, -5/2=-2. If either operand is REAL, 5.0/2=2.5. CAST(5/2 AS REAL)=2.0 cannot recover lost fractions; CAST(5 AS REAL)/2=2.5. For ratios use 100.0*n/NULLIF(d,0), not (n/d)*100. Zero denominator returns NULL in SQLite; NULLIF makes policy explicit and portable. NULL numerator also produces NULL.

### Explicit versus implicit conversion
SQLite arithmetic coerces numeric-looking text: '12'+3=15; 'abc'+3=3 because invalid numeric text becomes zero. Concatenation uses ||, not +. CAST('12abc' AS INTEGER)=12; CAST('abc' AS INTEGER)=0; CAST('12.9' AS INTEGER)=12; CAST('123e+5' AS INTEGER)=123 because integer CAST reads integer prefix, whereas CAST('123e+5' AS REAL)=12300000.0. CAST(NULL AS INTEGER) returns NULL. Casting is not validation; reject malformed inputs using a defined format and range before conversion. Chapter 5 covers data-cleaning CAST basics.

### Storage class versus comparison affinity
SELECT 10='10' returns 0: standalone integer and text literals have different storage classes and neither has column affinity. In a NUMERIC-affinity column, inserted '10' is stored as integer 10 and comparison to '10' can convert the literal. TEXT-affinity columns compare text lexically: '100' < '20' is true. For numeric comparison validate and cast explicitly. For identifiers preserve leading zeros. Expressions such as +column may remove affinity; do not assume column and expression comparisons behave identically.

### Precision, scale and overflow
Chapter 2 already explains REAL approximation and integer minor units for exact money. SQLite DECIMAL(p,s) is NUMERIC affinity, not fixed-point enforcement; e.g. DECIMAL(10,2) can store 3.14159 and 3.0 as INTEGER 3. In fixed-point engines DECIMAL(10,2) allows eight integer digits and two fractional digits; rounding/overflow policy varies. SQLite ordinary integer arithmetic promotes to REAL on overflow; SUM of all-integer inputs raises integer overflow if intermediate sum exceeds range. TOTAL always returns REAL and 0.0 on empty/all-NULL input; SUM returns NULL on empty/all-NULL. TOTAL avoids integer overflow but sacrifices exactness. Keep exact amounts in bounded integer minor units; do not assume an overflowing integer calculation remains exact.

### Rounding and weighted averages
ROUND(x,2) rounds a numerical result for reporting; it does not enforce stored scale or guarantee exact decimal representation. ROUND(1.234,2)=1.23. Round the final metric unless the business requires line-level rounding. AVG of group averages is not generally overall AVG: a group of 2 scores averaging 100 and a group of 8 averaging 50 have overall average (2*100+8*50)/10=60, not 75. Use SUM(amount)*1.0/NULLIF(SUM(quantity),0) for average price per unit when amount is total line revenue; if price is per unit use SUM(price*quantity)*1.0/NULLIF(SUM(quantity),0).

### Interview checks
Predict types with TYPEOF, inspect integer division, validate numeric strings, protect zero denominators, choose exact versus approximate arithmetic, and round at the correct grain. Date/time conversions are expanded in Chapter 15; NULL logic in Chapter 5; mathematical/statistical functions in Chapter 4.
