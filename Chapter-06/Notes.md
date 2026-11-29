# SQL Mastery — Chapter 6: Built-in Functions, String Extraction and GROUP BY

**Level:** Beginner to strong fundamentals  
**Dialect:** SQLite  
**Source:** PNP Lecture 6 transcript  
**Objective:** Combine string functions dynamically and perform group-level aggregation.

# PART A — BUILT-IN FUNCTIONS

## 1. Functions and arguments

A function is a reusable operation: supply inputs, apply logic, obtain output. The instructor illustrates an addition function accepting a and b and returning a+b, and a microwave accepting raw ingredients and producing cooked food. Built-in functions already exist in the database engine; we use them without implementing their internals. Parameters describe inputs; arguments are supplied values.

## 2. CONCAT

Concatenation joins strings, not numerical quantities. Separators are explicit.

```sql
-- SQLite 3.44+:
SELECT CONCAT('Durgesh','Yadav'); -- DurgeshYadav
SELECT CONCAT('Durgesh',' ','Yadav'); -- Durgesh Yadav
-- Compatible SQLite alternative:
SELECT 'Durgesh' || ' ' || 'Yadav';
SELECT 10 + 20; -- 30
SELECT '10' || '20'; -- 1020
```

Additional SQLite edge case: CONCAT ignores NULL arguments; || propagates NULL. CONCAT is available in SQLite 3.44.0+; use || for older versions. For hypothetical customers, first_name || ' ' || last_name AS full_name combines name columns.

## 3. SQL comments

```sql
-- Single-line comment
/* Multi-line
   comment */
SELECT 1;
```

Comments are ignored as executable instructions. SSMS shortcut Ctrl+K then Ctrl+C comments selected lines; editor shortcuts vary.

## 4. SUBSTRING / SUBSTR

A substring is a contiguous part of a string. SQL Server SUBSTRING(source,start,length) becomes SQLite SUBSTR(source,start,length). Positive positions are one-based; length is a count, not an end index.

```sql
SELECT SUBSTR('Bangalore',1,4); -- Bang
SELECT SUBSTR('Bangalore',2,4); -- anga
SELECT SUBSTR('Bangalore',4,3); -- gal
```

| Position | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| Character | B | a | n | g | a | l | o | r | e |

## 5. SUBSTR vs LIKE

A student asks why LIKE cannot solve extraction. LIKE tests whether a complete value matches a pattern; SUBSTR returns a portion of the value.

```sql
SELECT 'Rahul' LIKE 'Rah%'; -- 1
SELECT SUBSTR('Rahul',1,3); -- Rah
```

## 6. CHARINDEX / INSTR

SQL Server CHARINDEX(search,source) returns first occurrence position. SQLite INSTR(source,search) reverses arguments.

```sql
SELECT INSTR('Bangalore','a'); -- 2, not 5
SELECT INSTR('Bangalore','gal'); -- 4
SELECT INSTR('Bangalore','z'); -- 0
```

INSTR returns NULL for NULL arguments. It is a literal, case-sensitive search in SQLite.

> **Quick revision:** CONCAT joins, SUBSTR extracts, INSTR locates, LIKE tests patterns. Positive positions start at 1.

# PART B — EMAIL EXTRACTION

## 7. Sample emails table

The instructor demonstrates three email addresses. Spellings are standardised because the transcript is phonetic. SQLite TEXT avoids the SQL Server VARCHAR length problem.

```sql
CREATE TABLE emails (email_id TEXT);
INSERT INTO emails VALUES
 ('abhishek@gmail.com'),('durgesh@hotmail.com'),('sp@rediffmail.com');
```

## 8. Extract usernames — interview exercise

Return everything before @. The username (local part) varies in length, so hardcoding a length is incorrect.

```sql
SELECT email_id, INSTR(email_id,'@') AS at_position FROM emails;
SELECT SUBSTR(email_id,1,INSTR(email_id,'@')) FROM emails;
SELECT email_id, SUBSTR(email_id,1,INSTR(email_id,'@')-1) AS username FROM emails;
```

| Email | @ position | Prefix length | Username |
|---|---:|---:|---|
| abhishek@gmail.com | 9 | 8 | abhishek |
| durgesh@hotmail.com | 8 | 7 | durgesh |
| sp@rediffmail.com | 3 | 2 | sp |

```mermaid
flowchart LR
 A[Email] --> B["INSTR: locate @"]
 B --> C["Subtract 1 from position"]
 C --> D["SUBSTR from 1 for that length"]
 D --> E[Username]
```

SQL Server original approach: SUBSTRING(email_id,1,CHARINDEX('@',email_id)-1). Subtract one because the separator must not be included.

## 9. Extract domains

A student asks for gmail.com or hotmail.com only. Locate @, add one to start after it, extract to end. The instructor uses full email length as a sufficiently large extraction length.

```sql
SELECT email_id,
 SUBSTR(email_id,INSTR(email_id,'@')+1,LENGTH(email_id)) AS domain
FROM emails;
-- SQLite shortcut: omit length to extract through end
SELECT email_id, SUBSTR(email_id,INSTR(email_id,'@')+1) AS domain FROM emails;
```

| Username extraction | Domain extraction |
|---|---|
| Start = 1 | Start = @ position + 1 |
| Length = @ position - 1 | Length = remaining characters |

## 10. Both outputs and data quality

```sql
SELECT email_id,
 SUBSTR(email_id,1,INSTR(email_id,'@')-1) AS username,
 SUBSTR(email_id,INSTR(email_id,'@')+1) AS domain
FROM emails;
```

Additional SQLite data engineering safeguards: reject missing @, missing local part/domain, multiple @ and NULL before extraction.

```sql
SELECT email_id,
 SUBSTR(email_id,1,INSTR(email_id,'@')-1) AS username,
 SUBSTR(email_id,INSTR(email_id,'@')+1) AS domain
FROM emails
WHERE INSTR(email_id,'@') > 1
 AND INSTR(email_id,'@') < LENGTH(email_id)
 AND LENGTH(email_id)-LENGTH(REPLACE(email_id,'@',''))=1;
```

These checks are not full email validation. See [interactive extraction](Flashcards.html#email).

> **Quick revision:** Locate a dynamic boundary. Exclude separator by subtracting one from prefix length or adding one to suffix start.

# PART C — GROUP BY

## 11. Why GROUP BY?

The instructor uses a shop with four customers and seven purchases. We standardise amounts to the initial story (later spoken totals are inconsistent).

| customer_id | product_name | amount (INR) |
|---:|---|---:|
| 1 | iPhone | 100000 |
| 2 | MacBook | 250000 |
| 1 | Tablet | 50000 |
| 3 | Camera | 40000 |
| 2 | Pen | 50 |
| 4 | Lamp | 40 |
| 4 | iPad | 50000 |

Question: total sales by each customer. Identify grouping key = customer_id; measure = amount; operation = SUM.

```mermaid
flowchart TD
 A[Seven orders] --> B["Customer 1: 100000, 50000"]
 A --> C["Customer 2: 250000, 50"]
 A --> D["Customer 3: 40000"]
 A --> E["Customer 4: 40, 50000"]
 B --> F[150000]
 C --> G[250050]
 D --> H[40000]
 E --> I[50040]
```

Conceptually records sharing a customer_id form a group. Aggregate each group independently. The engine need not literally create distinct IDs first or follow a specific physical algorithm.

## 12. Customer-wise total sales

```sql
SELECT customer_id, SUM(amount) AS total_sales
FROM orders
GROUP BY customer_id;
```

| customer_id | total_sales |
|---:|---:|
| 1 | 150000 |
| 2 | 250050 |
| 3 | 40000 |
| 4 | 50040 |

There are four distinct customer IDs and four result rows. GROUP BY changes the result grain from one row per order to one row per customer. SUM without GROUP BY would return 490090 for the whole dataset. Output order is not guaranteed unless ORDER BY is used.

## 13. Product-wise total sales

```sql
SELECT product_name, SUM(amount) AS total_sales
FROM orders
GROUP BY product_name;
```

The grouping key changes to product_name. Each product occurs once in the sample story; repeated products would be summed within their own group.

## 14. Choosing grouping keys and aggregate functions

| Requirement | Grouping key | Aggregate |
|---|---|---|
| Customer-wise sales | customer_id | SUM(amount) |
| Product-wise sales | product_name | SUM(amount) |
| Orders per payment method | payment_id | COUNT(*) |
| Average purchase per customer | customer_id | AVG(amount) |

The lecture describes GROUP BY as used for aggregation. It is commonly used with aggregates, but can also form groups without an aggregate, e.g. SELECT customer_id FROM orders GROUP BY customer_id. DISTINCT is often clearer when only unique values are desired.

## 15. Payment-wise counts

The instructor asks for a count of people per payment ID but demonstrates COUNT(order_id). That counts orders, not necessarily people. The real classroom orders table is unavailable; we extend the seven-order story with synthetic dates and payment IDs. The lecture reports example counts of 1000, 649 and 50 for payment IDs 3, 6 and 1 respectively; these cannot be reproduced without that dataset.

```sql
SELECT payment_id, COUNT(order_id) AS total_count
FROM orders
GROUP BY payment_id;
```

COUNT(*) counts rows; COUNT(order_id) counts non-NULL order IDs. Since order_id is the primary key, these are equal in our sample.

```sql
SELECT payment_id, COUNT(DISTINCT customer_id) AS unique_customers
FROM orders
GROUP BY payment_id;
```

Use COUNT(DISTINCT customer_id) for distinct people. COUNT(customer_id) counts non-NULL customer ID occurrences, not unique customers. Choose the correct measure based on business meaning.

## 16. Grouping by month and payment ID

The instructor adds MONTH(order_date) to analyse count per month and payment method. SQLite equivalent is STRFTIME('%m',order_date), assuming supported date strings.

```sql
SELECT STRFTIME('%m',order_date) AS month,
       payment_id, COUNT(order_id) AS total_count
FROM orders
GROUP BY STRFTIME('%m',order_date), payment_id
ORDER BY month, payment_id;
```

Each group is a unique combination of month and payment ID, not two separate independent groups. For cross-year data use year-month instead to avoid merging January of different years:

```sql
SELECT STRFTIME('%Y-%m',order_date) AS year_month,
       payment_id, COUNT(*) AS total_count
FROM orders
GROUP BY STRFTIME('%Y-%m',order_date), payment_id
ORDER BY year_month, payment_id;
```

## 17. GROUP BY golden rule

For portable, deterministic aggregate queries, every selected non-aggregate column/expression should be grouped or otherwise have a well-defined value for the group.

```sql
-- Correct:
SELECT customer_id, SUM(amount) FROM orders GROUP BY customer_id;
-- Wrong or ambiguous:
SELECT customer_id, product_name, SUM(amount) FROM orders GROUP BY customer_id;
```

SQL Server rejects the second query because product_name is neither grouped nor aggregated. SQLite permits bare columns and can choose a value from an unspecified input row in the group. Special MIN/MAX behaviour does not make this general pattern reliable.

Correct if the intended grain is customer AND product:
```sql
SELECT customer_id, product_name, SUM(amount)
FROM orders GROUP BY customer_id, product_name;
```

Adding a grouping column changes grain; do not add it merely to silence errors. Alternatively remove the unnecessary column or aggregate appropriately.

## 18. Can GROUP BY contain columns absent from SELECT?

Yes.

```sql
SELECT COUNT(*) FROM orders GROUP BY payment_id;
```

This returns counts but hides which payment ID each count describes. Similarly SELECT month and count while grouping by month and payment ID creates multiple counts for a month without identifying the payment method. Include useful group keys in SELECT for interpretable output.

## 19. Does column order in GROUP BY matter?

For ordinary grouping by the same expressions, GROUP BY month,payment_id and GROUP BY payment_id,month form the same groups. The instructor recommends matching SELECT order for readability. GROUP BY does not guarantee output sorting. ORDER BY explicitly sorts and may use output aliases.

```sql
SELECT STRFTIME('%m',order_date) AS month,
 payment_id, COUNT(*) AS total_count
FROM orders
GROUP BY STRFTIME('%m',order_date), payment_id
ORDER BY month, payment_id;
```

## 20. Thinking approach

```mermaid
flowchart TD
 A[Read business question] --> B[Determine output grain]
 B --> C[Identify grouping keys]
 C --> D[Choose measure and aggregation]
 D --> E[SELECT grouping keys and aggregate]
 E --> F[GROUP BY keys]
 F --> G[ORDER BY if required]
```

"Each customer" → group by customer_id. "Total" → SUM. "Each month and payment method" → two grouping keys. "Number of people" → count distinct customer IDs rather than orders. Validate NULL and date formats. See [interactive grouping](Flashcards.html#groups).

## 21. Practice and next lecture boundary

Run [Practice.sql](Practice.sql) on a fresh database. The lecture ends by announcing HAVING, more GROUP BY questions and logical query execution order for the next class; it does not teach those topics in detail. The instructor also asks students to watch recording five and this recording. Additional functions in the referenced video are not included in this transcript and are not claimed as covered here.

## 22. Active recall

[Flashcards](Flashcards.md) · [Interactive learning](Flashcards.html) (download and open locally).

## 23. Mastery checklist

[Mastery checklist](Mastery-Checklist.md) · [Interactive checklist](Flashcards.html#mastery).

## Final revision sheet

| Requirement | SQLite syntax |
|---|---|
| Combine strings | a || b |
| Extract substring | SUBSTR(x,start,length) |
| Find first literal position | INSTR(source,search) |
| Email username | SUBSTR(email_id,1,INSTR(email_id,'@')-1) |
| Email domain | SUBSTR(email_id,INSTR(email_id,'@')+1) |
| Total by customer | GROUP BY customer_id with SUM(amount) |
| Order count | COUNT(*) |
| Unique people | COUNT(DISTINCT customer_id) |
| Month | STRFTIME('%m',order_date) |
| Year-month | STRFTIME('%Y-%m',order_date) |
| Explicit sorting | ORDER BY |

References for SQLite-specific adaptations: [Core functions](https://www.sqlite.org/lang_corefunc.html), [SELECT](https://www.sqlite.org/lang_select.html), [date functions](https://www.sqlite.org/lang_datefunc.html), [aggregate functions](https://www.sqlite.org/lang_aggfunc.html).

[Back to master index](../README.md)


## Lecture 14 supplement — CONCAT_WS and function categories

The instructor categorises built-in functions into aggregate, string, date/time, conversion and mathematical functions, with window functions and CASE taught separately. CASE is an expression rather than a function in SQL syntax. Existing chapters cover the categories.

CONCAT_WS means concatenate with separator. The first argument specifies a separator inserted between subsequent non-NULL arguments.

```sql
-- SQLite 3.44.0+ and SQL Server:
SELECT CONCAT_WS('@','A','B','C'); -- A@B@C
SELECT CONCAT_WS(', ','Mumbai','Maharashtra','India');
SELECT CONCAT_WS('-', 'A', NULL, 'B'); -- A-B
```

SQLite CONCAT_WS returns NULL for a NULL separator and skips NULL values after it; empty strings are not skipped. On older SQLite versions, use || for known non-NULL values, e.g. 'A'||'@'||'B'||'@'||'C'. For nullable arguments, explicitly handle separators rather than assuming || behaves like CONCAT_WS. CONCAT joins values without automatically adding separators. The nested CAST example is in [Chapter 5](../Chapter-05/Notes.md); date arithmetic in [Chapter 2](../Chapter-02/Notes.md); grain and counting in [Chapter 4](../Chapter-04/Notes.md).

SUBSTR/INSTR and both email extraction tasks are already covered in sections 4–10; no duplicated examples are needed.
