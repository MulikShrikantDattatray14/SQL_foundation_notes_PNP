# SQL Mastery — Chapter 4: Data Import, Filtering, Pattern Matching and Aggregate Functions

**Level:** Beginner to strong fundamentals  
**SQL dialect:** SQLite  
**Source:** PNP Lecture 4  
**Objective:** Import external datasets, retrieve and filter records, match text patterns, and understand built-in aggregate functions.

```mermaid
flowchart TD
 A[CSV or Excel dataset] --> B[Import into database] --> C[SELECT and FROM] --> D[WHERE, AND, OR, IN] --> E[Pattern matching] --> F[Aggregate functions]
```

# PART A — IMPORTING EXTERNAL DATA

## 1. Introduction to CSV and Excel files

Manual INSERT statements are impractical for large external datasets. Importing loads existing tabular data into a database. CSV means Comma-Separated Values, a plain-text format with comma-separated fields; the first row commonly contains column names. Fields containing commas can be quoted with double quotes. Excel workbooks (.xlsx, .xls) can contain multiple worksheets, formatting and formulas.

```csv
customer_id,first_name,last_name,city,country
101,Aarav,Sharma,New York,United States
102,Emma,Wilson,Chicago,United States
103,Olivia,Brown,Dublin,Ireland
104,Gabriel,Smith,Brisbane,Australia
```

| Feature | CSV | Excel |
|---|---|---|
| Format | Plain text | Spreadsheet |
| Multiple sheets | No | Yes |
| Formatting/formulas | No spreadsheet formatting/formulas | Supported |
| Database ingestion | Widely supported | May require conversion or tools |

## 2. Importing data into a database

### 2.1 Original SQL Server workflow

The instructor creates ecom_database with CREATE DATABASE and USE, refreshes the database list, right-clicks the database, selects Tasks → Import Flat File, clicks Next, selects customers.csv, accepts or changes the destination table name, previews the records, reviews inferred data types, primary key and nullable columns, clicks Next and Finish, then verifies with SELECT * FROM customers.

The flat-file wizard is designed for text files such as CSV; native Excel workbooks require an appropriate Excel importer or conversion.

### 2.2 DB Browser for SQLite

Create/open ecom_database.db → File → Import → Table from CSV file → select customers.csv → choose table name, header row and separator → preview → import → save/write changes if required.

### 2.3 SQLite shell

```bash
sqlite3 ecom_database.db
```

```text
.mode csv
.import customers.csv customers
```

If the destination table does not exist, the shell can create it using the first row as column names. For a pre-created table and header-bearing CSV:

```text
.import --skip 1 customers.csv customers
```

These are shell commands, not SQL. The automatically created table generally uses TEXT columns. Use a pre-created schema if types and constraints matter. Import into a fresh destination to avoid unintended duplicates.

### 2.4 Excel to SQLite

Export the required worksheet as CSV, then import it. Automated workflows may use Python to read Excel and load records.

## 3. Important considerations before importing

- **Table name:** customers.csv may suggest customers; change it if necessary. Multiple files can be imported as different tables in the same database.
- **Type inference:** tools may infer types, but check them. Phone numbers and PIN codes should preserve leading zeros.
- **Primary key:** customer_id is suitable if genuinely unique and valid. Duplicate values may cause import errors.
- **NULL settings:** the lecture recommends allowing missing values to prevent import problems. The exact failure behaviour depends on the importer; do not blindly allow NULL in mandatory columns. Blank CSV fields may become empty strings, not SQL NULL.
- **Staging:** a raw staging table permits inspection and validation before enforcing production constraints.

```sql
SELECT * FROM customers;
PRAGMA table_info(customers);
SELECT COUNT(*) AS total_customers FROM customers;
```

> **Quick revision:** Review destination, schema, key, NULL handling and row counts. Importing is not the same as validating data quality.

# PART B — RETRIEVING DATA

## 4. Sample dataset

The original classroom CSV was not supplied. The following synthetic data demonstrates the same questions. The accompanying [customers.csv](customers.csv) also contains fictional phone_number values so the lecture's projection example is runnable.

| ID | first_name | last_name | city | country |
|---:|---|---|---|---|
| 101 | Aarav | Sharma | New York | United States |
| 102 | Emma | Wilson | Chicago | United States |
| 103 | Olivia | Brown | Dublin | Ireland |
| 104 | Gabriel | Smith | Brisbane | Australia |
| 105 | Elizabeth | Taylor | Austin | United States |
| 106 | Anna | Davis | Brussels | Belgium |
| 107 | David | Miller | Melbourne | Australia |
| 108 | Sarah | Clark | New York | United States |
| 109 | Daniel | Martin | Chicago | United States |
| 110 | Alice | Thomas | Dublin | Ireland |
| 111 | Omar | Khan | Brussels | Belgium |
| 112 | Sophia | White | Brisbane | Australia |

## 5. SELECT — Retrieving all or specific columns

```sql
SELECT * FROM customers;
SELECT first_name, last_name, phone_number FROM customers;
```

The asterisk retrieves all columns. Without WHERE, every row qualifies. Selecting specified columns is projection. The order of output columns follows the SELECT list. Use [interactive projection](Flashcards.html#projection).

# PART C — FILTERING DATA

## 6. WHERE clause

WHERE filters rows; SELECT specifies output columns.

```sql
SELECT * FROM customers WHERE country = 'United States';
```

Matches customer IDs 101, 102, 105, 108, 109 (five rows). String values are enclosed in single quotes.

| Operator | Meaning |
|---|---|
| = | Equal |
| <> or != | Not equal |
| > | Greater than |
| < | Less than |
| >= | Greater than or equal |
| <= | Less than or equal |

```sql
SELECT * FROM customers WHERE customer_id > 105;
```

WHERE retains only rows for which the condition is true, not false or unknown.

## 7. AND operator

AND requires every combined condition to be true for the same row.

```sql
SELECT * FROM customers
WHERE city = 'New York' AND country = 'Australia';
```

No sample rows qualify. New York and Australia do not occur together in these records.

```sql
SELECT * FROM customers
WHERE city = 'New York' AND country = 'United States';
```

Matches Aarav and Sarah.

| A | B | A AND B |
|---|---|---|
| True | True | True |
| True | False | False |
| False | True | False |
| False | False | False |

Basic truth table assumes no NULL.

## 8. OR operator

OR requires at least one combined condition to be true.

```sql
SELECT * FROM customers
WHERE city = 'New York' OR city = 'Chicago' OR city = 'Dublin';
```

Matches Aarav, Emma, Olivia, Sarah, Daniel, Alice.

| A | B | A OR B |
|---|---|---|
| True | True | True |
| True | False | True |
| False | True | True |
| False | False | False |

Compare New York AND Australia with New York OR Australia. The latter includes Aarav, Gabriel, David, Sarah and Sophia. [Interactive AND/OR](Flashcards.html#logic).

## 9. Choosing AND vs OR correctly

The lecture's rule of thumb is OR for alternative values in one column and AND for required conditions across columns. This is not universal: the business requirement determines the operator.

```sql
-- AND on one column:
SELECT * FROM customers WHERE customer_id >= 103 AND customer_id <= 108;
-- OR across columns:
SELECT * FROM customers WHERE city = 'New York' OR country = 'Australia';
-- AND has higher precedence than OR:
SELECT * FROM customers
WHERE (city = 'New York' OR city = 'Chicago') AND country = 'United States';
```

Without parentheses, city = 'New York' OR city = 'Chicago' AND country = 'United States' is grouped as New York OR (Chicago AND United States). Parentheses communicate the desired logic.

> **Quick revision:** AND = all conditions; OR = at least one; NOT negates. Use parentheses when mixing conditions.

## 10. IN operator

Checks membership in a list. Six cities would require five OR operators:

```sql
SELECT * FROM customers
WHERE city = 'Chicago' OR city = 'New York' OR city = 'Austin'
   OR city = 'Brussels' OR city = 'Dublin' OR city = 'Brisbane';

SELECT * FROM customers
WHERE city IN ('Chicago','New York','Austin','Brussels','Dublin','Brisbane');

SELECT * FROM customers WHERE customer_id IN (101,105,109);
```

The first two return the same eleven sample rows. IN is a concise alternative to repeated equality comparisons.

## 11. NOT IN operator

```sql
SELECT * FROM customers
WHERE city NOT IN ('Chicago','New York','Austin','Brussels');
```

Excludes those four cities; matches Dublin, Brisbane and Melbourne records (five rows). [Interactive membership demo](Flashcards.html#membership).

### NULL edge case

```sql
SELECT * FROM customers WHERE city NOT IN ('Chicago', NULL);
SELECT * FROM customers WHERE city NOT IN ('Chicago') OR city IS NULL;
```

The first returns no rows for this dataset: a nonmatching value compared to NULL yields unknown; WHERE accepts only true. The second explicitly retains unknown cities. Be careful with nullable subqueries.

> **Quick revision:** IN includes listed values, NOT IN excludes them. Watch NULL.

# PART D — PATTERN MATCHING

## 12. Introduction to LIKE

LIKE matches text against a pattern, unlike equality which compares the complete value.

| Wildcard | Meaning |
|---|---|
| % | Zero or more characters |
| _ | Exactly one character |

A% matches A and Aarav. Wildcards are inside the quoted pattern, not outside.

## 13. Starting and ending characters

```sql
SELECT * FROM customers WHERE first_name LIKE 'A%';
SELECT * FROM customers WHERE first_name LIKE '%a';
SELECT * FROM customers WHERE first_name LIKE 'A%b';
SELECT * FROM customers WHERE first_name LIKE 'A%a';
```

| Pattern | Meaning | Sample matches |
|---|---|---|
| A% | Starts A | Aarav, Anna, Alice |
| %a | Ends A | Emma, Olivia, Anna, Sophia |
| A%b | Starts A, ends B | None |
| A%a | Starts and ends A | Anna |
| %A% | Contains A anywhere | Any name containing a |

A%a requires two matching character positions; a one-character A does not match that particular pattern.

## 14. Specific character positions

```sql
SELECT * FROM customers WHERE first_name LIKE '_a%';
SELECT * FROM customers WHERE first_name LIKE '__a%';
SELECT * FROM customers WHERE first_name LIKE '%a_';
SELECT * FROM customers WHERE first_name LIKE '%a__';
SELECT * FROM customers WHERE first_name LIKE '____';
```

| Pattern | Meaning |
|---|---|
| _a% | A at second position |
| __a% | A at third position |
| %a_ | A at second-last position |
| %a__ | A at third-last position |
| ____ | Exactly four characters |

The second-position example matches Aarav, Gabriel, David, Sarah, Daniel. Sarah matches %a_. Emma, Anna and Omar match exactly four characters. The transcript's second-last example is corrected: one underscore must follow the target character, not two.

## 15. Substrings and LIKE

A substring is a contiguous part of a string, e.g. `hri` in `Mulik Shrikant Dattatray`. This is an adapted classroom illustration: `hri` occurs at positions 8–10 (one-based), so SQLite `SUBSTR('Mulik Shrikant Dattatray', 8, 3)` returns `hri`. The characters must be adjacent and in the same order.

```sql
SELECT * FROM customers WHERE first_name LIKE '%ab%';
```

Matches Gabriel and Elizabeth. The instructor illustrates a conceptual sliding window of length two: Gabriel → Ga → ab (match); Elizabeth → El → li → iz → za → ab (match). This is an explanatory analogy, not a guarantee of the internal database algorithm. [Interactive sliding window](Flashcards.html#substring).

Case sensitivity depends on database and settings. SQLite LIKE is ASCII case-insensitive by default, not full Unicode case-insensitive.

```sql
SELECT 'Anna' LIKE 'a%'; -- 1
SELECT * FROM customers WHERE LOWER(first_name) LIKE 'a%';
```

## 16. Interactive LIKE playground

[Open LIKE playground](Flashcards.html#like-demo) to test %, _, starts/ends/contains, exact length and NOT LIKE. The simulation uses the supplied sample English names.

## 17. Matching character sets — vowels at both ends

The lecture's important interview question: retrieve names starting AND ending with any vowel (a,e,i,o,u).

### Original SQL Server syntax

```sql
SELECT * FROM customers
WHERE first_name LIKE '[aeiou]%[aeiou]';
```

SQL Server LIKE supports bracket character sets. SQLite LIKE does not: brackets are literal characters in SQLite LIKE patterns.

### SQLite solution 1 — GLOB

```sql
SELECT * FROM customers
WHERE LOWER(first_name) GLOB '[aeiou]*[aeiou]';
```

GLOB is case-sensitive, so LOWER handles uppercase ASCII names. GLOB uses * for zero or more characters, ? for one character, [abc] for one member of a set, and [^abc] for a character not in the set. This pattern requires at least two characters.

### SQLite solution 2 — SUBSTR and IN (recommended for clarity)

```sql
SELECT * FROM customers
WHERE LOWER(SUBSTR(first_name,1,1)) IN ('a','e','i','o','u')
  AND LOWER(SUBSTR(first_name,-1,1)) IN ('a','e','i','o','u');
```

SUBSTR(text,1,1) extracts first character; SUBSTR(text,-1,1) extracts last. This also accepts a one-character vowel name. Sample matches Emma, Olivia, Anna, Alice (four).

### SQLite solution 3 — LIKE with grouped OR

```sql
SELECT * FROM customers
WHERE (first_name LIKE 'a%' OR first_name LIKE 'e%' OR first_name LIKE 'i%'
       OR first_name LIKE 'o%' OR first_name LIKE 'u%')
  AND (first_name LIKE '%a' OR first_name LIKE '%e' OR first_name LIKE '%i'
       OR first_name LIKE '%o' OR first_name LIKE '%u');
```

There are ten LIKE conditions, eight OR operators and one AND. Parentheses are essential. Character sets express alternatives, not a requirement that all listed letters occur.

## 18. NOT LIKE and consonant matching

NOT LIKE negates a complete pattern.

```sql
SELECT * FROM customers WHERE first_name NOT LIKE 'A%';
```

This excludes names starting with A. However, NOT LIKE on the combined vowel-vowel pattern is NOT equivalent to both ends being consonants: it also permits names with one vowel endpoint. The lecture's suggested negation needs this correction.

For English ASCII consonants, test both endpoints separately and restrict them to actual consonant letters rather than treating numbers/punctuation as consonants.

```sql
SELECT * FROM customers
WHERE LOWER(SUBSTR(first_name,1,1)) GLOB '[bcdfghjklmnpqrstvwxyz]'
  AND LOWER(SUBSTR(first_name,-1,1)) GLOB '[bcdfghjklmnpqrstvwxyz]';
```

Sample matches Gabriel, David, Sarah, Daniel. This also handles one-character consonant names. NULL and empty strings do not qualify. [Interactive endpoint matching](Flashcards.html#endpoints).

## 19. LIKE vs GLOB — final pattern revision

| Meaning | SQLite LIKE | SQLite GLOB |
|---|---|---|
| Any sequence | % | * |
| One character | _ | ? |
| Character set | Not supported | [abc] |
| Negated set | Not supported | [^abc] |
| Default case behaviour | ASCII-insensitive | Case-sensitive |

LIKE can escape literal wildcards with ESCAPE.

```sql
SELECT '50%' LIKE '50!%' ESCAPE '!'; -- 1
```

> **Quick revision:** Use LIKE for ordinary patterns; GLOB or SUBSTR + IN for character sets. Match both endpoints with AND. Do not blindly negate a combined condition.

# PART E — FUNCTIONS AND AGGREGATION

## 20. What is a function?

A function accepts arguments/parameters, performs a defined operation and returns a result. The lecture uses a microwave analogy: raw ingredients go in, the appliance processes them, cooked food comes out. We use the functionality without manually implementing its internal operations.

```mermaid
flowchart LR
 A["Input / arguments"] --> B["Function: predefined processing"] --> C["Output / result"]
```

Built-in functions already exist in the database engine (SUM, LENGTH, etc.). User-defined functions are created by developers; SQLite applications can register custom functions through their host API. The lecture focuses on built-in functions.

## 21. Aggregate functions

An aggregate function combines multiple input rows into a summary value. The five functions introduced are SUM, COUNT, AVG, MAX and MIN. The original customer dataset did not contain a suitable amount column, so we use a separate synthetic orders table.

| order_id | total_amount |
|---:|---:|
| 1 | 100 |
| 2 | 200 |
| 3 | 300 |
| 4 | 400 |
| 5 | NULL |

```sql
CREATE TABLE orders (order_id INTEGER PRIMARY KEY, total_amount INTEGER);
INSERT INTO orders VALUES (1,100),(2,200),(3,300),(4,400),(5,NULL);
```

### SUM — total

```sql
SELECT SUM(total_amount) AS total_sales FROM orders;
```

Result: 1000. SUM adds non-NULL numerical amounts.

### COUNT — count

```sql
SELECT COUNT(*) AS total_orders, COUNT(total_amount) AS known_amounts FROM orders;
```

Result: 5 rows, 4 known amounts. COUNT(*) counts rows; COUNT(column) counts non-NULL values.

### AVG — average

```sql
SELECT AVG(total_amount) AS average_amount FROM orders;
```

Result: 250.0 (1000 divided by 4 non-NULL values).

### MIN and MAX — smallest and largest

```sql
SELECT MIN(total_amount) AS minimum_amount, MAX(total_amount) AS maximum_amount FROM orders;
```

Result: 100 and 400.

## 22. Aggregate functions together and NULL behaviour

```sql
SELECT COUNT(*) AS total_orders,
       COUNT(total_amount) AS known_amounts,
       SUM(total_amount) AS total_sales,
       AVG(total_amount) AS average_amount,
       MIN(total_amount) AS minimum_amount,
       MAX(total_amount) AS maximum_amount
FROM orders;
```

| total_orders | known_amounts | total_sales | average_amount | minimum_amount | maximum_amount |
|---:|---:|---:|---:|---:|---:|
| 5 | 4 | 1000 | 250.0 | 100 | 400 |

Aggregate functions generally ignore NULL input values except COUNT(*), which counts rows. COUNT returns zero for no qualifying rows; SUM, AVG, MIN and MAX return NULL if there are no non-NULL inputs. SQLite TOTAL() is an additional function returning 0.0 for no non-NULL inputs, but SUM is our primary focus. Numerical data should use appropriate types; SQLite may coerce nonnumeric text in numerical aggregates.

```sql
SELECT COUNT(*), SUM(total_amount)
FROM orders WHERE total_amount > 200;
```

Result: 2, 700. WHERE filters before aggregation. GROUP BY will be studied in greater depth in subsequent lectures. [Interactive aggregate example](Flashcards.html#aggregates).

> **Quick revision:** Built-in functions are predefined; aggregates summarise rows. SUM adds, COUNT counts, AVG averages, MIN finds smallest, MAX finds largest.

# PART F — PRACTICE AND REVISION

## 23. Complete hands-on SQLite practical

Run [Practice.sql](Practice.sql) on a fresh SQLite database. It builds the synthetic customers and orders tables and executes all key examples. Alternatively, import [customers.csv](customers.csv) instead of running the customer-creation portion; do not load both copies into the same table.

Practice independently: select names and phones; filter United States; compare AND/OR; include/exclude cities; starts/ends/position/substring patterns; vowel and consonant endpoints; compute five aggregates. Predict outputs before running queries.

## 24. Thinking approach for query writing

```mermaid
flowchart TD
 A[Identify requested output columns] --> B[Identify source table]
 B --> C[Identify row conditions]
 C --> D[Choose AND, OR, IN, LIKE or GLOB]
 D --> E[Choose aggregates if summary requested]
 E --> F[Write query and verify results]
```

Remember: FROM establishes source, WHERE filters rows, SELECT returns columns or aggregate expressions. Always choose operators based on business meaning and verify boundary cases, NULL and dialect support.

## 25. Interview revision and active recall

[Flashcards with revealable answers](Flashcards.md) · [Interactive learning](Flashcards.html) (download and open in browser).

## 26. Mastery checklist

[Grouped mastery checklist](Mastery-Checklist.md) · [Interactive checklist](Flashcards.html#mastery).

## Final revision sheet

| Requirement | Pattern |
|---|---|
| All columns | SELECT * |
| Specific columns | SELECT a,b |
| Filter | WHERE |
| All conditions | AND |
| Any condition | OR |
| Include/exclude list | IN / NOT IN |
| Starts/ends/contains | LIKE 'a%' / '%a' / '%ab%' |
| Exactly one character | _ |
| Character sets in SQLite | GLOB '[abc]' |
| First/last characters | SUBSTR(name,1,1), SUBSTR(name,-1,1) |
| Sum/count/average/extremes | SUM, COUNT, AVG, MIN, MAX |

SQLite-specific additions and corrections are explicitly distinguished from the SQL Server lecture. References: [SQLite shell](https://www.sqlite.org/cli.html), [expressions](https://www.sqlite.org/lang_expr.html), [core functions](https://www.sqlite.org/lang_corefunc.html), [aggregate functions](https://www.sqlite.org/lang_aggfunc.html).

[Back to master index](../README.md)


## Lecture 14 supplement — Counting, data grain and MIN/MAX beyond numbers

### Granularity (data grain)
Grain describes what one row represents, not the use of DISTINCT. The instructor contrasts one order worth 180 with its three line items (iPhone 100, Tablet 50, MacBook 30).

| order_id | amount |
|---|---:|
| 1 | 180 |

| order_id | item | amount |
|---|---|---:|
| 1 | iPhone | 100 |
| 1 | Tablet | 50 |
| 1 | MacBook | 30 |

COUNT(order_id) returns 1 on the order-level table, 3 on the item-level table. COUNT(DISTINCT order_id) returns 1 on both. COUNT(*) counts all rows; COUNT(id) counts non-NULL occurrences; COUNT(DISTINCT id) counts distinct non-NULL values. Do not blindly use DISTINCT for metrics that require counting events or lines. The absence of a primary key does not by itself imply NULLs or duplicates. Verify keys and grain before aggregating or joining.

```sql
WITH items(order_id,item,amount) AS (VALUES
 (1,'iPhone',100),(1,'Tablet',50),(1,'MacBook',30))
SELECT COUNT(*) AS lines,COUNT(order_id) AS nonnull_ids,
 COUNT(DISTINCT order_id) AS orders,SUM(amount) AS total FROM items;
```
Result: 3,3,1,180. Aggregate item data to order grain with GROUP BY order_id and SUM(amount) before comparing order totals; joining header totals to lines and summing them repeats the header amount.

### MIN/MAX on text and dates
MIN and MAX also compare text according to collation and consistently formatted ISO dates chronologically.
```sql
WITH cities(city) AS (VALUES ('Mumbai'),('Delhi'),('Pune'))
SELECT MIN(city),MAX(city) FROM cities; -- Delhi, Pune
WITH dates(d) AS (VALUES ('2026-01-10'),('2026-03-15'),('2026-02-20'))
SELECT MIN(d),MAX(d) FROM dates; -- 2026-01-10, 2026-03-15
```
Mixed storage types or inconsistent date formats can produce misleading comparisons. Numeric strings may sort lexically rather than numerically. SUM and AVG support numerical decimals and real values, not just integers (correction to lecture).

> Quick revision: Count the intended entity at the correct grain; MIN/MAX are not limited to numbers.


## Supplement — Mathematical and statistical functions

### Mathematical operations
FLOOR and % foundations are in Chapter 5; ROUND, precision and weighted averages in Chapter 2. ABS(-25)=25; ABS(NULL)=NULL; ABS of minimum signed 64-bit integer raises overflow. CEIL(4.2)=5, CEIL(-4.2)=-4; FLOOR(-4.2)=-5; CAST(-4.2 AS INTEGER)=-4. ROUND rounds to nearest with ordinary halfway cases away from zero; binary representation can affect decimal ties. SQLite negative ROUND precision is treated as zero. For pagination use CEIL(1.0*n/size) with real division BEFORE truncation, or n/size+(n%size<>0) for nonnegative integers and positive size. % coerces operands to integers; 5.5%2=1.0, MOD(5.5,2)=1.5. For nonnegative remainder with positive integer k use ((n%k)+k)%k (watch overflow for extreme k). SIGN gives -1,0,1 or NULL. POWER(2,3)=8; SQRT(81)=9; negative SQRT returns NULL. LN is natural log; SQLite LOG(x) and LOG10(x) are base 10; EXP(0)=1. Optional math functions require ENABLE_MATH_FUNCTIONS; check sqlite_compileoption_used('ENABLE_MATH_FUNCTIONS'). Domain errors return NULL for built-in math functions.

### Mean, median and mode
Mean is SUM/count of non-NULL values; sensitive to outliers. Median is middle sorted observation (average two middle observations for even N); mode is most frequent value, possibly multiple. Example [10,20,20,30,120]: mean 40, median 20, mode 20. NULL values excluded by explicit policy. Chapter 16 is primary worked SQL for median and mode; for grouped median, partition ROW_NUMBER and COUNT by group and group final AVG by group. Empty groups require a group dimension LEFT JOIN if they must appear. Weighted averages are in Chapter 2. 

### Discrete and continuous percentiles
For ascending non-NULL values x1..xN, nearest-rank percentile p in (0,1] is x[ceil(p*N)]. Chapter 14 uses MIN(value) where CUME_DIST()>=p; p=0 can be defined as minimum. Continuous percentile with linear interpolation uses zero-based position h=p*(N-1), lower index floor(h), upper index min(lower+1,N-1), fraction h-floor(h). Interpolate low+(high-low)*fraction. For [10,20,30,40], p=.75 gives discrete 30 and continuous 32.5. Quartiles Q1/Q2/Q3 are p=.25/.5/.75 under specified convention. Continuous median equals usual median. Percentile definitions differ across engines; PostgreSQL percentile_disc/cont use fraction 0..1. SQLite percentile_disc from its optional percentile extension uses a different lower-bracket convention than nearest rank; do not blindly equate. SQLite percentile extension availability depends on build/load; portable CTE solution:
```sql
WITH data(x) AS (VALUES(10),(20),(30),(40)),
r AS (SELECT x,ROW_NUMBER() OVER(ORDER BY x) AS rn,COUNT(*) OVER() AS n FROM data WHERE x IS NOT NULL),
h AS (SELECT *,.75*(n-1) AS pos FROM r),
b AS (SELECT MAX(CASE WHEN rn=CAST(pos AS INTEGER)+1 THEN x END) AS lo,
 MAX(CASE WHEN rn=MIN(CAST(pos AS INTEGER)+2,n) THEN x END) AS hi,
 MAX(pos-CAST(pos AS INTEGER)) AS f FROM h)
SELECT lo+(hi-lo)*f AS percentile_cont FROM b;
```
Result 32.5. For p in [0,1], nonnegative CAST truncation equals floor. Empty input returns NULL; single value returns itself. Keep ties as observations, not DISTINCT unless distinct-level distribution requested.

### Variance and standard deviation
Population variance = sum((x-mean)^2)/N. Sample variance = sum((x-mean)^2)/(N-1). Standard deviation is square root of corresponding variance. [2,4,6,8] mean 5, squared deviations 9,1,1,9; population variance 5, sample variance 20/3, population SD sqrt(5)≈2.2361, sample SD≈2.5820. Sample variance undefined for fewer than two observations; population variance is 0 for one, NULL for no observations. SQLite does not have standard built-in VAR_POP/VAR_SAMP/STDEV; compute with CTE:
```sql
WITH data(x) AS (VALUES(2),(4),(6),(8)),
stats AS (SELECT AVG(x) AS mu FROM data),
dev AS (SELECT (x-mu)*(x-mu) AS sq FROM data CROSS JOIN stats WHERE x IS NOT NULL)
SELECT AVG(sq) AS var_pop,SUM(sq)/NULLIF(COUNT(*)-1,0) AS var_samp,
 SQRT(AVG(sq)) AS sd_pop,SQRT(SUM(sq)/NULLIF(COUNT(*)-1,0)) AS sd_samp FROM dev;
```
SQRT optional. Prefer centered deviations over AVG(x*x)-AVG(x)^2 to reduce cancellation. Avoid integer multiplication overflow or loss of precision; use suitable numerical types.

### Z-score and IQR outlier detection
z=(x-mean)/population_sd (or sample SD if specified). Zero variance makes z undefined; NULLIF(sd,0). Absolute z>=3 is a heuristic, not proof of error or normality. IQR=Q3-Q1; Tukey fences Q1-1.5*IQR and Q3+1.5*IQR. For [10,12,13,14,100], continuous Q1=12,Q3=14,IQR=2,fences 9 and17; 100 flagged. Choose quartile convention, threshold and NULL policy; small or skewed samples can mislead.

### Interview checklist
Define observation grain, retain duplicates unless business says otherwise, exclude invalid values, select population/sample and percentile convention, guard empty groups and zero denominators, round only output. Practice.sql includes synthetic fixtures and optional math examples.
