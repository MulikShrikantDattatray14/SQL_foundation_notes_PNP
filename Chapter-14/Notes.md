# SQL Mastery — Chapter 14: Analytical and Distribution Window Functions

SQLite · Supplemental interview preparation, not PNP Lecture 14 (which was consolidated into earlier chapters). All datasets are synthetic. Reference: https://sqlite.org/windowfunctions.html.

## 1. Window function map
Chapters 12–13 cover aggregates and ROW_NUMBER/RANK/DENSE_RANK. This chapter completes SQLite's 11 specialized built-in window functions with LAG, LEAD, FIRST_VALUE, LAST_VALUE, NTH_VALUE, NTILE, PERCENT_RANK and CUME_DIST. Windows retain input result grain; they operate after WHERE and grouping. Use outer ORDER BY for presentation, outer CTE for filtering. Use stable ordering when selecting specific rows.

## 2. Monthly sales dataset
| Month | Revenue |
|---|---:|
| 2026-01 | 10000 |
| 2026-02 | 12000 |
| 2026-03 | 9000 |
| 2026-04 | 15000 |
| 2026-05 | 18000 |
| 2026-06 | 16000 |
Practice.sql creates monthly_sales with ISO first-of-month keys.

## 3. LAG
```sql
SELECT *,LAG(revenue,1,NULL) OVER(ORDER BY sales_month) AS prev FROM monthly_sales;
```
Retrieves an earlier ordered partition row. Offset defaults to 1, fallback to NULL. Offset 0 reads current row. Previous revenues: NULL,10000,12000,9000,15000,18000. Offset 2 reads two rows earlier, not two calendar months.

## 4. LEAD
```sql
SELECT *,LEAD(revenue) OVER(ORDER BY sales_month) AS next FROM monthly_sales;
```
Retrieves a later ordered row. Outputs 12000,9000,15000,18000,16000,NULL. Reversing ordering reverses navigation meaning.

## 5. Partitioned navigation
```sql
LAG(revenue) OVER(PARTITION BY region ORDER BY sales_month)
```
East revenues 10000,12000,9000 yield NULL,10000,12000. West 8000,11000,14000 yield NULL,8000,11000. Navigation resets for each region.

## 6. Navigation edge cases
Fallback is used for an absent target row, not for a NULL expression in an existing target. Values 100,NULL,300 with LAG(amount,1,0) give 0,100,NULL. COALESCE can replace both kinds of NULL only when business semantics justify it. SQLite does not support IGNORE NULLS. LAG/LEAD ignore frame boundaries, but never cross partitions. For timestamp ties, order by timestamp and unique event ID. Missing months mean LAG retrieves the previous observed row; compare month keys or use a date spine (Chapter 15).

## 7. FIRST_VALUE
```sql
FIRST_VALUE(revenue) OVER(ORDER BY sales_month)
```
With the default ordered frame, all six rows return 10000. FIRST_VALUE is determined by ordering and frame; MIN(revenue) OVER() is 9000. In a sliding frame FIRST_VALUE can change.

## 8. LAST_VALUE trap
```sql
LAST_VALUE(revenue) OVER(ORDER BY sales_month)
```
Default RANGE frame extends from start through current peers. Unique months therefore return current revenue, not June. To retrieve the partition's final revenue:
```sql
LAST_VALUE(revenue) OVER(ORDER BY sales_month
 ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
```
All rows return 16000. Alternatively FIRST_VALUE(revenue) OVER(ORDER BY sales_month DESC). With tied ordering keys, define a stable tie-breaker for value selection.

## 9. NTH_VALUE
```sql
NTH_VALUE(revenue,2) OVER(ORDER BY sales_month)
```
Position is 1-based within current frame; outputs NULL,12000,12000,12000,12000,12000. Full partition frame yields 12000 throughout. N must be positive; absent position returns NULL. NTH_VALUE is not nth distinct value; use DENSE_RANK for distinct levels.

## 10. Frame comparison
LAG/LEAD access ordered partition positions regardless of frame; FIRST_VALUE/LAST_VALUE/NTH_VALUE are frame-sensitive. NTILE/PERCENT_RANK/CUME_DIST describe the partition, not sliding frames. Empty frames yield NULL for value functions. See Chapter 12 for frame details.

## 11. NTILE
```sql
NTILE(4) OVER(ORDER BY total_spending DESC,customer_id)
```
Ten customers spending 10000 down to 1000 divide into bucket sizes 3,3,2,2. If N=q*k+r, first r buckets have q+1 rows and remaining buckets q rows. More buckets than rows leaves unused bucket numbers. Positive integer bucket count. Ties may split across buckets; unique tie-breaker makes assignment reproducible. Buckets balance rows rather than amounts or distinct values.

## 12. PERCENT_RANK
For N>1: (RANK-1)/(N-1); for N=1 returns 0. With ascending salaries 30000,50000,50000,80000,100000: ranks 1,2,2,4,5 and percent ranks 0,.25,.25,.75,1. Maximum may be below 1 if last value ties. All identical values return 0.

## 13. CUME_DIST
Cumulative count through current peer group divided by partition size. Same salaries yield .2,.6,.6,.8,1. For ascending non-NULL values it is fraction <= current salary. For descending ordering it is fraction >= current salary. Single row and all-equal partition return 1. Last peer group always reaches 1.

## 14. Distribution comparison
| Function | Meaning | Tie behavior |
|---|---|---|
| NTILE(k) | Nearly equal row buckets | Can split peers |
| PERCENT_RANK | Relative first peer position | Same for peers |
| CUME_DIST | Cumulative proportion through peer group | Same for peers |
Do not append a unique ID to PERCENT_RANK/CUME_DIST if salary peers must remain peers; use final ORDER BY for display. NULL values participate in ranking unless filtered out. SQLite ASC puts NULL first by default; DESC puts NULL last; explicit NULLS FIRST/LAST supported in SQLite 3.30+.

## 15. Interview 1 — Month-over-month growth
```sql
WITH w AS (
 SELECT *,LAG(revenue) OVER(ORDER BY sales_month) AS prev
 FROM monthly_sales
)
SELECT *,revenue-prev AS absolute_change,
 ROUND(100.0*(revenue-prev)/NULLIF(prev,0),2) AS growth_pct
FROM w ORDER BY sales_month;
```
| Month | Absolute change | Growth % |
|---|---:|---:|
| Jan | NULL | NULL |
| Feb | 2000 | 20 |
| Mar | -3000 | -25 |
| Apr | 6000 | 66.67 |
| May | 3000 | 20 |
| Jun | -2000 | -11.11 |
100.0 forces real arithmetic; NULLIF protects zero denominators. Do not label first month or zero baseline growth as zero automatically. For negative baseline the usual ratio may be misleading; define business policy.

## 16. Calendar-safe comparisons
LAG does not guarantee calendar adjacency. If February is absent, March's prior observed row is January. Compare actual month keys:
```sql
SELECT c.sales_month,c.revenue,p.revenue AS previous_calendar_revenue
FROM monthly_sales c LEFT JOIN monthly_sales p
 ON p.sales_month=DATE(c.sales_month,'-1 month');
```
Assumes one row per first-of-month key. For YoY use '-1 year'; LAG(...,12) is equivalent only on complete monthly sequences. Date spine construction belongs to Chapter 15.

## 17. Interview 2 — Transactions exceeding the previous purchase
```sql
WITH w AS (
 SELECT *,LAG(amount) OVER(PARTITION BY customer_id
 ORDER BY transaction_time,transaction_id) AS prev FROM transactions
)
SELECT * FROM w WHERE amount>prev;
```
Synthetic transactions: A amounts 100,150,120; B amounts 200,300. Qualifying IDs 2 and 5. First rows excluded because prev is NULL. Filter AFTER navigation; filtering early changes which preceding rows exist.

## 18. First and last purchase values
```sql
SELECT *,FIRST_VALUE(amount) OVER w AS first_amount,
 LAST_VALUE(amount) OVER w AS last_amount
FROM transactions
WINDOW w AS (PARTITION BY customer_id ORDER BY transaction_time,transaction_id
 ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
```
A first 100, last 120; B first 200, last 300. Named windows reduce repetition. Values do not mean MIN or MAX. When only one row per customer is required, use ROW_NUMBER or reduce repeated window output at correct grain.

## 19. Interview 3 — Time until next purchase
```sql
SELECT *,JULIANDAY(LEAD(transaction_time) OVER(
 PARTITION BY customer_id ORDER BY transaction_time,transaction_id))
 -JULIANDAY(transaction_time) AS days_until_next
FROM transactions;
```
Fractional days possible. Last event returns NULL. Same-time events return zero. Use consistent timestamps and stable IDs. Date/time details are in Chapter 15.

## 20. Interview 4 — Top spending segment
```sql
WITH w AS (SELECT *,NTILE(4) OVER(ORDER BY total_spending DESC,customer_id) AS bucket FROM customer_spending)
SELECT * FROM w WHERE bucket=1;
```
Returns C01,C02,C03 for ten customers: not exactly 25% (rounding to bucket size). If ties must remain intact, use explicit rank/distribution cutoff policy instead.

## 21. Interview 5 — Nearest-rank percentile
```sql
WITH w AS (SELECT salary,CUME_DIST() OVER(ORDER BY salary) AS cd
 FROM employee_salaries WHERE salary IS NOT NULL)
SELECT MIN(salary) FROM w WHERE cd>=0.8;
```
Returns 80000, the smallest observed salary reaching cumulative fraction .8. This is a discrete nearest-rank percentile for p>0, not an interpolated percentile. Median and continuous percentile methods belong in Chapter 4 extension. Filtering CUME_DIST<=.8 is a different requirement.

## 22. Interview 6 — Previous non-NULL value
SQLite lacks IGNORE NULLS; one reliable workaround uses a unique increasing sequence:
```sql
WITH t(id,amount) AS (VALUES(1,100),(2,NULL),(3,NULL),(4,300),(5,NULL)),
w AS (
 SELECT *,MAX(CASE WHEN amount IS NOT NULL THEN id END) OVER(
 ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING) AS previous_id
 FROM t
)
SELECT w.id,w.amount,p.amount AS previous_nonnull
FROM w LEFT JOIN t p ON p.id=w.previous_id ORDER BY w.id;
```
Outputs NULL,100,100,100,300. MAX is applied to sequence keys, not amounts. For multiple entities partition the window and join on entity plus sequence. This pattern excludes current row; forward fill would include current row.

## 23. Named windows and filtering
WINDOW w AS (PARTITION BY ... ORDER BY ...) permits reuse with OVER w. Define compatible frame once if all functions need it. WHERE cannot contain a window function directly in SQLite; CTE/derived table first. QUALIFY is supported in some other engines, not SQLite. Do not confuse final sorting with calculation ordering.

## 24. Interview decision guide
Previous/next ordered row -> LAG/LEAD. First/last/nth ordered frame row -> value functions. Equal-count buckets -> NTILE. Relative rank -> PERCENT_RANK. Cumulative distribution -> CUME_DIST. For exact row selection use ROW_NUMBER (Chapter 13). Define grain, partition, ordering, tie policy, frame, NULL policy, date completeness and output filters.

## 25. Independent exercises
1. Previous and next revenue with offsets 1 and 2.
2. Per-region growth with zero baseline.
3. Predict LAG fallback when previous amount is NULL.
4. Explain LAG on missing February.
5. Show default LAST_VALUE and full-frame LAST_VALUE side by side.
6. Retrieve third purchase amount per customer.
7. Bucket 11 customers into four groups; predict sizes.
8. Compare distribution functions when all salaries tie.
9. Compute previous purchase amount and days until next purchase.
10. Retrieve discrete 90th percentile salary ignoring NULL.
11. Find previous non-NULL amount without IGNORE NULLS.
12. Explain why early WHERE changes navigation.

[Practice SQL](Practice.sql) · [Flashcards](Flashcards.md) · [Interactive HTML](Flashcards.html) · [Mastery checklist](Mastery-Checklist.md) · [Index](../README.md)
