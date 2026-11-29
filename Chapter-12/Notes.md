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
