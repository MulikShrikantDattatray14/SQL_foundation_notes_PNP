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
- RANK<=N returns at least N records if N input rows exist, and may return more with boundary ties. RANK=N may be absent due to gaps.
- DENSE_RANK<=N counts distinct levels rather than rows.
- COUNT(*) OVER(ORDER BY key) is generally cumulative, not total row count.
- Final ORDER BY must restore desired sequence.
- Do not use a hardcoded 91–100 unless input size is guaranteed.

## 21. Thinking framework
Define grain → decide partition → decide ordering direction → decide tie policy → choose function → deterministic tie-breaker where needed → filter in outer query → final ORDER BY. For source-order problems, establish whether the intended order is actually represented.

## 22. Practice and revision
[Practice SQL](Practice.sql) · [Flashcards](Flashcards.md) · [Interactive HTML](Flashcards.html) · [Mastery checklist](Mastery-Checklist.md) · [Index](../README.md)


## Supplement — Advanced ranking and deduplication

Synthetic supplementary interview material. Chapter 16 remains primary for business-pattern deduplication, streaks and reconciliation.

### Top-N tie policy
ROW_NUMBER<=N returns min(N,partition size) rows; RANK<=N returns at least N if available and may include boundary ties; DENSE_RANK<=N returns top N distinct ordering levels. RANK=N can be absent. Keep unique tie-breakers out of business rank when ties must survive.

```sql
WITH t(id,s) AS (VALUES(1,100),(2,100),(3,90),(4,80),(5,80),(6,70)) SELECT id,ROW_NUMBER() OVER(ORDER BY s DESC,id),RANK() OVER(ORDER BY s DESC),DENSE_RANK() OVER(ORDER BY s DESC) FROM t ORDER BY id;
```
Expected: RN 1,2,3,4,5,6; rank 1,1,3,4,4,6; dense 1,1,2,3,3,4.

### Top N with boundary ties
Rank by business metric alone, filter rank<=N and apply deterministic final ORDER BY. Unlike DENSE_RANK, RANK matches top N row positions with ties. Exclude NULL metrics if ineligible.

```sql
WITH t(id,s) AS (VALUES(1,100),(2,90),(3,90),(4,80),(5,NULL)),r AS (SELECT *,RANK() OVER(ORDER BY s DESC) AS rk FROM t WHERE s IS NOT NULL) SELECT id,s FROM r WHERE rk<=2 ORDER BY rk,id;
```
Expected: IDs 1,2,3.

### Top percentage and minimum group size
For exactly ceil(p*n) records use ROW_NUMBER and COUNT OVER partition; SQLite integer arithmetic (n+9)/10 for top 10%. Ties require explicit policy. NTILE distributes rows, not distinct levels; PERCENT_RANK/CUME_DIST have different meanings.

```sql
WITH t(id,d,s) AS (VALUES(1,'A',100),(2,'A',90),(3,'A',80),(4,'B',50)),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY d ORDER BY s DESC,id) AS rn,COUNT(*) OVER(PARTITION BY d) AS n FROM t) SELECT id FROM r WHERE rn<=(n+9)/10 ORDER BY id;
```
Expected: 1,4.

### Multiple ranking dimensions
Compute independent windows for global and regional ranking. A multi-column ORDER BY defines lexicographic priority, not separate rank dimensions; partition by all keys for independent subgroup ranking.

```sql
WITH t(id,d,s) AS (VALUES(1,'A',100),(2,'A',80),(3,'B',90),(4,'B',80)) SELECT id,RANK() OVER(ORDER BY s DESC) AS global_rank,RANK() OVER(PARTITION BY d ORDER BY s DESC) AS dept_rank FROM t ORDER BY id;
```
Expected: (1,1,1),(2,3,2),(3,2,1),(4,3,2).

### Rank aggregate metrics before filtering
First aggregate to required entity-period grain, then rank, then filter. WHERE before aggregation changes population; filter ranked output in outer query. Include inactive dimension rows via spine only if business requires.

```sql
WITH t(d,p,a) AS (VALUES('A','X',40),('A','X',40),('A','Y',70),('B','X',10),('B','Y',20)),g AS (SELECT d,p,SUM(a) AS total FROM t GROUP BY d,p),r AS (SELECT *,DENSE_RANK() OVER(PARTITION BY d ORDER BY total DESC) AS rk FROM g) SELECT d,p,total FROM r WHERE rk=1 ORDER BY d;
```
Expected: A X 80; B Y 20.

### Duplicate classification
Exact duplicate projected rows differ from duplicate business keys and conflicting versions. GROUP BY full relevant key HAVING COUNT(*)>1 locates duplicated keys. COUNT(*) counts NULL keys together; decide whether unknown keys are valid. DISTINCT does not choose a preferred version.

```sql
WITH t(id,k,v) AS (VALUES(1,'A','x'),(2,'A','x'),(3,'A','y'),(4,'B','z')) SELECT k,COUNT(*) AS n,COUNT(DISTINCT v) AS known_versions FROM t GROUP BY k HAVING COUNT(*)>1;
```
Expected: A,3,2.

### Flag all duplicate records versus excess records
COUNT(*) OVER(PARTITION BY key)>1 flags every member of duplicated key groups. ROW_NUMBER>1 flags rows beyond a selected survivor. Sum excess counts = sum(group_size-1). NULL key policy explicit.

```sql
WITH t(id,k) AS (VALUES(1,'A'),(2,'A'),(3,'A'),(4,'B')),r AS (SELECT *,COUNT(*) OVER(PARTITION BY k) AS n,ROW_NUMBER() OVER(PARTITION BY k ORDER BY id) AS rn FROM t) SELECT id,n,rn FROM r WHERE n>1 ORDER BY id;
```
Expected: 1:3,1; 2:3,2; 3:3,3. Excess IDs 2,3.

### Deterministic survivor selection
Rank rows per business key by explicit quality, source priority, updated time and unique stable ID. Selection policy is a business decision. Avoid deduplicating unrelated NULL keys; preserve or quarantine them. A selected row is not necessarily the most complete across all attributes.

```sql
WITH t(id,k,quality,ts) AS (VALUES(1,'A',1,'2026-01-02'),(2,'A',2,'2026-01-01'),(3,'A',2,'2026-01-01'),(4,'B',1,'2026-01-03')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY quality DESC,ts DESC,id DESC) AS rn FROM t) SELECT id,k FROM r WHERE rn=1 ORDER BY k;
```
Expected: 3 A; 4 B.

### Latest and earliest records
Use ROW_NUMBER ordered by timestamp DESC or ASC plus stable unique ID. NULL timestamps explicitly sort last or exclude. MAX(timestamp) alone does not retrieve associated attributes; joining back can retain multiple ties. Use RANK=1 when all tied versions required.

```sql
WITH t(id,k,ts,v) AS (VALUES(1,'A','2026-01-01','old'),(2,'A','2026-01-02','new'),(3,'A','2026-01-02','corrected'),(4,'B',NULL,'unknown')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC NULLS LAST,id DESC) AS rn FROM t) SELECT id,k,v FROM r WHERE rn=1 ORDER BY k;
```
Expected: 3 A corrected; 4 B unknown (fallback policy).

### Latest record versus latest qualifying record
Rank all history then filter status to identify entities whose latest state qualifies. Filtering status before rank finds latest qualifying historical event, not current state. Timestamp ties must resolve using meaningful sequence.

```sql
WITH t(id,k,ts,s) AS (VALUES(1,'A',1,'active'),(2,'A',2,'closed'),(3,'B',1,'active')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC,id DESC) AS rn FROM t) SELECT k FROM r WHERE rn=1 AND s='active';
```
Expected: B only.

### Retrieve first and last attributes together
Rank ascending and descending separately, then conditional aggregate selected rows. Do not use MIN/MAX on unrelated attributes. Decide if one observation can be both first and last.

```sql
WITH t(id,k,ts,v) AS (VALUES(1,'A',1,'z'),(2,'A',2,'a'),(3,'B',1,'m')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts,id) AS first_rn,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC,id DESC) AS last_rn FROM t) SELECT k,MAX(CASE WHEN first_rn=1 THEN v END),MAX(CASE WHEN last_rn=1 THEN v END) FROM r GROUP BY k ORDER BY k;
```
Expected: A z,a; B m,m.

### Safe duplicate deletion
Use a unique non-NULL physical record identifier. Preview candidate IDs and survivors, backup and transaction, verify counts and constraints before commit. SQL below uses isolated TEMP table and ROLLBACK; never run against production blindly. No assumption that rowid exists for WITHOUT ROWID tables.

```sql
CREATE TEMP TABLE IF NOT EXISTS dedup_demo13(id INTEGER PRIMARY KEY,k TEXT NOT NULL,ts INTEGER NOT NULL); DELETE FROM dedup_demo13; INSERT INTO dedup_demo13 VALUES(1,'A',1),(2,'A',2),(3,'B',1); SAVEPOINT dedup_demo13_sp; WITH r AS (SELECT id,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC,id DESC) AS rn FROM dedup_demo13) DELETE FROM dedup_demo13 WHERE id IN (SELECT id FROM r WHERE rn>1); SELECT * FROM dedup_demo13 ORDER BY id; ROLLBACK TO dedup_demo13_sp; RELEASE dedup_demo13_sp; DROP TABLE dedup_demo13;
```
Expected: After deletion IDs 2,3; rollback restores fixture before cleanup.

### Prevent duplicate keys
After cleaning, enforce intended UNIQUE business key and NOT NULL where appropriate. SQLite UNIQUE permits multiple NULLs. For event ingestion use a genuine idempotency key and ON CONFLICT policy. Do not overwrite newer state with stale incoming record.

```sql
CREATE TEMP TABLE IF NOT EXISTS upsert_demo13(k TEXT NOT NULL UNIQUE,version INTEGER NOT NULL,v TEXT); DELETE FROM upsert_demo13; INSERT INTO upsert_demo13 VALUES('A',2,'new'); INSERT INTO upsert_demo13 VALUES('A',1,'stale') ON CONFLICT(k) DO UPDATE SET version=excluded.version,v=excluded.v WHERE excluded.version>upsert_demo13.version; SELECT * FROM upsert_demo13; DROP TABLE upsert_demo13;
```
Expected: A,2,new.

### Rank gaps and adjacent distinct levels
RANK gaps reflect preceding peer counts. DENSE_RANK supports adjacent distinct level comparisons; aggregate by metric level first then LAG to avoid zero differences among tied observations. Exclude missing metrics if appropriate.

```sql
WITH t(s) AS (VALUES(100),(100),(90),(80),(80)),d AS (SELECT DISTINCT s FROM t),r AS (SELECT s,DENSE_RANK() OVER(ORDER BY s DESC) AS rk,LAG(s) OVER(ORDER BY s DESC) AS prev FROM d) SELECT s,rk,prev-s AS gap FROM r ORDER BY rk;
```
Expected: 100,1,NULL; 90,2,10; 80,3,10.

### Deduplication versus reconciliation
Deduplicate only if repeated records are not legitimate observations. For multiset reconciliation compare counts per full tuple (Chapter 16). For duplicate event IDs with conflicting payloads, quarantine or resolve by explicit priority. Do not use arbitrary GROUP BY bare columns, MAX of each attribute, or constant ORDER BY to invent a survivor.

```sql
WITH t(id,k,v) AS (VALUES(1,'A','x'),(2,'A','y'),(3,'B','z')),g AS (SELECT k,COUNT(*) AS n FROM t GROUP BY k) SELECT t.* FROM t JOIN g USING(k) WHERE g.n>1 ORDER BY id;
```
Expected: IDs 1,2 for review.
