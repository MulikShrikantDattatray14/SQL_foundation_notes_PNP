# SQL Mastery — Chapter 12: Aggregate Window Functions and Cumulative Sum

SQLite · PNP Lecture 12. Ranking and analytical functions are deferred by the instructor. Sample records reconstruct spoken examples; original screens/datasets are unavailable. Supplementary frame semantics are explicitly marked.

## 1. Motivation
Top-selling product per category requires independent category calculations. GROUP BY category,product followed by global LIMIT 1 returns just one product overall. Ranking windows will solve the per-category problem in the next lecture; ordinary aggregation plus joins/subqueries is also possible.

## 2. Window syntax
```sql
SUM(salary) OVER (PARTITION BY department ORDER BY employee_id)
```
OVER specifies the window; PARTITION BY divides rows into independent groups; ORDER BY defines calculation order; a frame determines participating rows for frame-sensitive functions. Aggregate windows retain the input result grain. SQLite supports windows since 3.25.0.

## 3. GROUP BY versus PARTITION BY
```sql
SELECT department,MAX(salary) AS highest_salary FROM employees GROUP BY department;
SELECT *,MAX(salary) OVER(PARTITION BY department) AS highest_salary FROM employees;
```
First query returns one row per department; second repeats departmental maximum on each employee. The instructor's A/B/C example illustrates this. The exact B salary is unclear in speech; use illustrative salaries. GROUP BY and windows can coexist: windows see rows after grouping/HAVING.

## 4. Product subcategory sums
```sql
SELECT *,SUM(sale_price) OVER(PARTITION BY subcategory) AS subcategory_total
FROM products ORDER BY subcategory,product_id;
```
Each subcategory forms a partition, including All Purpose Cleaners, Appliances and Electricals, Baby and Hygiene. The sum of listed prices repeats per product. It is not sales revenue unless quantity/sales facts justify that interpretation. Spoken totals are ambiguous; do not invent exact values.

## 5. Country counts
```sql
SELECT *,COUNT(customer_id) OVER(PARTITION BY country) AS country_count
FROM customers ORDER BY country,customer_id;
```
Instructor reports Australia 30, Austria 32, France 35, India 40; original data unavailable. COUNT(id) ignores NULL, COUNT(*) counts rows; unique customers require correct source grain. PARTITION BY does not guarantee display sorting.

## 6. Monthly order counts with detail
```sql
SELECT order_id,order_date,COUNT(order_id) OVER(PARTITION BY STRFTIME('%Y-%m',order_date)) AS monthly_count
FROM orders;
```
Grouping by order_id and month yields per-order groups, not monthly counts attached to each order. SQL Server MONTH becomes SQLite STRFTIME. Month-only merges years.

## 7. Multiple partition keys
```sql
SELECT *,STRFTIME('%Y-%m',order_date) AS year_month,
 SUM(total_order_amount) OVER(PARTITION BY payment_id,STRFTIME('%Y-%m',order_date)) AS payment_month_total
FROM orders ORDER BY payment_id,year_month,order_id;
```
One partition per distinct combination, not nested physical windows. Instructor reports payment 1 January three orders totaling 5930, February one order 2835. Practice reconstructs those totals. Sorting requires final ORDER BY.

## 8. CTE and sorting
```sql
WITH totals AS (
 SELECT *,STRFTIME('%Y-%m',order_date) AS year_month,
 SUM(total_order_amount) OVER(PARTITION BY payment_id,STRFTIME('%Y-%m',order_date)) AS total
 FROM orders
)
SELECT * FROM totals ORDER BY total,order_id;
```
Instructor uses CTE to order computed sums and names expressions. SQLite allows direct ORDER BY alias and often auto-names expressions; CTE is not required just to sort. Sorting changes presentation, not calculation. For filtering window output, use outer query/CTE: SQLite permits window functions only in SELECT result and ORDER BY, not WHERE/GROUP BY/HAVING directly.

## 9. Brand exercise and small CTE
```sql
WITH sample AS (SELECT brand,sale_price FROM products ORDER BY product_id LIMIT 200)
SELECT *,COUNT(brand) OVER(PARTITION BY brand) AS brand_count,
 SUM(sale_price) OVER(PARTITION BY brand) AS brand_total FROM sample;
```
SQL Server TOP 200 becomes LIMIT 200. ORDER BY makes sample selection deterministic. Instructor reports AX count 2, another brand 4, Atomic 5, BB Combo 5. Unverified classroom counts.

## 10. Empty OVER
```sql
SELECT *,SUM(sale_price) OVER() AS grand_total FROM products;
```
No partition/order: entire input result forms one window; same grand total on each row. In classroom the scope is the 200-row CTE, not necessarily whole source table.

## 11. ORDER BY inside OVER
```sql
SELECT *,SUM(sale_price) OVER(ORDER BY sale_price) AS cumulative_price
FROM products ORDER BY sale_price,product_id;
```
With ordered aggregate and no explicit frame, SQLite defaults to RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW (EXCLUDE NO OTHERS). All peers with equal ordering values are included. Window ordering is independent of final output order.

## 12. Classroom sale-price example
First 3 => 3; seventeen 5s => 3+85=88 for each; three 6s => 106 for each; one 8 => 114; ten 9s => 204 for each. Instructor's intermediate spoken 104/14 are slips; corrected arithmetic shown. Practice constructs these exact frequencies for this portion. ORDER BY brand similarly groups equal brand peers in a default RANGE frame.

## 13. Running turnover
Day 1 sale 100 =>100; day 2 sale 500 =>600; day 3 sale 400 =>1000 (spoken 900 corrected). Running total adds previous accumulated amount to current contribution.

## 14. Marks example with unique IDs
Reconstructed initial marks: (1,Math,85),(2,Science,75),(3,English,80),(4,Social Science,95),(5,Data Analytics,85). Total 420. 
```sql
SELECT *,SUM(marks) OVER(ORDER BY id) AS cumulative_marks FROM marks1 ORDER BY id;
```
Ascending 85,160,240,335,420. Descending ID 85,180,260,335,420. Grand total unchanged; accumulation path changes.

## 15. Duplicate ID
Add (1,Math,95). Default RANGE ordered by id returns 180 for both ID 1 rows, then 255,335,430,515. This is not a row-by-row sum: equal order keys are peers. Use a separate record_id as stable tie-breaker.

## 16. ROWS versus RANGE (supplementary)
```sql
SELECT *,SUM(marks) OVER(ORDER BY id) AS peer_total,
 SUM(marks) OVER(ORDER BY id,record_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS row_total
FROM marks1 ORDER BY id,record_id;
```
RANGE includes all current peers; ROWS includes physical row positions in window ordering. Use a unique tie-breaker for deterministic per-row progression. With unique order keys, default RANGE and equivalent cumulative ROWS agree.

## 17. Ordering by subject
After duplicate ID addition, subject alphabetical peer totals: Data Analytics 85; English 165; Math 345 for both; Science 420; Social Science 515. The instructor asks students to predict output. Final ORDER BY subject,record_id displays that sequence.

## 18. Add more subject records
Reconstruct three added records (Math 95, Science 45, English 20) to match final spoken subject totals. Exact IDs unavailable. Totals: Data Analytics 85; English 100; Math 275; Science 120; Social Science 95; overall 675.

## 19. Partition and order by same column
```sql
SELECT *,SUM(marks) OVER(PARTITION BY subject ORDER BY subject) AS cumulative_marks
FROM marks1;
```
Each partition contains a single ordering peer group, so all rows repeat the subject total. Equivalent here to SUM(marks) OVER(PARTITION BY subject).

## 20. Partition by subject, order by marks
```sql
SELECT *,SUM(marks) OVER(PARTITION BY subject ORDER BY marks) AS cumulative_marks
FROM marks1 ORDER BY subject,marks,record_id;
```
English: 20,100; Math: 85,275,275; Science: 45,120; Data Analytics 85; Social Science 95. Accumulation restarts per subject. Repeated marks 95 are peers.

## 21. True per-row partitioned running total (supplementary)
```sql
SELECT *,SUM(marks) OVER(PARTITION BY subject ORDER BY marks,record_id
 ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_marks
FROM marks1 ORDER BY subject,marks,record_id;
```
Math becomes 85,180,275. Choose peer-inclusive or per-row semantics according to requirement. For daily turnover with multiple transactions, aggregate daily first or use appropriate peer grouping.

## 22. Additional interview cautions
NULL partition keys form a partition; SUM ignores NULL and returns NULL if all participating values are NULL; COUNT(*) counts rows. Repeated partition totals must not be summed again across detail rows. SQLite does not support DISTINCT inside window functions. Filter window results in an outer query. Window ORDER BY alone does not guarantee presentation order.

## 23. Thinking framework
Identify input/output grain → choose aggregate → choose partition → choose calculation ordering → choose frame and tie-breaker → apply final ORDER BY → verify duplicates, NULL and totals.

## 24. Revision
| Requirement | Pattern |
|---|---|
| Grand total repeated | SUM(x) OVER() |
| Group total repeated | SUM(x) OVER(PARTITION BY g) |
| Peer-inclusive cumulative total | SUM(x) OVER(ORDER BY k) |
| Per-row running total | SUM(x) OVER(ORDER BY k,id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) |
| Running total per group | Add PARTITION BY g |
| Filter window output | Outer SELECT/CTE |

[Practice](Practice.sql) · [Flashcards](Flashcards.md) · [Interactive](Flashcards.html) · [Checklist](Mastery-Checklist.md) · [Index](../README.md)


## Supplement — Advanced window frames

Supplementary synthetic examples. Chapter 14 remains primary for navigation functions; Chapter 15 for date spines; Chapter 16 for business patterns.

### Partition, order and frame
PARTITION BY defines group, ORDER BY logical sequence, frame selects subset per current row. ROWS counts positions; RANGE uses ordering values and peers; GROUPS counts peer groups. Frames never cross partitions. Final ORDER BY is separate.

```sql
WITH t(id,x) AS (VALUES(1,100),(2,200),(3,300),(4,400),(5,500)) SELECT id,SUM(x) OVER(ORDER BY id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) FROM t ORDER BY id;
```
Expected: 100,300,600,900,1200.

### Default frame and peers
With ORDER BY and no explicit frame, default is RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE NO OTHERS. Without ORDER BY all rows are peers and default includes full partition. Peer equality uses all window ordering terms. ROWS needs stable unique tie breaker for deterministic positional calculations.

```sql
WITH t(id,k,x) AS (VALUES(1,10,100),(2,10,200),(3,20,300),(4,40,400)) SELECT id,SUM(x) OVER(ORDER BY k),SUM(x) OVER(ORDER BY k,id ROWS UNBOUNDED PRECEDING) FROM t ORDER BY id;
```
Expected: Default 300,300,600,1000; ROWS 100,300,600,1000.

### ROWS versus RANGE versus GROUPS
ROWS offsets count rows; GROUPS offsets count peer groups. Numeric offset RANGE requires exactly one ORDER BY expression in SQLite. For ascending numeric k, RANGE n PRECEDING starts at k-n; descending reverses direction. Non-numeric RANGE offset uses IS-based peer boundary rather than calendar distance. Offsets nonnegative constant numeric; ROWS/GROUPS require integers.

```sql
WITH t(id,k,x) AS (VALUES(1,10,100),(2,10,200),(3,20,300),(4,40,400)) SELECT id,SUM(x) OVER(ORDER BY k,id ROWS BETWEEN 1 PRECEDING AND CURRENT ROW),SUM(x) OVER(ORDER BY k RANGE BETWEEN 10 PRECEDING AND CURRENT ROW),SUM(x) OVER(ORDER BY k GROUPS BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t ORDER BY id;
```
Expected: ROWS 100,300,500,700; RANGE 300,300,600,400; GROUPS 300,300,600,700.

### Frame boundaries
UNBOUNDED PRECEDING begins partition; n PRECEDING looks backward; CURRENT ROW includes current position for ROWS or peers for RANGE/GROUPS; n FOLLOWING looks forward; UNBOUNDED FOLLOWING ends partition. End boundary cannot precede start in boundary-type ordering. UNBOUNDED FOLLOWING cannot start; UNBOUNDED PRECEDING cannot end. Frames clipped to partition; may be empty. Single boundary defaults end CURRENT ROW.

```sql
WITH t(id,x) AS (VALUES(1,10),(2,20),(3,30)) SELECT id,SUM(x) OVER(ORDER BY id ROWS BETWEEN 1 PRECEDING AND 1 PRECEDING),SUM(x) OVER(ORDER BY id ROWS BETWEEN 1 FOLLOWING AND UNBOUNDED FOLLOWING) FROM t ORDER BY id;
```
Expected: Previous only NULL,10,20; future 50,30,NULL.

### Moving average and complete frames
AVG over last N rows includes available records and skips NULL. Use COUNT(*) to require N rows and COUNT(value) to require N known observations. Compute before filtering report period if earlier history required.

```sql
WITH t(id,x) AS (VALUES(1,100),(2,200),(3,NULL),(4,400),(5,500),(6,600)) SELECT id,AVG(x) OVER w AS partial_avg,CASE WHEN COUNT(x) OVER w=3 THEN AVG(x) OVER w END AS complete_avg FROM t WINDOW w AS (ORDER BY id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) ORDER BY id;
```
Expected: Partial 100,150,150,300,450,500; complete NULL until row6, then 500.

### Calendar-time rolling windows
ROWS 6 PRECEDING means seven records, not seven days. Aggregate at daily grain and use RANGE BETWEEN 6 PRECEDING AND CURRENT ROW ORDER BY JULIANDAY(day) for seven calendar dates on normalized date values. Missing days absent; use date spine if output needs missing days or zero-day average. For timestamps use numeric epoch and explicit duration/boundary policy.

```sql
WITH t(d,x) AS (VALUES('2026-01-01',100),('2026-01-02',200),('2026-01-08',300),('2026-01-09',400)) SELECT d,SUM(x) OVER(ORDER BY JULIANDAY(d) RANGE BETWEEN 6 PRECEDING AND CURRENT ROW) AS rolling FROM t ORDER BY d;
```
Expected: 100,300,500,700.

### Centered and forward-looking windows
ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING includes neighbors and current row; future-only frame begins 1 FOLLOWING. For forecasting features avoid future leakage. MIN/MAX over frame produce rolling extrema.

```sql
WITH t(id,x) AS (VALUES(1,10),(2,20),(3,30),(4,40)) SELECT id,AVG(x) OVER(ORDER BY id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING),MAX(x) OVER(ORDER BY id ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) FROM t ORDER BY id;
```
Expected: Centered 15,20,30,35; max 20,30,40,40.

### EXCLUDE clause
SQLite 3.28+ supports GROUPS, EXCLUDE and numeric RANGE offsets. EXCLUDE NO OTHERS default; CURRENT ROW removes current record; GROUP removes current and all peers; TIES removes other peers but keeps current if present. GROUP/TIES peer definition uses ORDER BY values even for ROWS frame; without ORDER BY all are peers. Exclusion never adds rows outside original frame.

```sql
WITH t(id,k,x) AS (VALUES(1,10,100),(2,10,200),(3,20,300)) SELECT id,SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE NO OTHERS),SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE CURRENT ROW),SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE GROUP),SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE TIES) FROM t ORDER BY id;
```
Expected: Rows: (1,300,200,NULL,100),(2,300,100,NULL,200),(3,600,300,300,600).

### Leave-one-out statistics
Use full partition frame EXCLUDE CURRENT ROW to compare current observation to other members. Singleton gives empty frame, AVG NULL. NULL current values are excluded but do not affect known-value AVG anyway.

```sql
WITH t(id,d,x) AS (VALUES(1,'A',10),(2,'A',20),(3,'A',30),(4,'B',40)) SELECT id,AVG(x) OVER(PARTITION BY d ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING EXCLUDE CURRENT ROW) FROM t ORDER BY id;
```
Expected: 25,20,15,NULL.

### Named windows and chaining
WINDOW after HAVING before ORDER BY. Define shared partition and ordering, then inherit with OVER(base ROWS ...). Derived window cannot add PARTITION BY; cannot override base ORDER BY; base must have no frame for chaining. OVER name can use a fully framed named window directly. Named windows improve readability, not guaranteed physical performance.

```sql
WITH t(id,d,x) AS (VALUES(1,'A',10),(2,'A',20),(3,'A',30)) SELECT id,SUM(x) OVER(w ROWS UNBOUNDED PRECEDING),AVG(x) OVER(w ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t WINDOW w AS (PARTITION BY d ORDER BY id) ORDER BY id;
```
Expected: Running 10,30,60; avg 10,15,25.

### Frame-sensitive versus frame-insensitive functions
Aggregate windows and FIRST_VALUE, LAST_VALUE, NTH_VALUE respect frame. LAG, LEAD, ROW_NUMBER, RANK, DENSE_RANK, NTILE, PERCENT_RANK, CUME_DIST ignore frame in SQLite. LAST_VALUE default often returns current peer's last value, not final partition value; use full frame and stable ordering. NTH_VALUE returns NULL when frame has too few rows.

```sql
WITH t(id,x) AS (VALUES(1,10),(2,20),(3,30)) SELECT id,LAST_VALUE(x) OVER(ORDER BY id),LAST_VALUE(x) OVER(ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING),LAG(x) OVER(ORDER BY id ROWS BETWEEN CURRENT ROW AND CURRENT ROW) FROM t ORDER BY id;
```
Expected: Default last 10,20,30; full last 30,30,30; lag NULL,10,20.

### Conditional rolling aggregates
FILTER applies to aggregate window inputs but not frame membership. Last 3 rows filtered to paid does not mean last 3 paid rows. For last 3 paid transactions, filter first in separate CTE and join result back if all rows needed. SQLite window DISTINCT not supported.

```sql
WITH t(id,s,x) AS (VALUES(1,'paid',10),(2,'failed',20),(3,'paid',30),(4,'paid',40)) SELECT id,SUM(x) FILTER(WHERE s='paid') OVER(ORDER BY id ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t ORDER BY id;
```
Expected: 10,10,30,70.

### Rolling distinct counts
SQLite disallows COUNT(DISTINCT x) OVER. For rolling distinct users per calendar date, build report date spine and join events in half-open or inclusive date range, then GROUP BY report date and COUNT DISTINCT. First-occurrence cumulative trick works for expanding distinct only, not sliding distinct with expiration.

```sql
WITH days(d) AS (VALUES('2026-01-02'),('2026-01-03'),('2026-01-04')),e(d,u) AS (VALUES('2026-01-01',1),('2026-01-02',1),('2026-01-03',2)) SELECT days.d,COUNT(DISTINCT e.u) FROM days LEFT JOIN e ON e.d>=DATE(days.d,'-1 day') AND e.d<=days.d GROUP BY days.d ORDER BY days.d;
```
Expected: 1,2,1.

### Running balance and prior cumulative value
Explicit ROWS with unique sequence supports deterministic running sums. Prior balance uses frame ending 1 PRECEDING, empty first result NULL; COALESCE zero only if opening balance zero. Threshold crossing compares current and previous balances; signed amounts may cross multiple times.

```sql
WITH t(id,x) AS (VALUES(1,40),(2,30),(3,-20),(4,60)),b AS (SELECT id,SUM(x) OVER(ORDER BY id ROWS UNBOUNDED PRECEDING) AS bal,COALESCE(SUM(x) OVER(ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING),0) AS prior FROM t) SELECT id,bal FROM b WHERE prior<60 AND bal>=60 ORDER BY id;
```
Expected: IDs 2 and 4; balances 70 and 110.

### Filtering and reporting boundaries
Window calculations see only rows surviving WHERE/GROUP BY/HAVING in same query. Compute historical rolling metric in CTE before report-date filter. Preaggregate to correct grain, use stable ordering, define missing days and NULL policy. No universal performance claim.

```sql
WITH t(d,x) AS (VALUES('2026-01-01',10),('2026-01-02',20),('2026-01-03',30)),w AS (SELECT d,SUM(x) OVER(ORDER BY d ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS rolling FROM t) SELECT * FROM w WHERE d>='2026-01-02' ORDER BY d;
```
Expected: Jan2 30, Jan3 50.
