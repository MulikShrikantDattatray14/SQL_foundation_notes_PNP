# SQL Mastery — Chapter 7: JOINs and Interview Problem-Solving

**Level:** Beginner to intermediate  
**Dialect:** SQLite  
**Source:** PNP Lecture 7 transcript  
**Objective:** Solve five classroom JOIN questions, understand cardinality, grouping grain, multi-table relationships and date filters.

The lecture assumes prior familiarity with JOIN types. The original e-commerce files and on-screen SQL are not supplied. Examples use an explicitly synthetic schema and dataset; classroom result counts are reported only as instructor statements, not reproduced results.

# PART A — FOUNDATIONS

## 1. What is a JOIN?

JOIN combines related rows using a matching condition. Customers contain customer details; orders contain transactions. A customer may place zero, one or many orders. Use the customer ID relationship rather than name matching.

## 2. JOIN types

| Type | Preserves |
|---|---|
| INNER JOIN | Matching row pairs |
| LEFT JOIN | All left rows, with NULL right columns for unmatched rows |
| RIGHT JOIN | All right rows, with NULL left columns for unmatched rows |
| FULL OUTER JOIN | Matching pairs plus unmatched rows on both sides |
| CROSS JOIN | Cartesian combinations without a matching restriction |

SQLite supports RIGHT and FULL OUTER JOIN from 3.39.0. Older versions can reverse RIGHT JOIN into LEFT JOIN; FULL can be emulated using LEFT JOIN UNION ALL a reversed LEFT JOIN filtered to unmatched rows. The lecture assumes these concepts rather than teaching all implementations.

## 3. Aliases and ON

```sql
SELECT C.customer_id, C.first_name, O.order_id
FROM customers C
JOIN orders O ON C.customer_id = O.customer_id;
```
Qualify shared column names to avoid ambiguity. JOIN normally means INNER JOIN. The instructor recommends writing FROM, JOIN and ON first, then identifying output columns and calculations. This is a query-writing strategy, not a requirement to type clauses out of syntax order.

SQL Server string concatenation using + is not SQLite string concatenation. Use C.first_name || ' ' || C.last_name AS full_name (or CONCAT on SQLite 3.44+). NULL may propagate through ||; handle missing names explicitly if necessary.

## 4. Cardinality and repeated rows

| Customer ID | Name |
|---:|---|
| 1 | Abhimanyu |
| 2 | Mulik Shrikant |
| 3 | Rahul |
| 4 | Priya |

Independent four-customer illustration (not the full six-customer Practice.sql fixture). Customer 2 uses first_name = 'Mulik Shrikant' and last_name = 'Dattatray' in the full fixture. Illustrative introductory orders: 101 and 102 for customer 1, 103 for customer 3, 104 for customer 4. INNER JOIN yields four rows; LEFT JOIN yields five including Mulik Shrikant with NULL order columns. Two rows for customer 1 represent different orders. The instructor informally calls this a cross join; technically it is one-to-many expansion, not an unrestricted CROSS JOIN.

DISTINCT removes duplicate combinations of selected expressions, not duplicates of only the first selected column. SELECT DISTINCT C.customer_id,C.first_name returns one combination per matching customer in a unique-customer schema; adding O.order_id retains separate transactions. Identify the intended grain before removing duplicates.

> **Quick revision:** One-to-many JOINs can increase row count legitimately. Never assume repeated customer IDs are erroneous.

# PART B — TWO-TABLE QUESTIONS

## 5. Q1 — Customers who never ordered

```sql
SELECT C.customer_id,C.first_name
FROM customers C
LEFT JOIN orders O ON C.customer_id=O.customer_id
WHERE O.order_id IS NULL;
```

The lecture checks O.customer_id IS NULL; it is also valid for this equality join. Checking a non-null order primary key is a clear general pattern. LEFT JOIN retains the customer without orders, then WHERE isolates unmatched rows. The introductory example returns Mulik Shrikant (2). INNER JOIN cannot preserve unmatched customers. FULL OUTER JOIN can solve this with additional side checks, but LEFT JOIN is simpler. The instructor reports two unmatched IDs in the classroom dataset; their exact IDs are not reliably transcribed. Names are not unique identifiers. DISTINCT is unnecessary for the unmatched rows when customers have a unique ID.

Supplementary alternative:
```sql
SELECT C.customer_id,C.first_name FROM customers C
WHERE NOT EXISTS (SELECT 1 FROM orders O WHERE O.customer_id=C.customer_id);
```

## 6. Q2 — Top 10 customers by purchases

```sql
SELECT C.customer_id,C.first_name,COUNT(O.order_id) AS number_of_purchases
FROM customers C JOIN orders O ON C.customer_id=O.customer_id
GROUP BY C.customer_id,C.first_name
ORDER BY number_of_purchases DESC,C.customer_id
LIMIT 10;
```
Use INNER JOIN because the question concerns purchasers. GROUP BY identity and displayed name; count orders; sort descending; limit. SQL Server uses TOP 10; SQLite LIMIT 10 at end. The secondary ID sort is an additional deterministic tie-breaker. LIMIT returns at most ten rows; it does not include all ties at the cutoff. If top means spending rather than frequency, use SUM of an order-level amount instead. The introductory dataset yields customer 1 with two, then customers 3 and 4 with one each.

# PART C — MULTIPLE TABLES

## 7. Inspect the schema before joining

The instructor previews seven tables using SELECT TOP 1 * in SQL Server. SQLite:
```sql
SELECT * FROM customers LIMIT 1;
SELECT * FROM orders LIMIT 1;
SELECT * FROM orderdetails LIMIT 1;
SELECT * FROM products LIMIT 1;
SELECT * FROM category LIMIT 1;
SELECT * FROM payments LIMIT 1;
SELECT * FROM shippers LIMIT 1;
SELECT * FROM suppliers LIMIT 1;
```
Suppliers is introduced for Q4, bringing the total to eight. The classroom table orderdetails has no underscore. Actual complete schemas are not visible; inspect PRAGMA table_info(table_name), PRAGMA foreign_key_list(table_name) and sqlite_schema. The first ID column can be a useful clue but is not proof of a table's identity or primary key. The following is a reconstructed practice schema, not the original dataset.

## 8. Relationship map and join path

```mermaid
erDiagram
 CUSTOMERS ||--o{ ORDERS : places
 ORDERS ||--o{ ORDERDETAILS : contains
 PRODUCTS ||--o{ ORDERDETAILS : appears_in
 SUPPLIERS ||--o{ PRODUCTS : supplies
 CATEGORY ||--o{ PRODUCTS : classifies
 PAYMENTS ||--o{ ORDERS : method
 SHIPPERS ||--o{ ORDERS : ships
```

| Table | Practice grain | Key / reference |
|---|---|---|
| customers | Customer | customer_id PK |
| orders | Order | order_id PK, customer_id FK |
| orderdetails | Order line | order_detail_id PK, order_id, product_id |
| products | Product | product_id PK, supplier_id, category_id, brand |
| suppliers | Supplier | supplier_id PK, country |
| category | Category | category_id PK |
| payments | Payment method | payment_id PK |
| shippers | Shipper | shipper_id PK |

An order can contain several products. Orderdetails is the bridge. In the synthetic model supplier is reached via products; verify the real schema instead of assuming a direct orderdetails-to-supplier link.

## 9. Q3 — Top 10 brands purchased in February 2021

The instructor demonstrates customers → orders → orderdetails → products. Customer details are unnecessary for this particular question if valid foreign keys are assumed, so three tables suffice.

```sql
SELECT P.brand,COUNT(*) AS number_of_purchases
FROM orders O
JOIN orderdetails OD ON O.order_id=OD.order_id
JOIN products P ON OD.product_id=P.product_id
WHERE O.order_date >= '2021-02-01'
  AND O.order_date < '2021-03-01'
GROUP BY P.brand
ORDER BY number_of_purchases DESC,P.brand
LIMIT 10;
```

SQL Server original uses MONTH(order_date)=2 AND YEAR(order_date)=2021; SQLite equivalent STRFTIME('%m',O.order_date)='02' AND STRFTIME('%Y',O.order_date)='2021'. A half-open date range is often more index-friendly and includes timestamps throughout February if stored in consistent ISO text. Date assumptions must be checked.

The instructor counts product ID occurrences (also mentions category ID). This measures matching order lines, not necessarily quantities or distinct orders. COUNT(category_id) can omit rows when category is NULL and is not the preferred measure here.

| Meaning of most purchased | Expression |
|---|---|
| Number of matching order lines | COUNT(*) |
| Number of units | SUM(OD.quantity) |
| Orders containing brand | COUNT(DISTINCT O.order_id) |

Use the business definition. Four-table version adds JOIN customers C ON C.customer_id=O.customer_id when customer attributes are needed or customer existence is a requirement. Two-table products/orderdetails is insufficient for February filtering unless date is available there. Instructor mentions possible fewer tables; actual schema determines validity.

## 10. Adding product name changes the grain

```sql
SELECT P.brand,P.product_name,COUNT(*) AS number_of_purchases
FROM orders O
JOIN orderdetails OD ON O.order_id=OD.order_id
JOIN products P ON OD.product_id=P.product_id
WHERE O.order_date >= '2021-02-01' AND O.order_date < '2021-03-01'
GROUP BY P.brand,P.product_name
ORDER BY number_of_purchases DESC,P.brand,P.product_name LIMIT 10;
```
One row per brand becomes one row per brand-product combination. Top ten products within brand combinations is not the same as top ten brands. Removing date filter changes analysis to all available dates; comparisons must keep period fixed. Instructor mentions brands BB Home, BB Royal and Fresho among classroom results, plus products with two purchases; exact rankings cannot be verified without the original dataset.

# PART D — SUPPLIERS, CARDINALITY AND OPTIMISATION

## 11. Q4 — Orders fulfilled by suppliers residing in the customer's country

The intended question is interpreted as orders involving a supplier whose country equals the customer's country. Classroom discussion begins with an incorrect suggestion to join customers and suppliers directly by country, then joins through the purchase relationship. The precise on-screen join path is unavailable. In our model the path is customers → orders → orderdetails → products → suppliers (five tables).

```sql
SELECT S.supplier_id,S.country,COUNT(DISTINCT O.order_id) AS associated_orders
FROM customers C
JOIN orders O ON C.customer_id=O.customer_id
JOIN orderdetails OD ON O.order_id=OD.order_id
JOIN products P ON OD.product_id=P.product_id
JOIN suppliers S ON P.supplier_id=S.supplier_id
WHERE C.country=S.country
GROUP BY S.supplier_id,S.country
ORDER BY associated_orders DESC,S.supplier_id;
```

This counts distinct orders per supplier-country group, not individual product lines. If supplier is directly stored in orderdetails in a different schema, products may not be required. If fulfillment status is required, a verified fulfillment status field must also be filtered; supplier association alone does not establish delivery completion. The lecture does not provide such a field. A mixed-country order may qualify for one supplier and not another; an order may count for more than one supplier. For a global count of qualifying orders, use COUNT(DISTINCT O.order_id) without supplier grouping. The classroom reports India supplier 5 with 384 and supplier 4 with 344 orders; those are unverified classroom figures.

## 12. Why not JOIN on country alone?

If 3 US customers match 2 US suppliers by country alone, 3 × 2 = 6 pairs arise, even if only one actual commercial relationship exists. A country predicate checks an attribute, not which supplier supplied the purchased product. Join on entity keys first and filter matching countries afterwards. Such multiplication is a many-to-many match on a non-unique key, not necessarily an unrestricted CROSS JOIN.

## 13. DISTINCT and GROUP BY

GROUP BY supplier_id already yields one row per supplier ID. SELECT DISTINCT supplier_id together with aggregate result is usually redundant in this case. COUNT(DISTINCT order_id) is different: it deduplicates input order IDs within each group and is necessary if multiple order lines represent the same supplier-order pair.

The instructor advises avoiding unnecessary DISTINCT on huge datasets. It can require sorting or temporary structures; performance depends on plan, indexes and data. Do not omit a necessary distinct count merely for speed. Correct the join path, check grain, filter early where semantically safe, select needed columns and inspect EXPLAIN QUERY PLAN. Index foreign-key join columns and date columns when suitable. These are supplementary optimisation practices, not measured classroom benchmarks.

## 14. WHERE vs SELECT for same-country conditions

WHERE C.country=S.country filters joined records before grouping. A scalar expression in SELECT normally produces a value rather than removing input rows. A SELECT subquery may be legal, but is not a direct substitute for WHERE filtering. Subqueries were not yet taught in depth. An INNER JOIN may place this condition in ON with equivalent results; outer joins require care. NULL country comparisons are unknown and do not qualify.

# PART E — CHOOSING JOIN TYPES IN A CHAIN

## 15. Fulfillment example

The instructor describes order details and a fulfillment table sharing a sales order number. If all order details must be preserved even when fulfillment type (ship-to-home, pickup, store pickup, etc.) is missing, use LEFT JOIN.
```sql
SELECT D.order_detail_id,D.order_id,F.fulfillment_type
FROM orderdetails D LEFT JOIN fulfillment F ON D.order_id=F.order_id;
```
INNER JOIN excludes order details lacking fulfillment. Choose based on business requirements, not a blanket preference for LEFT JOIN. RIGHT JOIN preserves the right input; swapping sides can express it with LEFT JOIN.

## 16. What is the left side of the second JOIN?

```sql
SELECT C.customer_id,O.order_id,OD.order_detail_id
FROM customers C
JOIN orders O ON C.customer_id=O.customer_id
LEFT JOIN orderdetails OD ON O.order_id=OD.order_id;
```
Conceptually the entire preceding customer-order result is the left input for the next LEFT JOIN (ordinary unparenthesized chain). The first INNER JOIN has already removed customers without orders. A later LEFT JOIN cannot restore them.

```sql
SELECT C.customer_id,O.order_id,OD.order_detail_id
FROM customers C
LEFT JOIN orders O ON C.customer_id=O.customer_id
LEFT JOIN orderdetails OD ON O.order_id=OD.order_id;
```
This preserves customers even with no order, and orders even with no line. Physical execution may be optimised by the engine.

## 17. ON vs WHERE with LEFT JOIN (supplementary)

To keep every customer while attaching only February orders:
```sql
SELECT C.customer_id,O.order_id FROM customers C
LEFT JOIN orders O ON C.customer_id=O.customer_id
 AND O.order_date >= '2021-02-01' AND O.order_date < '2021-03-01';
```
Moving the date filter into WHERE rejects NULL-extended rows and removes customers without qualifying orders. Choose predicate placement based on whether unmatched rows must survive. When counting orders in LEFT JOIN use COUNT(O.order_id), not COUNT(*), to return zero for a customer without matches.

# PART F — JOIN, GROUP BY, HAVING AND DATES

## 18. Q5 — Customers who ordered exactly once in May–October 2021

Leadership wants to target infrequent purchasers with retention offers. The instructor fixes the six calendar months May through October 2021.
```sql
SELECT C.customer_id,C.first_name,COUNT(O.order_id) AS order_count
FROM customers C JOIN orders O ON C.customer_id=O.customer_id
WHERE O.order_date >= '2021-05-01' AND O.order_date < '2021-11-01'
GROUP BY C.customer_id,C.first_name
HAVING COUNT(O.order_id)=1
ORDER BY C.customer_id;
```
WHERE chooses orders in the date window; GROUP BY creates customer groups; HAVING keeps exactly one order. COUNT >= 1 is not correct for exactly once. Customers may have orders outside this window; that does not disqualify them. The instructor reports customer 38 among eligible IDs; the original result is unavailable.

## 19. WHERE vs HAVING

| WHERE | HAVING |
|---|---|
| Filters input rows | Filters groups |
| Date and country conditions | Aggregate count = 1 |
| Before grouping logically | After grouping logically |

Simplified logical sequence: FROM/JOIN/ON → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT. This is conceptual, not the physical query plan. SQL Server TOP and SQLite LIMIT are dialect differences.

## 20. Dynamic six-month window relative to dataset

The instructor attempts DATEADD(month,-6,(SELECT MAX(order_date) FROM orders)) in SQL Server but encounters a type mismatch (described as tinyint). No working classroom query is shown. SQLite version for ISO date strings:
```sql
WITH bounds AS (
 SELECT DATE(MAX(order_date)) AS end_date FROM orders
)
SELECT C.customer_id,COUNT(O.order_id) AS order_count
FROM customers C JOIN orders O ON C.customer_id=O.customer_id
CROSS JOIN bounds B
WHERE O.order_date >= DATE(B.end_date,'-6 months','+1 day')
 AND O.order_date < DATE(B.end_date,'+1 day')
GROUP BY C.customer_id
HAVING COUNT(O.order_id)=1;
```
This defines the rolling interval as strictly after the six-month-back calendar date and through the maximum date, including that entire day. Use DATE(O.order_date) comparisons if mixed date/timestamp formats need normalisation; preferably store validated uniform ISO timestamps. For a timestamp-precise rolling window, use DATETIME and explicit endpoint policy. Month-end shifts can be ambiguous; SQLite's default month shifting can roll into the following month. Verify month-end policy, using supported floor modifier where appropriate. Fixed six calendar months is not necessarily the same as rolling six months. Empty source gives NULL max date. No need to join customers if only valid customer IDs are required and referential integrity is assured.

Current-date version uses DATE('now','-6 months') and DATE('now'); this anchors to today (UTC by default), not the last available order. Historical datasets may have no recent orders. If date fields are integers or malformed text, inspect TYPEOF, samples and format, then parse according to the actual encoding. Blind CAST AS DATE is not a reliable SQLite date conversion. The one-row bounds CROSS JOIN is intentional and does not multiply rows beyond one bound per order.

# PART G — PRACTICE AND REVISION

## 21. Thinking approach

```mermaid
flowchart TD
 A[Identify requested output grain] --> B[Find tables containing required fields]
 B --> C[Trace PK/FK join path]
 C --> D[Choose which rows must survive]
 D --> E[Write FROM and JOIN conditions]
 E --> F[Apply row filters]
 F --> G[Aggregate at intended grain]
 G --> H[Apply HAVING, sorting and limit]
 H --> I[Verify row counts and edge cases]
```

Ask whether the metric is orders, lines, units or unique people. Test joins one at a time and check for row expansion. Do not join unnecessary tables. The instructor encourages attempting problems independently and reviewing the recordings; an assignment is announced, but not supplied.

## 22. Practice exercises

Run [Practice.sql](Practice.sql) on a fresh database. Synthetic data includes customers with no orders, repeated names, repeated supplier/order lines, same-country and cross-country suppliers, missing fulfillment and date-boundary records. Includes solutions for all five questions and supplementary variations. Try before reading solutions.

## 23. Active recall

[Flashcards](Flashcards.md) · [Interactive flashcards and JOIN playground](Flashcards.html) (download and open locally).

## 24. Mastery checklist

[Checklist](Mastery-Checklist.md) · [Interactive checklist](Flashcards.html#mastery).

## Final revision sheet

| Requirement | Pattern |
|---|---|
| Matching rows | INNER JOIN |
| Preserve customers | LEFT JOIN |
| Never ordered | LEFT JOIN + WHERE right primary key IS NULL |
| Top N | GROUP BY + COUNT + ORDER BY DESC + LIMIT |
| Multi-table purchase path | customers → orders → orderdetails → products |
| Same-country suppliers | Trace supplier key then WHERE customer.country=supplier.country |
| Count orders after line JOIN | COUNT(DISTINCT order_id) when required |
| Exactly one order | HAVING COUNT(order_id)=1 |
| February 2021 | >= '2021-02-01' AND < '2021-03-01' |
| Six calendar months | Explicit start and exclusive next-month boundary |
| Dynamic historical period | MAX(order_date) plus DATE modifier |

[Back to master index](../README.md)


## Supplement — Advanced JOIN interview patterns

Synthetic interview preparation; existing lecture notes preserved.

### Self joins
Use separate aliases for roles of the same table. LEFT JOIN preserves employees without managers. For unordered pairs use a.id<b.id to avoid self and mirrored pairs.

```sql
WITH e(id,name,manager,salary) AS (VALUES(1,'Amit',NULL,150000),(2,'Rahul',1,90000),(3,'Priya',1,100000),(4,'Neha',2,60000),(5,'Karan',2,95000)) SELECT a.name,b.name FROM e a JOIN e b ON a.manager=b.id WHERE a.salary>b.salary;
```
Expected: one row (Karan, Rahul), where Karan is the employee and Rahul is his manager; only Karan earns more than his manager.

### Unique pairs and market basket
Deduplicate order-product grain before self joining on order_id and product_id inequality. Count distinct shared orders, not raw line pairs.

```sql
WITH lines(o,p) AS (VALUES(1,'A'),(1,'A'),(1,'B'),(2,'A'),(2,'B'),(2,'C')),d AS (SELECT DISTINCT o,p FROM lines) SELECT a.p,b.p,COUNT(*) FROM d a JOIN d b ON a.o=b.o AND a.p<b.p GROUP BY a.p,b.p ORDER BY a.p,b.p;
```
Expected: A B 2; A C 1; B C 1.

### Semi join
EXISTS returns each qualifying left input row once, regardless of right multiplicity. It does not deduplicate the left table. SQLite has no SEMI JOIN keyword.

```sql
WITH c(id) AS (VALUES(1),(2),(3)),o(cid) AS (VALUES(1),(1),(3),(NULL)) SELECT id FROM c WHERE EXISTS(SELECT 1 FROM o WHERE cid=c.id) ORDER BY id;
```
Expected: 1,3.

### Anti join
NOT EXISTS tests absence. LEFT JOIN plus non-NULL matched identifier IS NULL is equivalent for matching semantics. NOT IN nullable trap covered in Chapter 5. Restrict qualifying right rows inside ON/subquery.

```sql
WITH c(id) AS (VALUES(1),(2),(3)),o(cid,status) AS (VALUES(1,'paid'),(2,'pending'),(NULL,'paid')) SELECT id FROM c WHERE NOT EXISTS(SELECT 1 FROM o WHERE cid=c.id AND status='paid') ORDER BY id;
```
Expected: 2,3.

### Non-equi range join
Join by inequalities rather than only equality. Use disjoint half-open bands [low,high), and explicit NULL upper bound for open-ended band. LEFT JOIN exposes uncovered values; overlaps cause multiple matches.

```sql
WITH p(id,price) AS (VALUES(1,99),(2,100),(3,500),(4,NULL)),b(label,lo,hi) AS (VALUES('low',0,100),('mid',100,500),('high',500,NULL)) SELECT p.id,b.label FROM p LEFT JOIN b ON p.price>=b.lo AND (p.price<b.hi OR b.hi IS NULL) ORDER BY p.id;
```
Expected: low,mid,high,NULL.

### Temporal joins
Match business key and validity range: event >= valid_from AND (event < valid_to OR valid_to IS NULL). Assumes normalized timestamps and nonoverlapping valid ranges. As-of latest effective version, interval overlap, merging and concurrency are already in Chapter 16.

```sql
WITH e(id,k,ts) AS (VALUES(1,'A','2026-01-01'),(2,'A','2026-02-01'),(3,'B','2026-02-01')),h(k,v,start,end) AS (VALUES('A','old','2026-01-01','2026-02-01'),('A','new','2026-02-01',NULL)) SELECT e.id,h.v FROM e LEFT JOIN h ON e.k=h.k AND e.ts>=h.start AND (e.ts<h.end OR h.end IS NULL) ORDER BY e.id;
```
Expected: old,new,NULL.

### Nearest match
Join candidate observations, rank absolute distance per left ID, resolve ties with deterministic business rule. For nearest time use JULIANDAY or integer epoch at appropriate precision; filter candidates if tolerance required. LEFT JOIN preserves no candidates.

```sql
WITH a(id,x) AS (VALUES(1,10),(2,20)),b(id,x) AS (VALUES(1,8),(2,12),(3,21)),r AS (SELECT a.id AS aid,b.id AS bid,ROW_NUMBER() OVER(PARTITION BY a.id ORDER BY ABS(a.x-b.x),b.id) AS rn FROM a LEFT JOIN b ON ABS(a.x-b.x)<=3) SELECT aid,bid FROM r WHERE rn=1 ORDER BY aid;
```
Expected: (1,1),(2,3).
