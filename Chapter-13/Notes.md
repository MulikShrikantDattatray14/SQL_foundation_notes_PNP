# SQL Mastery — Chapter 13: Ranking Window Functions

SQLite · PNP Lecture 13. Source: supplied transcript. Original classroom tables/screens unavailable. Reconstructed examples are explicitly illustrative. The final exercise ends before a clear instructor solution.

## 1. Ranking foundations
RANK(), DENSE_RANK(), ROW_NUMBER() assign positions without collapsing rows. They take no arguments; the ordering criterion belongs in OVER. PARTITION BY resets ranking for each group. DESC gives highest value position 1; ASC gives lowest. Outer ORDER BY controls presentation.

## 2. Monthly payment ranking
First aggregate orders by payment_id. Then add month to grouping. SQL Server MONTH(order_date) becomes SQLite STRFTIME('%m',order_date); prefer year-month across multiple years. Grouping returns only observed combinations, not automatically all 12 months.
```sql
WITH monthly_payments AS (
 SELECT payment_id,STRFTIME('%Y-%m',order_date) AS year_month,
 SUM(total_order_amount) AS total_amount
 FROM orders GROUP BY payment_id,STRFTIME('%Y-%m',order_date)
)
SELECT *,RANK() OVER(PARTITION BY payment_id ORDER BY total_amount DESC) AS monthly_rank
FROM monthly_payments ORDER BY payment_id,monthly_rank,year_month;
```
Classroom payment 1: December first, August second, November third, February lowest (2835). Payment 2: December first, October second, September third, January lowest. Other amounts unavailable; practice data reconstructs the relative ordering. CTE ORDER BY restriction mentioned by instructor is SQL Server-specific; SQLite permits it, but final ordering requires outer ORDER BY.

## 3. Why aggregate first?
Ranking raw order amounts answers a different question than ranking monthly totals. The desired grain is payment ID + year-month. A global LIMIT 1 returns only one overall result; ordinary aggregation plus other SQL constructs can also solve top-per-group.

## 4. RANK
For marks 98,78,78,45,45 the ranks are 1,2,2,4,4. Next mark 35 receives rank 6. Rank = 1 + number of rows strictly ahead of the current peer group. Equal ordering keys are peers, gaps reflect peer multiplicity.

## 5. DENSE_RANK
Same marks give 1,2,2,3,3; next 35 receives 4. Dense rank = 1 + number of distinct preceding ordering groups. No gaps.

## 6. ROW_NUMBER
Same marks receive sequential 1,2,3,4,5. Equal marks receive distinct positions; their assignment is unspecified without a tie-breaker. Use record_id or another stable unique key for deterministic numbering.

## 7. Side-by-side classroom demonstration
Reconstructed students: Abhigyan 98, Himanshu 78, Kartik 78, Sakshi 45, Durgesh 45. Names are phonetic interpretations; marks and ties follow lecture.
```sql
SELECT *,RANK() OVER(ORDER BY marks DESC) AS competition_rank,
 DENSE_RANK() OVER(ORDER BY marks DESC) AS dense_rank_value,
 ROW_NUMBER() OVER(ORDER BY marks DESC,record_id) AS row_num
FROM ranking ORDER BY marks DESC,record_id;
```
| Marks | RANK | DENSE_RANK | ROW_NUMBER |
|---:|---:|---:|---:|
| 98 | 1 | 1 | 1 |
| 78 | 2 | 2 | 2 |
| 78 | 2 | 2 | 3 |
| 45 | 4 | 3 | 4 |
| 45 | 4 | 3 | 5 |
| 35 (extra) | 6 | 4 | 6 |

## 8. Which function to choose?
Instructor recommends DENSE_RANK and ROW_NUMBER frequently; frequency claim is not verified and not a rule. Use RANK for competition ranking, DENSE_RANK for distinct value levels, ROW_NUMBER for individual positions and deterministic selection. Example: top 3 distinct marks returns five rows via dense rank; top 3 positions via rank returns three in this dataset, but may return more if boundary ties; row_number<=3 returns exactly three if available.

## 9. Tie-breakers
Do not add unique record_id to RANK or DENSE_RANK if ties on marks must be preserved: it breaks the peer groups. Add it to ROW_NUMBER and final display ORDER BY instead. Multiple ranking functions can use different window specifications in the same query.

## 10. Top-N per partition (supplementary)
```sql
WITH monthly AS (
 SELECT payment_id,STRFTIME('%Y-%m',order_date) AS year_month,SUM(total_order_amount) AS total_amount
 FROM orders GROUP BY payment_id,STRFTIME('%Y-%m',order_date)
), ranked AS (
 SELECT *,DENSE_RANK() OVER(PARTITION BY payment_id ORDER BY total_amount DESC) AS rnk FROM monthly
)
SELECT * FROM ranked WHERE rnk<=2 ORDER BY payment_id,rnk,year_month;
```
Use ROW_NUMBER with year_month tie-breaker for exactly two months per payment ID if available. Filter via outer query; SQLite window functions cannot appear directly in WHERE. Rank 1 with RANK or DENSE_RANK preserves all top ties.

## 11. Second highest distinct marks (supplementary)
DENSE_RANK=2 returns everyone with second distinct highest mark, if it exists. ROW_NUMBER=2 returns just one second-position row. RANK=2 may not exist if first position is tied.

## 12. ORDER BY requirement by dialect
SQL Server requires ORDER BY for these ranking functions. SQLite permits ROW_NUMBER() OVER(), numbering rows in arbitrary order. RANK() OVER() and DENSE_RANK() OVER() return 1 for all rows in a partition because all rows are peers. This corrects the instructor's SQL Server-specific universal wording. Unordered numbering is not deterministic.

## 13. Cumulative sum refresher
The instructor starts with a table in ID order, then jumbles IDs while wanting to retain the previously displayed sequence. Reconstructed sequence:
| source_seq | student | id | marks |
|---:|---|---:|---:|
| 1 | Durgesh | 5 | 45 |
| 2 | Himanshu | 9 | 78 |
| 3 | Kartik | 3 | 78 |
| 4 | Abhigyan | 2 | 98 |
| 5 | Sakshi | 7 | 45 |
Transcript lists inconsistent middle ID assignments; use this reconstruction consistent with Abhigyan ID 2 and desired marks sequence. Desired cumulative sums: 45,123,201,299,344. ORDER BY id gives marks 98,78,45,45,78 and totals 98,176,221,266,344. Different sequence, same final sum.

## 14. Classroom constant-order trick
```sql
WITH numbered AS (
 SELECT *,ROW_NUMBER() OVER(ORDER BY (SELECT 0)) AS rn FROM ranking
)
SELECT student_name,marks,id,SUM(marks) OVER(ORDER BY rn ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_sum
FROM numbered ORDER BY rn;
```
Instructor demonstrates ORDER BY (SELECT 0), alternatively (SELECT NULL), to satisfy SQL Server's window ordering syntax while assigning numbers without a meaningful sort key. It can appear to preserve scan order in a demonstration. It DOES NOT guarantee insertion order, previously displayed order, or repeatability; every row ties on a constant. SQL tables have no inherent logical order. SQL Server constant subquery trick is not a production solution to original-order recovery.

## 15. Correct deterministic solution
Store an explicit source_seq when ingesting ordered records, or use another key that genuinely defines the required sequence (timestamp plus unique ID). 
```sql
WITH numbered AS (
 SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq,record_id) AS rn FROM ranking
)
SELECT student_name,marks,id,SUM(marks) OVER(ORDER BY rn ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_sum
FROM numbered ORDER BY rn;
```
Direct SUM OVER(ORDER BY source_seq,record_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) is simpler. If no meaningful order information exists, the original sequence cannot be reliably recovered. SQLite rowid may reflect current row storage identifiers, not necessarily original ingestion order; do not assume it encodes business ordering.

## 16. Interview question: last 10 rows without LIMIT/OFFSET
Instructor asks for last 10 rows of 100-row pets table in the same displayed order, without any ordered column. The transcript ends during student answers. Clarify ordering first: no defined order means no defined last 10. Below is a supplementary solution assuming source_seq represents intended order.

## 17. Fixed size solution
For exactly 100 rows, number using source_seq then WHERE rn BETWEEN 91 AND 100. This hardcodes size and is not robust.

## 18. Dynamic size solution
```sql
WITH numbered AS (
 SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq,pet_id) AS rn,
 COUNT(*) OVER() AS total_rows FROM pets
)
SELECT pet_id,name,kind FROM numbered
WHERE rn>total_rows-10 ORDER BY rn;
```
For 100 rows gives 91–100. For 7 rows returns all 7. For 0 rows returns none. No LIMIT/OFFSET. Select original columns to avoid helper columns in output. COUNT(*) OVER() is the entire input count.

## 19. Reverse numbering alternative
```sql
WITH numbered AS (
 SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq DESC,pet_id DESC) AS rn FROM pets
)
SELECT pet_id,name,kind FROM numbered WHERE rn<=10 ORDER BY rn DESC;
```
Descending number 1 is last original row. Reversing the selected positions restores original ascending order. Need same ordering key and reversed tie-breaker.

## 20. Common errors
- ROW_NUMBER without meaningful ordering cannot guarantee original order.
- Filtering rn directly in WHERE at same query level is invalid.
- RANK<=N may return fewer or more than N records when ties exist.
- DENSE_RANK<=N counts distinct levels rather than rows.
- COUNT(*) OVER(ORDER BY key) is generally cumulative, not total row count.
- Final ORDER BY must restore desired sequence.
- Do not use a hardcoded 91–100 unless input size is guaranteed.

## 21. Thinking framework
Define grain → decide partition → decide ordering direction → decide tie policy → choose function → deterministic tie-breaker where needed → filter in outer query → final ORDER BY. For source-order problems, establish whether the intended order is actually represented.

## 22. Practice and revision
[Practice SQL](Practice.sql) · [Flashcards](Flashcards.md) · [Interactive HTML](Flashcards.html) · [Mastery checklist](Mastery-Checklist.md) · [Index](../README.md)
