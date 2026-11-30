# SQL Mastery — Chapter 1: Introduction to Databases & SQL

**Level:** Beginner to strong fundamentals  
**SQL dialect:** SQLite  
**Source:** Shared classroom transcript (approximately 46 minutes)  
**Objective:** Build a strong conceptual foundation before moving towards advanced SQL concepts.

These notes cover all six sections of the shared lecture, organised in a logical learning sequence. We'll preserve the concepts taught by the instructor but adapt the practical syntax from Microsoft SQL Server to SQLite.

---

## 1. Introduction to Data and Databases

### 1.1 What is data?

Data is a collection of facts, observations, values or details that can be stored, processed and analysed to obtain meaningful information.

| Type | Example |
|---|---|
| Text | Customer name |
| Numbers | Employee salary |
| Date | Order date |
| Time | Delivery time |
| Feedback | Customer review |
| Location | Customer city |
| Monetary value | Product price |

Individually, these values represent facts. When we process and analyse them together, they can help us derive meaningful insights.

### 1.2 Real-world example — Swiggy

Consider a food delivery application like Swiggy.

Whenever a customer registers, places an order, uses a coupon or submits feedback, data is generated.

```mermaid
flowchart TD
 C["Customers: name, phone, email"] --> D[(Database)]
 R["Restaurants: name, location"] --> D
 O["Orders: price, food, time"] --> D
 P["Delivery partners: ID, delivery time"] --> D
 F["Offers: coupons, discounts"] --> D
 V["Reviews: ratings, feedback"] --> D
```

All this information needs to be stored in an organised manner so that the company can retrieve, manage and analyse it whenever required.

This brings us to the concept of a database.

### 1.3 What is a database?

A **database is an organised collection of data that can be stored, accessed, managed and updated efficiently.**

For example, a food delivery company's database may contain:

- Customer information.
- Restaurant information.
- Order information.
- Delivery partner information.
- Payment information.
- Offers and discounts.
- Reviews and feedback.

Different organisations maintain different databases depending on their business requirements, data volume and application architecture.

> **Quick revision**
> - Data = Individual facts and values.
> - Database = Organised collection of data.
> - Business activities continuously generate data.
> - Databases help store and manage that data.

---

## 2. Why businesses need data analysis

Storing data alone does not create business value. Businesses analyse stored data to understand problems, identify patterns and make better decisions.

### 2.1 Business problem: Sales decreased by 50%

Suppose Swiggy's overall sales decreased by 50%.

As a data analyst, your responsibility is to investigate the possible reasons behind the decline.

Simply calculating total sales again is not enough because we already know that sales decreased.

We need to investigate the underlying factors.

### 2.2 Analytical thinking approach

1. **Location-wise sales distribution:** Compare sales across different cities and locations to identify where the decline is concentrated.
2. **Order time vs delivery time:** Calculate delivery duration and investigate whether delayed deliveries are affecting customer behaviour.
3. **Food quality:** Analyse customer ratings, reviews and feedback to identify quality-related complaints.
4. **Food prices:** Investigate whether restaurants recently increased their prices.
5. **Delivery charges:** Investigate whether increased delivery charges are discouraging customers from placing orders.

### 2.3 Example: Location-wise sales analysis

Consider the following hypothetical data:

| City | Previous sales | Current sales | Decline |
|---|---:|---:|---:|
| Pune | ₹10 lakh | ₹8 lakh | 20% |
| Mumbai | ₹10 lakh | ₹2 lakh | 80% |
| Delhi | ₹10 lakh | ₹5 lakh | 50% |
| **Total** | **₹30 lakh** | **₹15 lakh** | **50%** |

Location-wise sales comparison (₹ lakh):

```text
Pune    Previous ██████████ 10
        Current  ████████    8
Mumbai  Previous ██████████ 10
        Current  ██          2
Delhi   Previous ██████████ 10
        Current  █████       5
```

Although overall sales declined by 50%, Mumbai experienced the largest percentage decline.

Therefore, the company should investigate Mumbai more closely.

This does not prove the reason for the decline, but it helps narrow down the investigation.

### 2.4 Data analysis workflow

```mermaid
flowchart TD
 A["Business problem: What problem are we trying to solve?"] --> B["Identify relevant data: What information do we need?"]
 B --> C["Retrieve data from the database"] --> D["Analyse the data"] --> E["Generate insights"] --> F["Business decisions"]
```

SQL helps us retrieve and analyse the information required in this process.

> **Quick revision**
> - Data storage and data analysis are different activities.
> - Analysis starts with a business problem.
> - Identify relevant parameters instead of randomly analysing data.
> - SQL helps convert stored data into meaningful business insights.

---

## 3. Database Management System (DBMS)

### 3.1 What is a DBMS?

DBMS stands for **Database Management System**.

It is software that allows users and applications to create, store, retrieve, update and manage databases.

A database contains the actual data, whereas a DBMS manages that data.

```mermaid
flowchart TD
 U["User / Application"] <--> M["DBMS: Manages the database"] <--> D[("Database: Stores the actual data")]
```

### 3.2 Database vs DBMS

| Database | DBMS |
|---|---|
| Collection of data | Software that manages data |
| Contains actual information | Performs operations on information |
| Stores records | Manages retrieval and modification |
| Example: Company database | Example: SQLite |

### 3.3 File systems vs databases

We can also store data using traditional files such as CSV, Excel and text files.

However, as applications become larger and more complex, managing related information using separate files can become difficult.

| File-based storage | Database management system |
|---|---|
| Stores information in files | Stores managed collections of data |
| Relationships often managed manually | Can manage relationships |
| Duplication can be difficult to control | Can reduce unnecessary duplication |
| Complex queries may require additional tools | Supports structured queries |
| Integrity rules may require manual implementation | Supports integrity constraints |
| Suitable for many simple tasks | Suitable for structured, related data |

**Important clarification:** Files and Excel can absolutely be used for data analysis. The advantage of databases is that they provide more systematic mechanisms for managing, querying and maintaining complex related data.

---

## 4. Relational Database and RDBMS

### 4.1 What is a relational database?

A relational database is a type of database in which information is organised in the form of **tables consisting of rows and columns**.

Tables can be related to each other through common attributes.

For example, consider a company database named `data_city`.

```mermaid
flowchart TD
 D[(data_city)] --> E[employees] & A[departments] & P[projects] & R[products] & S[salaries] & Y[payments]
```

Each table stores information about a particular entity or business activity.

### 4.2 What is RDBMS?

RDBMS stands for **Relational Database Management System**.

It is database management software based on the relational model.

| RDBMS | Description |
|---|---|
| SQLite | Embedded, serverless relational database engine |
| MySQL | Client-server relational database system |
| PostgreSQL | Open-source relational database system |
| Microsoft SQL Server | Relational database system developed by Microsoft |
| Oracle Database | Relational database system developed by Oracle |

We will use **SQLite** throughout our SQL mastery journey.

### 4.3 DBMS vs RDBMS

| DBMS | RDBMS |
|---|---|
| General category of database management software | A type of DBMS based on the relational model |
| Can support different data models | Organises information as relations |
| May use non-relational structures | Uses tabular structures |
| Relationships depend on the model | Supports relationships using common attributes and keys |

Every RDBMS is a DBMS, but every DBMS is not necessarily an RDBMS.

---

## 5. Understanding tables, rows and columns

### 5.1 What is a table?

A table is a structured collection of related data arranged in rows and columns.

Example: `employees` table.

| emp_id | **emp_name** (column) | department | salary |
|---|---|---|---|
| 101 | Rahul | HR | 5000 |
| **102** | **Priya** | **IT** | **7000** |
| 103 | Amit | IT | 8000 |
| 104 | Neha | HR | 6000 |

The bold record is a row (Priya's record). The emp_name attribute is a column; the value IT is a cell.

### 5.2 Important terminology

| Term | Alternative name | Meaning |
|---|---|---|
| Table | Relation | Collection of related records |
| Row | Record / Tuple | Information about one record |
| Column | Attribute / Field | A particular property |
| Cell | Value | Intersection of a row and column |

For example:

- `salary` is a column.
- Employee 101's complete information is a row.
- `5000` is a value.
- `employees` is a table.

**Additional foundational terminology**

**Degree:** Number of columns in a table or relation.

**Cardinality:** Number of rows in a table or relation.

For the above employees table: Degree = 4; Cardinality = 4.

### 5.3 What is a relation?

In the relational database model, a relation is represented as a table containing tuples and attributes.

The intersection of an individual row and column represents a value or cell, not the entire relation.

Tables can also be logically connected using common columns, which forms the foundation for SQL joins.

> **Quick revision**
> - RDBMS stores and manages data using the relational model.
> - Table = Relation.
> - Row = Tuple or record.
> - Column = Attribute.
> - Cell = Individual value.
> - Degree = Number of columns.
> - Cardinality = Number of rows.

---

## 6. Why do we need multiple tables?

### 6.1 Can we store everything in a single table?

Technically, yes.

However, storing all related business information in one large table can introduce unnecessary duplication and make maintenance difficult.

Consider the following order table.

| Order ID | Customer ID | Customer | Phone | Food |
|---|---|---|---|---|
| 1 | 101 | Rahul | 999001 | Pizza |
| 2 | 101 | Rahul | 999001 | Burger |
| 3 | 101 | Rahul | 999001 | Pasta |
| 4 | 102 | Priya | 999002 | Dosa |

Notice that Rahul's name and phone number are repeated three times.

This introduces the concept of data redundancy.

### 6.2 What is data redundancy?

**Data redundancy is the unnecessary repetition of the same information at multiple locations.**

Problems caused by unnecessary redundancy include:

- Additional storage consumption.
- Inconsistent information.
- Difficult data maintenance.
- Repeated updates.
- Increased chances of errors.

Suppose Rahul changes his phone number.

We would have to update multiple records. If we forget to update one record, the database will contain inconsistent customer information.

### 6.3 Solution: Organise data into separate tables

Instead of repeatedly storing customer details, separate the information into two tables.

**Customers table**

| customer_id | customer_name | phone |
|---:|---|---|
| 101 | Rahul | 999001 |
| 102 | Priya | 999002 |

**Orders table**

| order_id | customer_id | food |
|---:|---:|---|
| 1 | 101 | Pizza |
| 2 | 101 | Burger |
| 3 | 101 | Pasta |
| 4 | 102 | Dosa |

Now customer information is stored once, while each order refers to the corresponding customer using `customer_id`.

```mermaid
erDiagram
 CUSTOMERS ||--o{ ORDERS : places
 CUSTOMERS {
  int customer_id PK
  text customer_name
  text phone
 }
 ORDERS {
  int order_id PK
  int customer_id FK
  text food
 }
```

One customer → Many orders. PK = Primary key. FK = Foreign key. We will study keys and constraints in detail in the upcoming chapter.

This separation provides better organisation and reduces unnecessary duplication.

### 6.4 What is normalization?

Normalization is the process of organising relational data to reduce unnecessary redundancy and improve data integrity.

Splitting customer information and order information into separate related tables is a simple example of the underlying idea.

We will study the formal rules of normalization separately.

> **Quick revision**
> - Storing everything in one table can cause unnecessary duplication.
> - Data redundancy means unnecessary repetition of information.
> - Normalization helps organise data and reduce redundancy.
> - Related tables can be combined using SQL joins.
> - Repetition of a foreign key is normal and is not necessarily unwanted redundancy.

---

## 7. Introduction to SQL

### 7.1 What is SQL?

SQL stands for **Structured Query Language**.

SQL is a language used to communicate with relational databases and perform operations on stored data.

Just as humans use languages such as English or Hindi to communicate, users and applications use SQL to communicate with relational database systems.

```mermaid
flowchart TD
 U[User] --> Q["SELECT * FROM employees;"] --> E[Database engine] --> R[Requested information]
```

### 7.2 Why is it called Structured Query Language?

| Word | Meaning |
|---|---|
| Structured | Follows a predefined syntax and set of rules |
| Query | Requests information or operations from the database |
| Language | Provides a way to communicate with the database |

For example, consider the following English instruction:

*Give me all employees belonging to the IT department.*

Its equivalent SQL query is:

```sql
SELECT *
FROM employees
WHERE department = 'IT';
```

The database engine interprets this structured instruction and returns the requested information.

### 7.3 What is a query?

A query is an instruction submitted to a database system.

```sql
SELECT * FROM employees;
```

| Component | Meaning |
|---|---|
| `SELECT` | Retrieve information |
| `*` | All columns |
| `FROM` | Specify the source |
| `employees` | Table name |
| `;` | Marks the end of the SQL statement |

### 7.4 SQL is a declarative language

An additional foundational concept is that SQL is primarily a **declarative language**.

This means we specify **what information we want**, rather than specifying every step the database engine must perform to retrieve it.

```sql
SELECT *
FROM employees
WHERE salary > 5000;
```

We specify that we want employees earning more than 5000.

We do not have to manually write loops to iterate over every employee and compare their salary.

The database engine determines how to execute the query.

### 7.5 SQL vs SQLite

| SQL | SQLite |
|---|---|
| Structured Query Language | Relational database engine |
| Language | Software library |
| Used to write database instructions | Executes database instructions |
| Common across relational databases | Implements its own SQL dialect |
| Specifies what operations to perform | Performs those operations |

Similarly, MySQL, PostgreSQL and Microsoft SQL Server are database systems that understand their respective SQL dialects.

> **Quick revision**
> - SQL = Structured Query Language.
> - SQL is used to communicate with relational databases.
> - A query is an instruction given to a database.
> - SQL is primarily declarative.
> - SQL is a language; SQLite is a database engine.

---

## 8. Importance of SQL in data analysis

A database may contain thousands or millions of records.

We rarely need every record at the same time. Instead, we need specific information according to business requirements.

SQL allows us to perform these operations efficiently.

### 8.1 Major operations performed using SQL

| Operation | Purpose | SQL keyword/function |
|---|---|---|
| Retrieval | Retrieve information | SELECT |
| Filtering | Retrieve specific records | WHERE |
| Grouping | Organise records into groups | GROUP BY |
| Aggregation | Summarise information | SUM(), COUNT() |
| Sorting | Arrange information | ORDER BY |
| Calculation | Perform computations | Arithmetic operators |
| Creation | Create tables | CREATE TABLE |
| Insertion | Add records | INSERT |
| Modification | Update records | UPDATE |
| Deletion | Remove records | DELETE |
| Removal of objects | Remove tables | DROP TABLE |

The instructor emphasises that SQL forms a major part of a data analyst's daily work. The actual proportion depends on the organisation and job responsibilities.

### 8.2 Sample dataset

**Table: employees**

| emp_id | emp_name | department | salary |
|---:|---|---|---:|
| 101 | Rahul | HR | 5000 |
| 102 | Priya | IT | 7000 |
| 103 | Amit | IT | 8000 |
| 104 | Neha | HR | 6000 |
| 105 | Rohit | Sales | 4000 |

### 8.3 Data retrieval

Retrieve all employee information.

```sql
SELECT *
FROM employees;
```

Retrieve only employee names and salaries.

```sql
SELECT emp_name, salary
FROM employees;
```

| emp_name | salary |
|---|---:|
| Rahul | 5000 |
| Priya | 7000 |
| Amit | 8000 |
| Neha | 6000 |
| Rohit | 4000 |

Selecting specific columns helps us retrieve only the required attributes.

### 8.4 Filtering data

Filtering means retrieving only those rows that satisfy a particular condition.

**Question:** Find employees belonging to the IT department.

```sql
SELECT *
FROM employees
WHERE department = 'IT';
```

| emp_id | emp_name | department | salary |
|---:|---|---|---:|
| 102 | Priya | IT | 7000 |
| 103 | Amit | IT | 8000 |

Try changing the department to HR or Sales, or removing WHERE. See the [interactive filtering example](Flashcards.html#query-demo).

**Classroom illustration (20:03–20:45):** Imagine a separate employees table containing 1,000 records. Suppose five records contain the name Mulik Shrikant Dattatray.

```sql
SELECT *
FROM employees
WHERE emp_name = 'Mulik Shrikant Dattatray';
```

Expected hypothetical result: five matching rows out of 1,000. This illustrates row filtering, not unique employee identification. The name is adapted for this learning portal; the five-row practical dataset above is separate and does not contain this name.

**Remember:** SELECT determines which columns we retrieve, while WHERE determines which rows we retrieve.

### 8.5 Sorting data

Sorting means arranging results in ascending or descending order.

```sql
SELECT *
FROM employees
ORDER BY salary ASC;

SELECT *
FROM employees
ORDER BY salary DESC;
```

| Keyword | Meaning |
|---|---|
| ASC | Lowest to highest |
| DESC | Highest to lowest |

By default, ORDER BY sorts in ascending order. See the [interactive sorting example](Flashcards.html#query-demo).

### 8.6 Aggregation

Aggregation means combining multiple values to produce a summarised result.

| Function | Purpose | Example result |
|---|---|---:|
| COUNT() | Count records | 5 |
| SUM() | Calculate total | 30000 |
| AVG() | Calculate average | 6000 |
| MIN() | Find minimum value | 4000 |
| MAX() | Find maximum value | 8000 |

```sql
SELECT
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employees;
```

Output: 5 employees, total salary 30,000, average salary 6,000, minimum salary 4,000, maximum salary 8,000.

Aggregation allows us to summarise large amounts of information without manually processing every record.

### 8.7 Grouping data

Grouping means dividing records into groups based on common values.

**Question:** Find the total salary paid in each department.

```sql
SELECT
    department,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department;
```

```mermaid
flowchart LR
 H["HR: Rahul 5000 + Neha 6000"] --> HT["SUM(salary) = 11000"]
 I["IT: Priya 7000 + Amit 8000"] --> IT["SUM(salary) = 15000"]
 S["Sales: Rohit 4000"] --> ST["SUM(salary) = 4000"]
```

| department | total_salary |
|---|---:|
| HR | 11000 |
| IT | 15000 |
| Sales | 4000 |

**Difference between aggregation and grouping:**

- Aggregation without GROUP BY summarises the entire dataset.
- Aggregation with GROUP BY produces a separate summary for each group.

This concept will be extremely important when we study window functions.

### 8.8 Performing calculations

SQL supports arithmetic calculations directly within queries.

| Operator | Operation |
|---|---|
| + | Addition |
| - | Subtraction |
| * | Multiplication |
| / | Division |
| % | Modulo |

**Question:** Calculate the annual salary of each employee, assuming the stored salary is monthly.

```sql
SELECT
    emp_name,
    salary,
    salary * 12 AS annual_salary
FROM employees;
```

| emp_name | salary | annual_salary |
|---|---:|---:|
| Rahul | 5000 | 60000 |
| Priya | 7000 | 84000 |
| Amit | 8000 | 96000 |
| Neha | 6000 | 72000 |
| Rohit | 4000 | 48000 |

Here, AS assigns a temporary name, known as an **alias**, to the calculated output column.

The calculation does not modify the original table.

> **Quick revision**
> - SELECT → Retrieve columns.
> - WHERE → Filter rows.
> - ORDER BY → Sort results.
> - GROUP BY → Create groups.
> - COUNT, SUM, AVG, MIN, MAX → Aggregate values.
> - Arithmetic operators → Perform calculations.
> - AS → Assign an alias.

---

## 9. Understanding database servers

### 9.1 What is a database server?

A database server is a system that runs database management software and provides database services to connected users and applications.

It can manage multiple databases, execute queries and handle access to stored information.

In a traditional client-server architecture, applications connect to a database server.

```mermaid
flowchart TD
 A[Analyst] --> S[Database server]
 B[Application] --> S
 C[Developer] --> S
 S --> D[(Database A: Tables)] & E[(Database B: Tables)] & F[(Database C: Tables)]
```

### 9.2 Classroom analogy

| Classroom analogy | Database concept |
|---|---|
| Classroom | Database server |
| Individual students | Databases |
| Information belonging to students | Tables and stored data |
| Language used to communicate | SQL |

The analogy helps us understand how a server can manage multiple databases and how each database contains its own information.

### 9.3 Database engine vs SQL client tool

A common beginner misconception is that the interface where we write SQL queries is itself the database engine.

These are different components.

| Database engine/system | Client or management tool |
|---|---|
| MySQL Server | MySQL Workbench |
| Microsoft SQL Server | SQL Server Management Studio (SSMS) |
| PostgreSQL | pgAdmin |
| SQLite | DB Browser for SQLite |

**Database engine:** Responsible for executing queries, managing transactions and interacting with stored data.

**Client tool:** Provides an interface where users can write SQL queries, execute queries, view tables, inspect results and manage database objects.

For example, installing MySQL Workbench alone does not provide a running MySQL database server. It needs access to an appropriate server, which may be local or remote.

### 9.4 Are all database servers open-source?

No.

The transcript describes database servers as open-source platforms, but this is not universally correct.

Some database systems are open-source, while others are proprietary or have different licensing editions.

Additionally, a database server does not automatically provide public or unrestricted access to its data.

---

## 10. Understanding SQLite architecture

Since we are learning SQL using SQLite, we need to understand how it differs from the traditional server architecture taught in the lecture.

### 10.1 What is SQLite?

SQLite is a lightweight, embedded, serverless relational database engine.

Unlike MySQL or Microsoft SQL Server, SQLite does not require a separate database server process.

In a typical SQLite setup, the application communicates directly with the SQLite engine, which reads and writes the database file.

```mermaid
flowchart TD
 subgraph Traditional["Client-server: MySQL / SQL Server"]
 A[SQL client] <-->|Connection| B[Database server] <--> C[(Database storage)]
 end
 subgraph Embedded["Embedded: SQLite"]
 D[Application / Tool] <--> E[SQLite engine] <--> F[(data_city.db)]
 end
```

### 10.2 SQLite vs traditional database systems

| Feature | SQLite | MySQL / SQL Server |
|---|---|---|
| Architecture | Embedded | Client-server |
| Separate server required | No | Yes |
| Storage | Typically a database file | Server-managed storage |
| Setup | Relatively simple | More configuration |
| CREATE DATABASE | Not supported | Supported |
| USE database | Not supported | Supported |
| SQL practice | Excellent | Excellent |

SQLite can also operate entirely in memory, without creating a permanent database file.

### 10.3 What is an SQL dialect?

Different database systems implement SQL with some variations in syntax, functions and supported features.

| Operation | MySQL | SQLite |
|---|---|---|
| Add 10 days to a date | DATE_ADD(d, INTERVAL 10 DAY) | DATE(d, '+10 days') |
| Retrieve first 5 rows | LIMIT 5 | LIMIT 5 |
| Join two strings | CONCAT(a, b) | a \|\| b |
| Get current date | CURDATE() | DATE('now') |

The fundamental SQL concepts remain largely the same.

This is why we should focus on understanding the underlying logic rather than memorising database-specific syntax alone.

> **Quick revision**
> - A database server manages databases and processes queries.
> - A client tool provides an interface to interact with a database engine.
> - SQL Server and SSMS are different components.
> - MySQL Server and MySQL Workbench are different components.
> - SQLite does not require a separate server.
> - SQL syntax can vary between database systems.

---

## 11. Creating and selecting a database

Consider a hypothetical company named **Data City**, which has 1,000 employees.

The company wants to store and manage its employee-related information.

### 11.1 Traditional database creation workflow

Create database → Select database → Create tables.

**Microsoft SQL Server / MySQL syntax (not SQLite):**

```sql
CREATE DATABASE data_city;

USE data_city;
```

CREATE DATABASE creates a new database.

USE changes the current database context so that subsequent unqualified table operations refer to the selected database.

**Classroom workflow in SQL Server Management Studio (SSMS, 34:30–36:57):**

1. Connect SSMS to the SQL Server instance and open **New Query**.
2. Enter `CREATE DATABASE data_city;`, select that statement and click **Execute**.
3. Check the success message and refresh the Databases node in Object Explorer if the new database is not visible.
4. Execute `USE data_city;` to select the intended database before creating tables.

This describes the instructor's SQL Server workflow; it is not a SQLite procedure. Only execute creation statements in an authorised practice environment.

However, **we will not use these two statements in SQLite.**

### 11.2 Creating a database in SQLite

**Method 1: Using a graphical interface**

If using DB Browser for SQLite:

1. Open DB Browser for SQLite.
2. Select **New Database**.
3. Enter the file name `data_city.db`.
4. Save the database.
5. Open the Execute SQL tab to write queries.

**Method 2: Using the terminal**

```bash
sqlite3 data_city.db
```

This opens the specified database and creates it if necessary when data is written.

Alternatively, from inside the SQLite command-line shell:

```text
.open data_city.db
```

.open is a SQLite shell command, not a standard SQL statement.

Once we have opened the database, we can directly create tables without using a USE statement.

### 11.3 Working with multiple databases in SQLite

Although SQLite does not support USE database, it allows us to attach additional database files.

```sql
ATTACH DATABASE 'sales.db' AS sales_db;
```

We can then refer to tables using the database alias.

```sql
SELECT *
FROM sales_db.orders;
```

This is an additional SQLite-specific concept. We do not need to master it at this stage.

### 11.4 What happens if we create the same database twice?

In traditional database systems, creating another database with an already existing name generally produces an error.

```sql
CREATE DATABASE data_city;
CREATE DATABASE data_city;
```

The second statement will normally fail because that database already exists.

SQLite behaves differently.

Opening an existing SQLite database file connects to that existing database rather than creating a duplicate database.

**Important:** Never delete an existing database simply to avoid a duplicate-name error. Doing so can permanently remove valuable data.

### 11.5 What is the purpose of a semicolon?

A semicolon (;) indicates the end of an SQL statement.

```sql
SELECT * FROM employees;

SELECT * FROM departments;
```

Here, we have two independent SQL statements.

Although some SQL interfaces allow a single statement without a semicolon, it is a good habit to terminate SQL statements with semicolons.

---

## 12. SQL naming conventions and identifiers

### 12.1 What is an identifier?

An identifier is a name assigned to a database object.

Examples include database names, table names, column names and aliases.

```sql
SELECT emp_name
FROM employees;
```

Here, emp_name and employees are identifiers.

### 12.2 Using underscores

The recommended approach is to use meaningful names separated by underscores.

| Recommended | Avoid when possible |
|---|---|
| data_city | Data City |
| employee_details | Employee Details |
| employee_id | Employee-ID |
| project_start_date | Project.Start.Date |
| monthly_salary | Monthly Salary |

This naming convention is commonly called **snake_case**.

**Classroom database identifier examples (41:14–46:00; SQL Server only):**

```sql
CREATE DATABASE data_city_people;
-- Invalid unquoted identifier:
-- CREATE DATABASE data city people;
-- Valid quoted alternatives (illustrative):
CREATE DATABASE [data city people];
CREATE DATABASE [data.city.people];
```

SQL Server also supports double-quoted identifiers when QUOTED_IDENTIFIER is ON. The dotted name above reconstructs the instructor's dot example; the exact onscreen spelling is unavailable. A dot outside identifier quotes normally separates name components. Refresh the Databases node after creation if necessary. SQLite instead creates or opens database files; see section 11.2.

### 12.3 Using spaces in identifiers

An unquoted identifier cannot normally contain spaces.

Incorrect:

```sql
CREATE TABLE employee details (
    emp_id INTEGER
);
```

SQLite cannot interpret employee details as one unquoted table name.

Correct:

```sql
CREATE TABLE employee_details (
    emp_id INTEGER
);
```

If we specifically want a space in the name, we can use double quotes.

```sql
CREATE TABLE "employee details" (
    emp_id INTEGER
);
```

SQLite also supports square brackets for identifier quoting.

```sql
CREATE TABLE [employee details] (
    emp_id INTEGER
);
```

However, using underscores is cleaner and more portable.

### 12.4 Using special characters

Special characters such as hyphens and dots can have special meanings in SQL syntax.

```sql
SELECT project-date
FROM projects;
```

SQLite can interpret the hyphen as a subtraction operator.

If the actual column name is project-date, we must quote it.

```sql
SELECT "project-date"
FROM projects;
```

Similarly, dots are normally used to qualify identifiers.

```sql
SELECT employees.emp_name
FROM employees;
```

Here, the dot separates the table name from the column name.

If a dot is part of the actual column name, the entire identifier needs to be quoted.

### 12.5 Single quotes vs double quotes

| Quote | Purpose | Example |
|---|---|---|
| Single quotes | String values | 'Rahul' |
| Double quotes | Identifiers | "employee name" |
| Square brackets | Alternative identifier quoting in SQLite | [employee name] |

```sql
SELECT "employee name"
FROM employees
WHERE department = 'IT';
```

Here, "employee name" refers to a column and 'IT' represents a text value.

Always follow this convention even though SQLite has some historical flexibility around quotation marks.

### 12.6 SQL case sensitivity

SQL keywords are generally case-insensitive.

All three statements are valid:

```sql
SELECT * FROM employees;
select * from employees;
Select * From employees;
```

Recommended coding style:

- SQL keywords in uppercase.
- Table names in lowercase.
- Column names in snake_case.
- Consistent indentation.

Remember that case sensitivity when comparing actual text values is a separate concept.

> **Quick revision**
> - Identifiers are names of database objects.
> - Prefer snake_case naming conventions.
> - Avoid spaces and special characters in identifiers.
> - Double quotes are used for quoted identifiers.
> - Single quotes are used for string values.
> - Semicolons terminate SQL statements.

---

## 13. Introduction to creating tables

Once a database is available, the next step is to create tables.

The company Data City might require an employees table, departments table, projects table, products table and salaries table.

Each table should have a defined structure.

### 13.1 CREATE TABLE syntax

```sql
CREATE TABLE table_name (
    column1 data_type,
    column2 data_type,
    column3 data_type
);
```

| Component | Meaning |
|---|---|
| CREATE TABLE | Instruction to create a table |
| table_name | Name of the table |
| ( ) | Contains column definitions |
| column_name | Name of an attribute |
| data_type | Specifies the declared type of the column |
| , | Separates column definitions |
| ; | Ends the statement |

### 13.2 Example: Create an employees table

```sql
CREATE TABLE employees (
    emp_id INTEGER,
    emp_name TEXT,
    department TEXT,
    salary REAL
);
```

This creates an empty table with four columns.

| emp_id | emp_name | department | salary |
|---|---|---|---|
| INTEGER | TEXT | TEXT | REAL |

0 records: No data inserted yet.

Creating a table defines its structure but does not automatically insert any records.

### 13.3 Creating an existing table

If we execute the same CREATE TABLE statement again, SQLite returns an error because the table already exists.

We can prevent this error using:

```sql
CREATE TABLE IF NOT EXISTS employees (
    emp_id INTEGER,
    emp_name TEXT,
    department TEXT,
    salary REAL
);
```

If the table already exists, SQLite leaves it unchanged.

It does not overwrite its data or automatically update its existing structure.

### 13.4 Introduction to data types

A data type describes the kind of value that a column is intended to hold.

SQLite has five storage classes.

| Storage class | Purpose | Example |
|---|---|---|
| INTEGER | Whole numbers | 101 |
| REAL | Floating-point numbers | 125.50 |
| TEXT | Text values | 'Rahul' |
| BLOB | Binary data | Binary file content |
| NULL | Missing or unknown value | NULL |

SQLite uses dynamic typing and type affinity, which means its typing behaviour differs from traditional rigidly typed database systems.

We will cover this in detail in the data types chapter.

### 13.5 Introduction to constraints

Constraints are rules applied to database tables to maintain valid and consistent data.

| Constraint | Purpose |
|---|---|
| PRIMARY KEY | Identifies records uniquely |
| FOREIGN KEY | References a key in a related table |
| NOT NULL | Prevents NULL values |
| UNIQUE | Prevents duplicate non-NULL key values |
| CHECK | Validates a specified condition |
| DEFAULT | Provides a default value |

```sql
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    emp_name TEXT NOT NULL,
    department TEXT,
    salary REAL CHECK (salary >= 0)
);
```

Here, we have introduced rules for employee identification, employee names and valid salary values.

**Scope:** The instructor introduces data types and constraints at the end of the lecture but reserves their detailed explanation for the next class. We will follow the same learning sequence.

---

## 14. Hands-on SQLite practical

Now let's combine the foundational concepts into a small practical exercise. Use a fresh database to avoid conflicts with earlier illustrative CREATE TABLE examples. The complete script is in [Practice.sql](Practice.sql).

### Step 1: Open the database

```bash
sqlite3 data_city.db
```

Or create and open data_city.db using DB Browser for SQLite.

### Step 2: Create a table

```sql
CREATE TABLE IF NOT EXISTS employees (
    emp_id INTEGER PRIMARY KEY,
    emp_name TEXT,
    department TEXT,
    salary REAL
);
```

### Step 3: Insert sample records

```sql
INSERT INTO employees
    (emp_id, emp_name, department, salary)
VALUES
    (101, 'Rahul', 'HR', 5000),
    (102, 'Priya', 'IT', 7000),
    (103, 'Amit', 'IT', 8000),
    (104, 'Neha', 'HR', 6000),
    (105, 'Rohit', 'Sales', 4000);
```

Run the insertion once on a fresh table. Running it again will cause duplicate primary-key errors.

### Step 4: Retrieve all records

```sql
SELECT *
FROM employees;
```

### Step 5: Filter records

```sql
SELECT *
FROM employees
WHERE department = 'IT';
```

### Step 6: Sort records

```sql
SELECT *
FROM employees
ORDER BY salary DESC;
```

### Step 7: Perform aggregation

```sql
SELECT
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary
FROM employees;
```

### Step 8: Perform grouping and aggregation

```sql
SELECT
    department,
    COUNT(*) AS total_employees,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department;
```

| department | total_employees | average_salary |
|---|---:|---:|
| HR | 2 | 5500 |
| IT | 2 | 7500 |
| Sales | 1 | 4000 |

### Step 9: Inspect the table structure

```sql
PRAGMA table_info(employees);
```

This returns information about the table's columns, declared types, default values and primary-key participation.

We can also find the tables present in the database using:

```sql
SELECT name
FROM sqlite_schema
WHERE type = 'table';
```

These commands are additional SQLite-specific practical concepts.

---

## 15. Complete conceptual hierarchy

```mermaid
flowchart TD
 A["Business activities: Orders, payments, customers, employees"] --> B["Data: Facts and individual values"]
 B --> C["Database: Organised collection of data"]
 C --> D["Relational database: Tabular organisation"]
 D --> E["Tables: Related records"]
 E --> F["Rows: Records"] & G["Columns: Attributes"]
 F --> H[Values]
 G --> H
```

SQL communicates with the database through the RDBMS.

---

## 16. Chapter 1 — Interview revision questions

Use these questions for active recall. Try answering each question independently before revealing the answer.

See [all 26 flashcards with revealable answers](Flashcards.md) or download and open [the interactive flashcard learning page](Flashcards.html) in a browser. It provides reveal, revise again, mastered, navigation, reset and progress tracking.

---

## 17. Chapter 1 — Mastery checklist

Don't mark the chapter as mastered simply because you have read the notes. You should be able to explain each concept independently and write the basic queries without referring to the syntax.

Use the [24-point mastery checklist](Mastery-Checklist.md) or the interactive checklist in [the learning page](Flashcards.html#mastery).

[Back to chapter index](../README.md)
