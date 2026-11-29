# SQL Mastery — Chapter 9: Subqueries and Common Table Expressions

**Level:** Beginner to intermediate  
**Dialect:** SQLite  
**Source:** PNP Lecture 9 transcript  
**Objective:** Understand named and nested intermediate results, their scope, joins, aggregation, and query optimisation.

The original pets and e-commerce datasets and on-screen queries are not supplied. Sample rows below are illustrative. SQL Server restrictions and instructor performance anecdotes are distinguished from SQLite behaviour.

# PART A — CTE FOUNDATIONS

## 1. Intermediate result sets
A result set is the rows and columns returned by a query. A query result can be used as input to another query rather than being stored permanently. The classroom pets table contains pet_id, name, kind, gender, age and owner_id.

## 2. Common Table Expressions
A CTE is a named query result available within one SQL statement, not a persistent physical or session-level temporary table.
```sql
WITH cte_name AS (
 SELECT columns FROM table_name WHERE condition
)
SELECT * FROM cte_name;
```
WITH introduces the definition; AS and parentheses identify the defining query. SQLite allows WITH before SELECT, INSERT, UPDATE and DELETE. The lecture mentions SELECT, UPDATE and DELETE. CTEs can be joined, used in set operations and referenced by subqueries within their scope. They make large queries easier to understand.

## 3. First CTE
```sql
WITH dogs AS (
 SELECT name,kind,gender FROM pets WHERE kind='Dog'
)
SELECT * FROM dogs WHERE name LIKE 'A%';
```
The instructor finds Angel. SELECT name instead of * returns only the name. A separate SELECT FROM dogs after the statement ends fails unless an object named dogs exists.

# PART B — CHAINED CTEs

## 4. Multiple CTEs
Write WITH once, separate definitions with commas. A subsequent CTE can reference an earlier one; dependency order improves portability and readability.

## 5. Classroom exercise: dog names
```sql
WITH dogs AS (
 SELECT name,kind,gender FROM pets WHERE kind='Dog'
), dogs_with_selected_prefixes AS (
 SELECT * FROM dogs WHERE name LIKE 'A%' OR name LIKE 'B%' OR name LIKE 'C%'
), dogs_with_long_names AS (
 SELECT * FROM dogs_with_selected_prefixes WHERE LENGTH(name)>7
)
SELECT * FROM dogs_with_long_names;
```
SQL Server LEN becomes SQLite LENGTH (trailing-space semantics differ). The transcript reports three qualifying rows including Crockett. Our illustrative six-pet data returns Crockett only. Charlie has seven characters and is excluded by >7. A single WHERE with grouped OR conditions is equivalent here.

```mermaid
flowchart TD
 A[All pets] --> B[Dogs]
 B --> C[Names starting A B or C]
 C --> D[Name length greater than seven]
```

## 6. Naming
Use meaningful names such as dogs_with_long_names instead of cte3. Each stage should communicate its business purpose.

# PART C — LIMITATIONS AND PERFORMANCE

## 7. Computed columns need clear names
The instructor groups veterinary procedure details by procedure_subcode and the first four characters of procedure_type, summing price. SQL Server reports unnamed output columns when wrapping unaliased SUM and SUBSTRING in a CTE. SQLite often generates expression-based column names instead of rejecting them; explicit aliases are still good practice.
```sql
WITH procedure_totals AS (
 SELECT procedure_subcode,
        SUBSTR(procedure_type,1,4) AS four_characters,
        SUM(price) AS total_price
 FROM procedures_details
 GROUP BY procedure_subcode,SUBSTR(procedure_type,1,4)
)
SELECT * FROM procedure_totals;
```
The reconstructed table represents procedure code, subcode, type and price. SQL Server SUBSTRING becomes SUBSTR. You can alternatively declare output names in the CTE header:
```sql
WITH procedure_totals(subcode,prefix,total_price) AS (
 SELECT procedure_subcode,SUBSTR(procedure_type,1,4),SUM(price)
 FROM procedures_details GROUP BY procedure_subcode,SUBSTR(procedure_type,1,4)
)
SELECT * FROM procedure_totals;
```
The list must have the same number of names as output columns.

## 8. ORDER BY inside CTEs
The instructor demonstrates SQL Server rejecting a bare ORDER BY inside a CTE and describes it as prohibited. SQL Server has exceptions, such as TOP or OFFSET/FETCH. SQLite permits ORDER BY inside a CTE. Do not rely on intermediate ordering to guarantee final order; use outer ORDER BY.
```sql
WITH expensive_procedures AS (
 SELECT * FROM procedures_details ORDER BY price DESC LIMIT 2
)
SELECT * FROM expensive_procedures ORDER BY price DESC,procedure_subcode;
```
The inner ORDER BY determines which rows LIMIT selects. An outer ORDER BY determines display order. Include a stable tie-breaker in the inner order when ties matter.

## 9. CTE performance and scope
The instructor describes a billion-row example taking five minutes first and under 30 seconds after caching, and recommends subqueries for urgent ad hoc requests and CTEs for longer projects. Treat this as a personal anecdote, not a general database guarantee. Ordinary CTE results are not automatically cached across separately executed statements, even within one session. SQL Server CTEs are not automatically materialized. SQLite may flatten, materialize or use a co-routine for a query, depending on the planner. Repeated query speed can change due to page caches or execution plans; this does not establish a CTE-result cache.
Use EXPLAIN QUERY PLAN, representative data and measurements. Indexes and selectivity may avoid full scans. SQLite 3.35+ supports AS MATERIALIZED and AS NOT MATERIALIZED as non-binding planning hints; they are not session caches. Use an explicitly created TEMP TABLE if results must be reused across statements, with refresh and cleanup considered. Choose CTE vs subquery primarily for clarity and measured behaviour, not deadlines.

# PART D — JOINING CTEs AND SET OPERATIONS

## 10. Join two CTEs
The classroom filters dogs and procedure history for codes 1A2 and 3A4 (phonetic transcript interpreted as these text codes).
```sql
WITH dogs AS (
 SELECT * FROM pets WHERE kind='Dog'
), selected_procedures AS (
 SELECT * FROM procedures_history WHERE procedure_code IN ('1A2','3A4')
)
SELECT D.pet_id,D.name,D.owner_id,H.procedure_code
FROM dogs D JOIN selected_procedures H ON D.pet_id=H.pet_id;
```
Match pet_id, not name. Multiple procedure records per pet can produce multiple rows.

## 11. Joined result as a third CTE
SQL Server rejects duplicate column names in a CTE, e.g. pet_id from both inputs of SELECT *. SQLite often disambiguates duplicate names automatically; do not rely on generated names. Select needed columns or give each a distinct alias.
```sql
WITH dogs AS (SELECT * FROM pets WHERE kind='Dog'),
selected_procedures AS (
 SELECT * FROM procedures_history WHERE procedure_code IN ('1A2','3A4')
), eligible_pets AS (
 SELECT D.pet_id,D.owner_id
 FROM dogs D JOIN selected_procedures H ON D.pet_id=H.pet_id
)
SELECT * FROM eligible_pets;
```
If one row per pet is required, use DISTINCT pet_id,owner_id or EXISTS. The classroom reports four pet IDs, but the source records are unavailable.

## 12. Retrieve owners' cities
The owners table does not contain pet_id. Preserve owner_id in the third CTE so the final JOIN can connect to owners.
```sql
WITH dogs AS (SELECT * FROM pets WHERE kind='Dog'),
selected_procedures AS (
 SELECT * FROM procedures_history WHERE procedure_code IN ('1A2','3A4')
), eligible_pets AS (
 SELECT DISTINCT D.pet_id,D.owner_id
 FROM dogs D JOIN selected_procedures H ON D.pet_id=H.pet_id
)
SELECT E.pet_id,O.city
FROM eligible_pets E JOIN owners O ON E.owner_id=O.owner_id;
```
The lecture names Southfield, Kalamazoo, Farmington Hills and Grand Rapids. The practice dataset uses these cities illustratively; their original pet-ID mapping is unknown.

## 13. UNION between CTEs
```sql
WITH dogs AS (SELECT * FROM pets WHERE kind='Dog'),
selected_procedures AS (
 SELECT * FROM procedures_history WHERE procedure_code IN ('1A2','3A4')
)
SELECT pet_id FROM dogs
UNION
SELECT pet_id FROM selected_procedures;
```
UNION returns distinct pet IDs from either set; UNION ALL retains repeats. This is not an intersection or join.

## 14. E-commerce example and schema inspection
The instructor previews customers and orders with TOP 5; SQLite uses LIMIT 5. Without ORDER BY, no meaningful first/top ordering is guaranteed. To retrieve names descending, ORDER BY first_name DESC LIMIT 5 (add ID tie-breaker for stable results).
DESCRIBE and sp_help are engine-specific. SQLite uses PRAGMA table_info(customers), PRAGMA foreign_key_list(orders), and sqlite_schema. SQL Server sp_help is a built-in stored procedure accepting an object name; stored procedure details are deferred. Hive/MySQL DESCRIBE can show column metadata; business descriptions depend on available metadata.
```sql
WITH selected_customers AS (
 SELECT * FROM customers WHERE first_name LIKE 'J%'
), large_orders AS (
 SELECT * FROM orders WHERE total_order_amount>15120
)
SELECT C.customer_id,C.first_name,O.order_id,O.total_order_amount
FROM selected_customers C JOIN large_orders O ON C.customer_id=O.customer_id;
```
The instructor initially uses A%, gets no records, then changes to J% and finds matches. Threshold 15,120 is taken from the final spoken requirement. This retrieves qualifying orders, not a count; to count per customer, group by customer identity and COUNT(order_id). A direct JOIN with WHERE filters also works.

# PART E — SUBQUERIES

## 15. What is a subquery?
A query nested inside another SQL statement. The lecture focuses on FROM subqueries (derived tables). Other forms such as scalar subqueries, IN, EXISTS and correlated subqueries are not taught in depth here.

```sql
SELECT *
FROM (
 SELECT * FROM customers WHERE first_name LIKE 'B%'
) AS C;
```
Parentheses enclose the inner query; alias C identifies the derived table. AS is optional for table aliases in SQLite. SQL Server and MySQL require a derived-table alias regardless of output column count; SQLite permits omission. A scalar subquery is a different usage, not an exemption based on one column.

## 16. Filter an intermediate result
```sql
SELECT *
FROM (
 SELECT * FROM customers WHERE first_name LIKE 'B%'
) C
WHERE C.country='Germany';
```
The inner query filters names; the outer query filters country. The same result can be produced using a CTE or one WHERE clause.

## 17. Nested derived tables
```sql
SELECT *
FROM (
 SELECT *
 FROM (
   SELECT * FROM customers WHERE first_name LIKE 'B%'
 ) C
 WHERE C.country='Germany'
) B;
```
The inner derived table C supplies the intermediate records; B names the outer derived table. This illustrates nesting; extra layers are unnecessary for this simple filter. Intermediate query boundaries are logical, not guaranteed physical execution barriers.

## 18. Subquery column names and ORDER BY
The instructor says CTE and subquery restrictions are similar. For derived tables in SQL Server, give computed columns explicit names and avoid duplicate output names. SQLite may generate names; use aliases for clarity. SQLite allows ORDER BY in derived tables; SQL Server restricts bare ORDER BY with exceptions. Outer ORDER BY is needed for guaranteed output ordering. ORDER BY with LIMIT is useful for selecting top-N rows.

# PART F — FIRST ORDER DATE INTERVIEW QUESTION

## 19. Requirement and grain
Retrieve customer first_name, state and earliest order_date. A student suggests joining narrow subqueries that select only required columns plus customer_id. Earliest means MIN(order_date), assuming sortable ISO dates. Group by customer identity, not only name/state: two customers may share them. The classroom result excludes customers without orders through INNER JOIN.

## 20. Direct JOIN solution
```sql
SELECT C.customer_id,C.first_name,C.state,MIN(O.order_date) AS first_order_date
FROM customers C JOIN orders O ON C.customer_id=O.customer_id
GROUP BY C.customer_id,C.first_name,C.state;
```
Customer ID is included to make identity explicit; omit from SELECT if the requested presentation requires only name/state/date, but retain it in GROUP BY.

## 21. Joining two derived tables (classroom approach)
```sql
SELECT J.customer_id,J.first_name,J.state,MIN(J.order_date) AS first_order_date
FROM (
 SELECT C.customer_id,C.first_name,C.state,O.order_date
 FROM (SELECT customer_id,first_name,state FROM customers) C
 JOIN (SELECT customer_id,order_date FROM orders) O
 ON C.customer_id=O.customer_id
) J
GROUP BY J.customer_id,J.first_name,J.state;
```
Keep the join key even if not part of the desired final presentation. This reconstructs the student's approach; the exact on-screen query is unavailable. The additional wrapper demonstrates nested subqueries and is not essential.

## 22. Pre-aggregate before JOIN (supplementary)
```sql
WITH first_orders AS (
 SELECT customer_id,MIN(order_date) AS first_order_date
 FROM orders GROUP BY customer_id
)
SELECT C.customer_id,C.first_name,C.state,F.first_order_date
FROM customers C JOIN first_orders F ON C.customer_id=F.customer_id;
```
This may reduce join input to one row per purchasing customer, but performance must be measured. Use LEFT JOIN if all customers must be included, with NULL for no order. MIN ignores NULL; all NULL dates yield NULL.

## 23. Optimisation and comparison
Projection means selecting required columns. Filtering reduces qualifying rows; pre-aggregation can reduce grain. The instructor calls narrow derived-table joins fastest; modern optimisers may already prune unused columns and flatten equivalent queries, so no universal speed guarantee. Inspect EXPLAIN QUERY PLAN and benchmark. CTEs often read top-to-bottom and support several references in one statement; derived tables are inline and useful for compact logic. Both can be optimised similarly. Neither syntax guarantees faster execution or persistence.

## 24. Thinking framework
Identify output grain → identify source tables and keys → separate transformation stages → choose CTE or derived table for readability → preserve needed keys → aggregate at intended grain → verify results and query plan.

## 25. Practice and next lecture
Run [Practice.sql](Practice.sql) on a fresh SQLite database. Includes all classroom examples, scope and ordering notes, and supplementary alternatives. The instructor announces question practice for the next class; those questions are not supplied here.

## 26. Active recall and mastery
[Flashcards](Flashcards.md) · [Interactive learning](Flashcards.html) · [Mastery checklist](Mastery-Checklist.md).

## Final revision sheet

| Need | Pattern |
|---|---|
| Named intermediate result | WITH name AS (SELECT ...) |
| Multiple CTEs | WITH a AS (...), b AS (...) |
| Inline result | FROM (SELECT ...) AS x |
| Chain CTEs | Reference earlier CTE in later query |
| Name computed output | SUM(price) AS total_price |
| Join intermediate results | JOIN ... ON relationship_key |
| Combine distinct IDs | UNION |
| Earliest order date | MIN(order_date) GROUP BY customer_id |
| SQLite length | LENGTH(name) |
| SQLite preview | LIMIT 5 |
| Inspect schema | PRAGMA table_info(table_name) |
| Guaranteed final order | Outer ORDER BY |
| Verify performance | EXPLAIN QUERY PLAN and benchmark |

SQLite references: [WITH](https://www.sqlite.org/lang_with.html), [SELECT](https://www.sqlite.org/lang_select.html), [query planner](https://www.sqlite.org/queryplanner.html).

[Back to master index](../README.md)


## Supplement — Advanced subqueries and recursive CTEs

Supplementary interview material; synthetic data, not additional lecture transcript. Prior chapters remain primary for NULLs, joins, date spines and string splitting.

### Scalar and row-value subqueries
Scalar context expects one column; SQLite returns first row or NULL for zero rows, unlike engines that reject multiple rows. Use deterministic ORDER BY and LIMIT or aggregate. Row-value IN compares complete tuples; NULL can cause UNKNOWN. SQLite supports row values from 3.15.

```sql
WITH e(id,d,s) AS (VALUES(1,'IT',90),(2,'IT',60),(3,'IT',75),(4,'HR',50),(5,'HR',70)) SELECT id,d,s,(SELECT AVG(s) FROM e) AS company_avg FROM e WHERE (d,s) IN (SELECT d,MAX(s) FROM e GROUP BY d) ORDER BY id;
```
Expected: IDs 1,5; company average 69.

### Uncorrelated versus correlated
Uncorrelated query does not refer to outer columns. Correlated query depends on outer row through qualified alias; logically evaluated for needed outer rows, optimizer may transform it. Avoid unqualified names that accidentally bind inner or outer scope.

```sql
WITH e(id,d,s) AS (VALUES(1,'IT',90),(2,'IT',60),(3,'IT',75),(4,'HR',50),(5,'HR',70)) SELECT a.id,a.s FROM e a WHERE a.s>(SELECT AVG(b.s) FROM e b WHERE b.d=a.d) ORDER BY a.id;
```
Expected: IDs 1,5.

### Rewrite correlated aggregate
Preaggregate by matching key and join, or use AVG OVER(PARTITION BY). Match NULL policy and population of rows; filtering before window changes denominator. No universal performance winner.

```sql
WITH e(id,d,s) AS (VALUES(1,'IT',90),(2,'IT',60),(3,'IT',75),(4,'HR',50),(5,'HR',70)),g AS (SELECT d,AVG(s) AS av FROM e GROUP BY d) SELECT e.id FROM e JOIN g ON e.d=g.d WHERE e.s>g.av ORDER BY e.id;
```
Expected: IDs 1,5.

### EXISTS and correlated anti-joins
EXISTS tests row presence and avoids right-side fanout, NOT EXISTS tests absence. SELECT 1 conventional; projected NULL still counts as a row. Chapter 5 covers 3VL and Chapter 7 semi/anti joins. Correlation must use all key components.

```sql
WITH c(id) AS (VALUES(1),(2),(3)),o(cid) AS (VALUES(1),(1),(NULL)) SELECT id FROM c WHERE NOT EXISTS(SELECT 1 FROM o WHERE o.cid=c.id) ORDER BY id;
```
Expected: 2,3.

### ANY/SOME and ALL with three-valued logic
SQLite lacks quantified comparison syntax x > ANY(subquery) and x > ALL(subquery). ANY true if any TRUE, false if empty or all FALSE, UNKNOWN otherwise. ALL false if any FALSE, true if empty or all TRUE, UNKNOWN otherwise. In WHERE, ANY can be EXISTS(WHERE x>v). ALL can be NOT EXISTS(WHERE (x>v) IS NOT TRUE), which excludes UNKNOWN too. Full expression equivalence needs CASE; MIN/MAX shortcuts need nonempty, non-NULL values or explicit guards.

```sql
WITH t(v) AS (VALUES(10),(NULL)),x(n) AS (VALUES(5),(20),(NULL)) SELECT n,CASE WHEN EXISTS(SELECT 1 FROM t WHERE n>v) THEN 1 WHEN EXISTS(SELECT 1 FROM t WHERE (n>v) IS NULL) THEN NULL ELSE 0 END AS gt_any,CASE WHEN EXISTS(SELECT 1 FROM t WHERE (n>v) IS FALSE) THEN 0 WHEN EXISTS(SELECT 1 FROM t WHERE (n>v) IS NULL) THEN NULL ELSE 1 END AS gt_all FROM x;
```
Expected: 5: NULL,0; 20:1,NULL; NULL:NULL,NULL.

### Nth distinct value using correlation
Count distinct values strictly above current value. Filter NULL current values. This can return every tied employee at nth distinct level; DENSE_RANK usually clearer. For per-group rank correlate department as well.

```sql
WITH e(id,s) AS (VALUES(1,100),(2,100),(3,90),(4,80),(5,NULL)) SELECT a.id,a.s FROM e a WHERE a.s IS NOT NULL AND (SELECT COUNT(DISTINCT b.s) FROM e b WHERE b.s>a.s)=1;
```
Expected: ID 3,90.

### Recursive CTE fundamentals
WITH RECURSIVE uses anchor, UNION ALL recursive member and termination. SQLite conceptual queue processes generated rows; not a guarantee of final presentation order. Recursive member cannot use aggregate or window functions and must reference recursive table once in top-level FROM per recursive SELECT. UNION removes duplicate complete rows, UNION ALL preserves. Guard bounds and use outer ORDER BY.

```sql
WITH RECURSIVE seq(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM seq WHERE n<5) SELECT n FROM seq ORDER BY n;
```
Expected: 1,2,3,4,5.

### Parameterized number series
Anchor guard handles inverted bounds. Positive step must be nonzero; ensure next value remains within bound, not just current value. Use explicit maximum sensible size and avoid overflow in real workloads.

```sql
WITH RECURSIVE bounds(lo,hi,step) AS (VALUES(2,9,3)),seq(n) AS (SELECT lo FROM bounds WHERE step>0 AND lo<=hi UNION ALL SELECT n+step FROM seq CROSS JOIN bounds WHERE n+step<=hi) SELECT n FROM seq ORDER BY n;
```
Expected: 2,5,8.

### Hierarchy depth and ancestor paths
Chapter 16 covers root-to-child traversal. To find ancestors start at employee, repeatedly match manager ID, guard visited path and depth. Integer IDs delimit with slash to avoid partial matches. Orphans and cycles need explicit detection; depth guard can truncate.

```sql
WITH RECURSIVE e(id,manager) AS (VALUES(1,NULL),(2,1),(3,2)),a(id,manager,depth,path) AS (SELECT id,manager,0,PRINTF('/%d/',id) FROM e WHERE id=3 UNION ALL SELECT e.id,e.manager,a.depth+1,a.path||e.id||'/' FROM a JOIN e ON e.id=a.manager WHERE INSTR(a.path,PRINTF('/%d/',e.id))=0 AND a.depth<100) SELECT id,depth FROM a ORDER BY depth;
```
Expected: 3:0,2:1,1:2.

### Graph reachability and cycle handling
UNION over node-only recursive state deduplicates visited nodes and terminates finite cyclic graph traversal. Adding depth/path makes rows distinct and can defeat this guard; use explicit path guard/bound for enumerating paths. Different paths to same node are distinct when path enumeration requested.

```sql
WITH RECURSIVE edges(a,b) AS (VALUES(1,2),(2,3),(3,1),(2,4)),reach(node) AS (SELECT 1 UNION SELECT e.b FROM reach r JOIN edges e ON e.a=r.node) SELECT node FROM reach ORDER BY node;
```
Expected: 1,2,3,4.

### Recursive state calculations
Carry computed state to next row, e.g. factorial; guard integer range (20! fits signed 64-bit, 21! does not). Prefer built-in aggregates for ordinary sums; recursion useful for genuine state dependencies. Date spine and string splitting are in Chapters 15 and 6.

```sql
WITH RECURSIVE f(n,fact) AS (SELECT 0,1 UNION ALL SELECT n+1,fact*(n+1) FROM f WHERE n<5) SELECT * FROM f ORDER BY n;
```
Expected: 0:1,1:1,2:2,3:6,4:24,5:120.

### Logical SQL execution order
Conceptual order FROM/JOIN ON and outer extension, WHERE, GROUP BY/aggregates, HAVING, window evaluation on surviving grouped or detail rows, SELECT projection, DISTINCT, ORDER BY, LIMIT/OFFSET. Physical optimizer order may differ. SQLite permits some aliases in WHERE/ON as nonstandard extension; avoid and use CTE. Window functions only SELECT/ORDER BY; filter in outer query. GROUP BY aliases dialect-specific. Aggregate FILTER applies to aggregate inputs, not entire WHERE.

```sql
WITH e(d,s) AS (VALUES('IT',90),('IT',60),('HR',50),('HR',70),('HR',NULL)),g AS (SELECT d,SUM(s) AS total FROM e WHERE s IS NOT NULL GROUP BY d HAVING SUM(s)>100),r AS (SELECT *,DENSE_RANK() OVER(ORDER BY total DESC) AS rn FROM g) SELECT d,total FROM r WHERE rn=1;
```
Expected: IT,150.

### Subquery in SELECT versus JOIN
Scalar correlated aggregate preserves outer rows; COUNT returns zero on no matches while SUM returns NULL. LEFT JOIN preaggregated COUNT needs COALESCE to preserve equivalence. Scalar subquery can choose latest record with stable order; as-of matching Chapter 16.

```sql
WITH c(id) AS (VALUES(1),(2)),o(cid,amount) AS (VALUES(1,10),(1,20)) SELECT id,(SELECT COUNT(*) FROM o WHERE cid=c.id) AS n,(SELECT SUM(amount) FROM o WHERE cid=c.id) AS total FROM c ORDER BY id;
```
Expected: 1:2,30; 2:0,NULL.

### Relational division and nested correlation
Double NOT EXISTS expresses every required match. Empty requirements qualify all entities unless policy excludes them. See Chapter 16 for full worked example; qualify aliases at each scope.

```sql
WITH c(id) AS (VALUES(1),(2)),req(p) AS (VALUES('A'),('B')),buy(id,p) AS (VALUES(1,'A'),(1,'B'),(2,'A')) SELECT c.id FROM c WHERE NOT EXISTS(SELECT 1 FROM req r WHERE NOT EXISTS(SELECT 1 FROM buy b WHERE b.id=c.id AND b.p=r.p));
```
Expected: 1.
