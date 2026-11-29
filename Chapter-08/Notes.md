# SQL Mastery — Chapter 8: JOIN Fundamentals, Cardinality and Interview Questions

**Level:** Beginner to interview-ready fundamentals  
**Dialect:** SQLite  
**Source:** PNP Lecture 8 transcript  
**Objective:** Understand why joins are needed, predict duplicate-key join cardinality and solve multi-table questions.

## 1. Need for JOINs

Relational tables store different information. The instructor uses students(id, student_name, subject) with IDs 1,2,3,4 and subjects(subject_id, student_id, marks) with IDs 1,2,3. Student 4 has no marks record. Names of matching columns need not be identical; students.id = subjects.student_id connects corresponding students. Matching values must represent a meaningful relationship, not merely coincidental equality.

```sql
SELECT S.id,S.student_name,S.subject,T.marks
FROM students S LEFT JOIN subjects T ON S.id=T.student_id;
```

LEFT JOIN preserves student 4 with NULL marks. Names and marks in the practice script are illustrative, not transcribed original values.

## 2. Implicit INNER JOIN

The instructor introduces a comma join with WHERE before explicit JOIN syntax. For customers IDs 1,2,3 and orders customer IDs 1,2:
```sql
SELECT * FROM customers C, orders O
WHERE C.customer_id=O.customer_id;
```
Conceptually 3×2 combinations are filtered to two matching pairs. The engine need not physically materialise them. Without the predicate, a Cartesian product results. Ordinary equality filtering cannot preserve unmatched customers directly; outer JOINs address that need. Subqueries are mentioned but not taught here.

## 3. Explicit INNER JOIN

```sql
SELECT * FROM customers C JOIN orders O ON C.customer_id=O.customer_id;
```
JOIN means INNER JOIN in this context; ON specifies matching criteria. Equivalent to the preceding comma join for this inner-join example. Prefer explicit JOIN for readability.

## 4. Aliases and ambiguous columns

AS is optional in table aliases; customers C and customers AS C are equivalent. When both tables have customer_id, SELECT customer_id is ambiguous. Use C.customer_id or O.customer_id. With outer joins, the chosen side matters because one may be NULL.

> **Quick revision:** Connect meaningful keys, use ON, qualify shared names. Matching column names need not be identical.

# PART B — JOIN TYPES

## 5. Unique-key example

The spoken first A/B list is inconsistent; use the instructor's final explained values: A.ID = 1,2,3,4,5,9; B.CID = 1,2,3,4,5,6,7,8. Matches 1–5; A-only 9; B-only 6,7,8.

## 6. INNER JOIN

```sql
SELECT A.ID,B.CID FROM A INNER JOIN B ON A.ID=B.CID;
```
Returns five matching pairs (1,1) through (5,5).

## 7. LEFT JOIN

```sql
SELECT A.ID,B.CID FROM A LEFT JOIN B ON A.ID=B.CID;
```
Five matches plus (9,NULL), six rows. LEFT OUTER JOIN is synonymous. NULL is supplied for unmatched right-side columns; stored source data is unchanged.

## 8. RIGHT JOIN

```sql
SELECT A.ID,B.CID FROM A RIGHT JOIN B ON A.ID=B.CID;
SELECT A.ID,B.CID FROM B LEFT JOIN A ON B.CID=A.ID;
```
Five matches plus (NULL,6), (NULL,7), (NULL,8): eight rows. Reversing the tables and using LEFT JOIN is equivalent when projecting columns in the same order. SELECT * may change column order. RIGHT OUTER JOIN is synonymous.

## 9. FULL OUTER JOIN

```sql
SELECT A.ID,B.CID FROM A FULL OUTER JOIN B ON A.ID=B.CID;
```
Five matching pairs, one A-only row and three B-only rows: nine rows.
Instructor's row-count question: A has 12 rows, B has 5, three match one-to-one. Result = 3 + (12-3) + (5-3) = 14. This assumes three distinct one-to-one matched pairs; duplicates require the general method below. The transcript briefly says 13 then settles on 5 rows in B.

SQLite supports native RIGHT and FULL OUTER JOIN from 3.39.0. For older versions, reverse RIGHT into LEFT; emulate FULL with LEFT JOIN UNION ALL a reversed LEFT JOIN retaining only unmatched right rows.

## 10. Compare JOIN types

| Type | Matches | A-only | B-only | Total |
|---|---:|---:|---:|---:|
| INNER | 5 | 0 | 0 | 5 |
| LEFT | 5 | 1 | 0 | 6 |
| RIGHT | 5 | 0 | 3 | 8 |
| FULL OUTER | 5 | 1 | 3 | 9 |

Output order is not guaranteed without ORDER BY. Diagrams of overlapping sets describe preservation, not duplicate multiplicity. The instructor defers self joins and cross joins. Clarification: self join is a table joined to itself and may use inner or outer joins; unrestricted CROSS JOIN creates every pair. Neither is simply a subtype of inner join.

## 11. JOIN performance

A student asks which join executes first or fastest. The instructor suggests inner joins may scan less. Clarification: no universal speed ranking; size, selectivity, indexes, join conditions and optimizer matter. The logical left/right inputs are not necessarily physical execution order. Inspect EXPLAIN QUERY PLAN for SQLite.

> **Quick revision:** INNER matches; LEFT preserves left; RIGHT preserves right; FULL preserves both. Count actual row pairs, not distinct keys.

# PART C — DUPLICATE-KEY CARDINALITY

## 12. Exact classroom S and T dataset

```sql
CREATE TABLE S(a INTEGER);
CREATE TABLE T(a INTEGER);
INSERT INTO S VALUES (1),(2),(3),(4),(5),(3),(3),(2),(1),(9);
INSERT INTO T VALUES (1),(2),(2),(3),(3),(7),(8),(9);
```

S has 10 rows; T has 8 rows. Common keys 1,2,3,9. Left-only 4,5; right-only 7,8.

## 13. Frequency multiplication

Every occurrence of a matching key on the left matches every occurrence of that key on the right. For key k with m left rows and n right rows, matching pairs = m×n.

| Key | S count | T count | Matched pairs |
|---|---:|---:|---:|
| 1 | 2 | 1 | 2 |
| 2 | 2 | 2 | 4 |
| 3 | 3 | 2 | 6 |
| 4 | 1 | 0 | 0 |
| 5 | 1 | 0 | 0 |
| 7 | 0 | 1 | 0 |
| 8 | 0 | 1 | 0 |
| 9 | 1 | 1 | 1 |
| Total | 10 | 8 | 13 |

The instructor initially says 12, then a student notices the second occurrence of 1 in S; the corrected INNER count is 13.

## 14. INNER JOIN count

```sql
SELECT COUNT(*) FROM S INNER JOIN T ON S.a=T.a;
```
2+4+6+1=13. Output pairs: (1,1) twice, (2,2) four times, (3,3) six times, (9,9) once. SQL does not automatically remove identical output rows.

## 15. LEFT JOIN count

```sql
SELECT COUNT(*) FROM S LEFT JOIN T ON S.a=T.a;
```
13 matched pairs + (4,NULL) + (5,NULL) = 15.

## 16. RIGHT JOIN count

```sql
SELECT COUNT(*) FROM S RIGHT JOIN T ON S.a=T.a;
```
13 matched pairs + (NULL,7) + (NULL,8) = 15.

## 17. FULL OUTER JOIN count

```sql
SELECT COUNT(*) FROM S FULL OUTER JOIN T ON S.a=T.a;
```
13 matched pairs + 2 unmatched left rows + 2 unmatched right rows = 17.

## 18. General row-count formula

Let M = sum of left-frequency × right-frequency over matching keys; L = count of unmatched left rows; R = count of unmatched right rows. For an ordinary equality join:
- INNER = M
- LEFT = M+L
- RIGHT = M+R
- FULL = M+L+R

Count every unmatched occurrence, not just distinct keys. Example: three unmatched copies of 4 produce three left-only rows. A CROSS JOIN without a restriction yields 10×8=80 pairs for S and T. NULL does not equal NULL with ordinary =; each NULL input row is unmatched, unless a NULL-safe condition such as IS is used. These NULL examples supplement the lecture.

```mermaid
flowchart TD
 A[Count frequencies per key] --> B[Multiply matching frequencies]
 B --> C[Sum matched pairs M]
 C --> D[Count unmatched left L and right R]
 D --> E[Choose formula by JOIN type]
```

> **Quick revision:** Match duplicates by multiplication, then add unmatched rows according to join type. FULL is not simply the sum of left and right table sizes.

# PART D — INTERVIEW TRICKS

## 19. RIGHT JOIN producing INNER JOIN results

```sql
SELECT S.a,T.a FROM S RIGHT JOIN T ON S.a=T.a
WHERE S.a IS NOT NULL;
```
Eliminates unmatched right rows; returns 13 matching pairs.

## 20. LEFT JOIN producing INNER JOIN results

```sql
SELECT S.a,T.a FROM S LEFT JOIN T ON S.a=T.a
WHERE T.a IS NOT NULL;
```
Eliminates unmatched left rows; returns 13. The equality-join key is a safe match indicator here. In general use a right-side non-nullable key; filtering a nullable descriptive column can discard valid matches. FULL OUTER JOIN plus both non-null keys also returns inner matches in this example. LEFT JOIN cannot generally reconstruct unmatched right rows through filtering alone. RIGHT can be expressed by reversing inputs of LEFT JOIN.

## 21. FULL OUTER JOIN vs UNION

Student asks whether they produce the same result. JOIN combines related rows horizontally; UNION combines compatible SELECT result rows vertically and removes duplicate rows; UNION ALL preserves them. Inputs must have the same number of result columns. They serve different purposes. Additional SQLite full-join emulation:
```sql
SELECT S.a AS s_a,T.a AS t_a FROM S LEFT JOIN T ON S.a=T.a
UNION ALL
SELECT S.a,T.a FROM T LEFT JOIN S ON S.a=T.a WHERE S.a IS NULL;
```
Returns 17 rows. UNION instead of UNION ALL would incorrectly remove repeated pairs for this dataset.

# PART E — MULTIPLE TABLES

## 22. Three-table classroom question

Retrieve first name, last name, order date, product ID and quantity. Preview top two rows of customers, orders and orderdetails using SQLite LIMIT 2 instead of SQL Server TOP 2.

```mermaid
flowchart LR
 C[customers] -->|customer_id| O[orders]
 O -->|order_id| D[orderdetails]
```

```sql
SELECT C.first_name,C.last_name,O.order_date,OD.product_id,OD.quantity
FROM customers C
JOIN orders O ON C.customer_id=O.customer_id
JOIN orderdetails OD ON O.order_id=OD.order_id;
```
The third table may connect through either previously joined table if there is a meaningful key. A fourth table can be added similarly. The result grain is an order line, not one row per customer. Instructor demonstrates DISTINCT; it removes identical selected combinations, not necessarily accidental duplicates. Different transactions may share all five projected values, so use DISTINCT only if business semantics require it. Include order ID or detail ID for transaction identity. Actual classroom dataset not supplied.

## 23. Customers who never ordered

Return all columns from customers only.
```sql
SELECT C.*
FROM customers C LEFT JOIN orders O ON C.customer_id=O.customer_id
WHERE O.customer_id IS NULL;
```
The instructor reports 78 customers in the classroom dataset; Chapter 7 reported two in its separate demonstration. These figures cannot be reconciled or verified without the actual data. A non-null order primary key IS NULL is an equivalent anti-join in our schema. INNER JOIN excludes unmatched customers. C.* projects only customer columns. This revises Chapter 7.

## 24. Thinking framework

For row-count questions: list keys, count frequencies, multiply matches, add unmatched occurrences from preserved sides. For query-writing: identify output grain, find necessary tables and real relationship keys, choose which rows to preserve, write ON conditions, select qualified columns, filter and verify. Avoid using DISTINCT to hide legitimate row multiplication.

## 25. Practice, active recall and mastery

Run [Practice.sql](Practice.sql) in a fresh SQLite database (3.39+ for native right/full joins). [Flashcards](Flashcards.md) · [Interactive JOIN playground](Flashcards.html) · [Mastery checklist](Mastery-Checklist.md).

## Final revision sheet

| Concept | Rule |
|---|---|
| Matching column names | Can differ |
| Matching values | Must satisfy meaningful ON predicate |
| Implicit INNER | FROM A,B WHERE A.key=B.key |
| Explicit INNER | FROM A JOIN B ON A.key=B.key |
| Matching rows | Sum of frequency products |
| LEFT | M+L |
| RIGHT | M+R |
| FULL | M+L+R |
| Classroom counts | 13,15,15,17 |
| Outer to inner | Filter unmatched-side key IS NOT NULL |
| Anti-join | LEFT JOIN + right key IS NULL |
| UNION ALL | Stack compatible results, preserve duplicates |
| Multi-table joins | Trace meaningful keys |

[Back to master index](../README.md)


## Supplement — Advanced JOIN cardinality and fanout prevention

Synthetic interview preparation; existing lecture notes preserved.

### CROSS JOIN and zero-filled combinations
Cartesian product makes every pair; m*n rows, zero if either input empty. Build expected dimension/date combinations, then LEFT JOIN preaggregated facts. Restrict to meaningful eligible pairs.

```sql
WITH stores(s) AS (VALUES('A'),('B')),days(d) AS (VALUES('2026-01-01'),('2026-01-02')),sales(s,d,amount) AS (VALUES('A','2026-01-01',10),('A','2026-01-01',20)),f AS (SELECT s,d,SUM(amount) AS total FROM sales GROUP BY s,d) SELECT stores.s,days.d,COALESCE(f.total,0) FROM stores CROSS JOIN days LEFT JOIN f ON f.s=stores.s AND f.d=days.d ORDER BY stores.s,days.d;
```
Expected: A day1 30, remaining three 0; assumes absence means zero.

### Composite join keys
Join every component of the business key. A partial key can cross tenants, versions or dates. Check uniqueness with GROUP BY key columns HAVING COUNT(*)>1. NULL-safe equality policy must be explicit.

```sql
WITH o(tenant,id) AS (VALUES('A',1),('B',1)),d(tenant,id,amount) AS (VALUES('A',1,10),('B',1,20)) SELECT o.tenant,o.id,d.amount FROM o JOIN d ON o.tenant=d.tenant AND o.id=d.id ORDER BY o.tenant;
```
Expected: A 1 10; B 1 20. Joining id alone yields four rows.

### Multiple fact tables and fanout
Joining two independent one-to-many children on a parent key creates m*n matched combinations per parent. Example 2 orders and 3 payments -> 6 rows, repeating order total three times and payment total twice. Preaggregate each child to parent grain before joining. SUM(DISTINCT amount) is not a fix because equal legitimate amounts are lost.

```sql
WITH c(id) AS (VALUES(1),(2)),o(cid,amount) AS (VALUES(1,100),(1,100)),p(cid,amount) AS (VALUES(1,10),(1,20),(1,30)),oa AS (SELECT cid,SUM(amount) AS orders FROM o GROUP BY cid),pa AS (SELECT cid,SUM(amount) AS payments FROM p GROUP BY cid) SELECT c.id,COALESCE(oa.orders,0),COALESCE(pa.payments,0) FROM c LEFT JOIN oa ON c.id=oa.cid LEFT JOIN pa ON c.id=pa.cid ORDER BY c.id;
```
Expected: 1: 200,60; 2: 0,0. Raw join gives 600,120.

### Join grain and cardinality audit
For expected many-to-one joins validate right key uniqueness and count rows before and after. A LEFT JOIN can increase rows; an INNER JOIN can increase, decrease or preserve rows. COUNT DISTINCT on left ID can hide fanout. Group joined rows per unique left row ID to identify >1 matches.

```sql
WITH a(id,k) AS (VALUES(1,10),(2,20),(3,30)),b(id,k) AS (VALUES(11,10),(12,10),(13,20)) SELECT a.id,COUNT(b.id) AS matches FROM a LEFT JOIN b ON a.k=b.k GROUP BY a.id ORDER BY a.id;
```
Expected: 1:2, 2:1, 3:0.

### Bridge tables and allocation
Many-to-many bridge joins repeat facts for each category. For additive allocated revenue use defined weights summing to one per fact; otherwise category totals are intentionally overlapping and not additive. Validate duplicate links and weight sums.

```sql
WITH sales(id,amount) AS (VALUES(1,100),(2,200)),bridge(id,tag,w) AS (VALUES(1,'X',0.5),(1,'Y',0.5),(2,'X',1.0)) SELECT tag,SUM(amount*w) AS allocated FROM sales JOIN bridge USING(id) GROUP BY tag ORDER BY tag;
```
Expected: X 250, Y 50.

### USING, NATURAL and join predicates
USING(k) joins same-named columns and suppresses redundant key in unqualified star output. NATURAL JOIN uses every common column name and can silently change when schema changes; prefer explicit ON. OR predicates can match multiple candidates; use explicit match priority and rank when exactly one match required. Do not confuse ON and WHERE with outer joins (Chapter 7).

```sql
WITH a(k,v) AS (VALUES(1,'a')),b(k,v) AS (VALUES(1,'b')) SELECT a.k,a.v,b.v FROM a JOIN b USING(k);
```
Expected: 1,a,b; NATURAL JOIN would return no rows here.

### Full reconciliation and NULL-safe matching
FULL JOIN available SQLite 3.39+. Older emulation LEFT JOIN UNION ALL reversed unmatched rows covered in Chapter 8. Compare nullable attributes using IS NOT (Chapter 5); validate key uniqueness first, and distinguish absent row from NULL attribute using non-NULL identifier. Multiset reconciliation Chapter 16.

```sql
WITH a(id,v) AS (VALUES(1,'x'),(2,NULL),(3,'z')),b(id,v) AS (VALUES(1,'x'),(2,'y'),(4,'w')),k AS (SELECT id FROM a UNION SELECT id FROM b) SELECT k.id,CASE WHEN a.id IS NULL THEN 'inserted' WHEN b.id IS NULL THEN 'deleted' WHEN a.v IS NOT b.v THEN 'changed' ELSE 'same' END AS status FROM k LEFT JOIN a USING(id) LEFT JOIN b USING(id) ORDER BY k.id;
```
Expected: same,changed,deleted,inserted.

### Join performance and correctness
Indexes on join keys and composite keys can help; inspect EXPLAIN QUERY PLAN. Avoid unnecessary joins, Cartesian products and function-wrapped keys where practical. SQLite CROSS JOIN can constrain optimizer join reordering; not a universal performance improvement. Choose syntax for semantics first. Correlated EXISTS may short-circuit logically; actual plans vary.

```sql
EXPLAIN QUERY PLAN WITH a(k) AS (VALUES(1),(2)),b(k) AS (VALUES(1),(3)) SELECT * FROM a JOIN b ON a.k=b.k;
```
Expected: Plan varies by version; inspect scans/searches.
