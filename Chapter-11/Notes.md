# SQL Mastery — Chapter 11: Set Operators

**Level:** Beginner to interview-ready fundamentals  
**Dialect:** SQLite  
**Source:** PNP Lecture 11 transcript  
**Objective:** Combine and compare SELECT results; understand positional alignment, duplicate handling, type conversion and shipment-status history.

The original pets/owners data and screen queries are unavailable. Practice data is illustrative; classroom counts are reported as such. The transcript has contradictory spoken examples, corrected explicitly below.

# PART A — Foundations

## 1. Why set operators?
Combine or compare rows returned by two or more SELECT queries. The instructor illustrates five rows plus four rows with an overlapping Mulik Shrikant Dattatray record. UNION ALL retains nine; UNION returns eight if exactly one duplicate occurrence exists. Source tables remain unchanged.

## 2. JOIN versus set operations
JOIN connects related row pairs using a predicate (and may operate on CTEs or derived tables too). Set operators align result columns by position and combine or compare rows vertically. JOIN can multiply matches; set operations need equal projection counts and do not use ON.

## 3. Four operations
| Operator | Result |
|---|---|
| UNION | Distinct rows from either input |
| UNION ALL | Every input row, duplicates included |
| INTERSECT | Distinct rows present in both |
| EXCEPT | Distinct rows in left input absent from right |

MINUS is a dialect-specific alternative name for set difference. SQLite uses EXCEPT.

# PART B — Rules and conversion

## 4. Equal column count
Both SELECTs must return the same number of columns. Two versus three columns is an error. Add a meaningful NULL placeholder if a field is missing, or project only the required fields. SELECT * is fragile when schemas differ.

## 5. Positional types and semantics
The first column aligns with the first, second with second. SQL Server requires compatible types and may attempt implicit conversion based on precedence; SQLite permits mixed storage types. Example:
```sql
SELECT 25 AS value UNION ALL SELECT 'Mumbai';
```
This runs in SQLite but mixes incompatible meanings. Matching names are not required; corresponding meanings and explicit types are recommended for engineering pipelines. Filters, JOINs, GROUP BY and HAVING need not be identical across branches.

## 6. Output names
```sql
SELECT name,kind,age FROM pets
UNION ALL
SELECT name,city,zip_code FROM owners;
```
The leftmost names (name,kind,age) label the entire result. An owner ZIP of 49503 can appear under age; it is still a ZIP, not a calculated age. An alias in the first SELECT changes the output label, not its meaning. The instructor demonstrates this deliberately mismatched schema.

## 7. CAST
```sql
SELECT CAST(1 AS TEXT),CAST('1' AS INTEGER);
SELECT TYPEOF(CAST(1 AS TEXT)),TYPEOF(CAST('1' AS INTEGER));
SELECT CAST('ABC' AS INTEGER);
```
SQLite returns zero for the last expression; this is not valid numeric data. SQL Server generally errors on such conversion. SQLite CAST can parse leading numeric prefixes, so validation is necessary. CAST(pet_id AS TEXT) and CAST(owner_id AS TEXT) make representations consistent, not entity identities. Add entity_type when combining heterogeneous IDs intentionally.

# PART C — Operators

## 8. UNION
```sql
SELECT name FROM pets UNION SELECT name FROM owners;
```
Eliminates duplicate full projected rows, including duplicates within either branch. It does not delete source records. For five plus four rows with exactly one duplicate occurrence: eight.

## 9. UNION ALL
```sql
SELECT name FROM pets UNION ALL SELECT name FROM owners;
```
Retains all occurrences; output count equals sum of branch counts. Usually avoids duplicate-elimination work. Prefer when appending events and retaining multiplicity is required; benchmark equivalent requirements.

## 10. INTERSECT
Classroom A=1,2,3,4; B=2,3,4,5; result 2,3,4.
```sql
SELECT id FROM set_a INTERSECT SELECT id FROM set_b;
```
Ordinary SQLite INTERSECT returns distinct common rows. Unlike INNER JOIN it does not multiply matching occurrences or attach extra columns.

## 11. EXCEPT
Classroom A=1,2,3; B=1,2; result 3. Later spoken A=1,2,3 and B=1,3 implies 2, not the spoken 4.
```sql
SELECT id FROM set_a EXCEPT SELECT id FROM set_b;
```
Direction matters. EXCEPT removes all left occurrences of a row found on the right and returns distinct remaining rows. No source deletion.

## 12. Comparison with duplicates
A=1,2,2,3,4; B=2,3,3,4,5. UNION=1,2,3,4,5 (5); UNION ALL=10 rows; INTERSECT=2,3,4 (3); EXCEPT=1 (1). Output ordering is not guaranteed without ORDER BY.

# PART D — Classroom demonstrations

## 13. Full-row duplicate comparison
Student asks whether two Mulik Shrikant Dattatray rows on one side and one on the other become one or two. UNION returns one if every projected value matches. If name matches but class/age differs, both rows remain. This is similar to comparing a composite tuple, not a declared composite primary key. Example (Mulik Shrikant Dattatray,Dog,9) and (Mulik Shrikant Dattatray,Dog,8) are different. UNION is not a universal business-key deduplication technique; choose the correct grain, and use appropriate ranking or aggregation for business duplicates.

## 14. Pet and owner IDs and empty result
Classroom selects pet_id for age >8 and a B-name condition and owner_id for city Grand Rapids. The transcript alternates between a leading and trailing B wildcard; use B% (starts with B) for the reconstructed example, and show %B (ends with B) separately.
```sql
SELECT pet_id FROM pets WHERE age>8 AND name LIKE 'B%'
UNION ALL
SELECT owner_id FROM owners WHERE city='Grand Rapids';
```
Instructor says first branch returned no rows, so only owner IDs appeared; removing filters exposed a SQL Server conversion error. Actual types and error text are unavailable. An empty branch does not universally exempt type compatibility in SQL Server, and SQLite does not require equal storage types. In a synthetic example, text pet IDs and integer owner IDs can coexist in SQLite. CAST explicitly if a shared representation is required.

## 15. Name UNION versus UNION ALL
```sql
SELECT name FROM pets
UNION
SELECT name FROM owners WHERE city='Grand Rapids';
```
Classroom reports UNION 54 rows versus UNION ALL 110 rows; original data not supplied. Difference is 56 duplicate occurrences removed (not necessarily 56 distinct duplicate names). Mulik Shrikant Dattatray appears once in UNION. Synthetic practice yields its own counts.

## 16. GROUP BY and HAVING inside a branch
```sql
SELECT name FROM pets GROUP BY name HAVING COUNT(name)>2
UNION
SELECT name FROM owners WHERE city='Grand Rapids';
```
Different filtering/grouping logic is allowed. COUNT(name) ignores NULL. When selecting name,kind,age with GROUP BY, SQL Server requires nonaggregated expressions in GROUP BY; SQLite permits bare columns but their values may be arbitrary. Use GROUP BY name,kind,age if counting those tuples, or group names first and join/filter to recover detail rows if counting by name. These are different requirements.

## 17. Multiple projected columns
```sql
SELECT name,kind,age FROM pets
UNION
SELECT name,city,zip_code FROM owners WHERE city='Grand Rapids';
```
ZIP values appear in the age position. Distinctness considers the entire three-column tuple. Repeated names in output do not prove UNION failed. Do not treat these heterogeneous fields as the same business attribute.

## 18. Chaining three or more SELECTs
```sql
SELECT name FROM pets WHERE age>8
UNION
SELECT name FROM owners WHERE city='Grand Rapids'
UNION
SELECT name FROM pets WHERE kind='Dog';
```
SQLite groups compound operators left-to-right, even when mixing UNION, INTERSECT and EXCEPT. Other engines may prioritise INTERSECT. Use named CTEs or derived tables to make intended grouping explicit. SQLite requires equal column counts for every branch; the transcript's third projection is garbled, so the example uses consistent columns. For global sorting or limiting, put ORDER BY/LIMIT at the end; use a CTE or derived table for a branch-local top-N.

## 19. Empty INTERSECT and heterogeneous tuples
If an input is empty, INTERSECT is empty. If earlier UNION combines pet and owner tuples, a later INTERSECT can retain only full tuples found in the other result. A shared name alone is insufficient. Instructor investigates an empty first SELECT and mismatched ZIP versus age. Check each branch separately before combining.

## 20. NULL, type and duplicate edge cases (supplementary)
SQLite compound duplicate comparison treats NULL as equal to NULL, unlike ordinary equality JOIN conditions. No affinity conversions are applied when comparing compound result rows; integer 1 and text '1' remain distinct, whereas integer 1 and real 1.0 compare equal. Text collation can affect comparisons. UNION ALL keeps all rows including NULLs. INTERSECT and EXCEPT in SQLite do not have ALL variants. Use final ORDER BY to guarantee order.

## 21. UNION ALL versus FULL OUTER JOIN
Student asks whether UNION ALL equals FULL OUTER JOIN. No: UNION ALL stacks results; FULL JOIN produces matched pairs and unmatched NULL-padded rows. A 2-by-3 duplicate match yields six JOIN pairs, not five appended rows. INTERSECT likewise is not generally equivalent to INNER JOIN.

# PART E — Interview problem

## 22. Shipped but never delivered
Instructor attributes the question to a Target third-round interview (not independently verified). The table is orders(order_id,status,date), potentially many status events per order. Spoken sample is inconsistent: initial rows list shipped 1,2,5 and delivered 3,4; later intended delivered IDs are 1,2. Preserve intended sets by adding delivered events for 1 and 2 and retaining 3 and 4 as delivered-only examples. Synthetic dates reflect chronological shipment/delivery.

| order_id | status | event_date |
|---:|---|---|
| 1 | Shipped | 2021-01-02 |
| 2 | Shipped | 2021-01-02 |
| 3 | Delivered | 2021-01-04 |
| 4 | Delivered | 2021-01-03 |
| 5 | Shipped | 2021-01-03 |
| 1 | Delivered | 2021-01-05 |
| 2 | Delivered | 2021-01-06 |

## 23. EXCEPT solution
```sql
SELECT order_id FROM orders WHERE status='Shipped'
EXCEPT
SELECT order_id FROM orders WHERE status='Delivered';
```
Shipped IDs={1,2,5}; delivered IDs={1,2,3,4}; result={5}. This finds orders ever shipped and never recorded as delivered. Duplicate events do not multiply output. It is not necessarily the current order status (returns, reshipments and cancellations may require a latest-event definition).

## 24. Alternatives and common mistake
```sql
SELECT DISTINCT S.order_id
FROM orders S
WHERE S.status='Shipped'
 AND NOT EXISTS (
 SELECT 1 FROM orders D
 WHERE D.order_id=S.order_id AND D.status='Delivered'
 );
```
For non-NULL IDs, equivalent to EXCEPT. NOT IN can work if the subquery returns only delivered order IDs and excludes NULL; a NULL in the right-hand list can make NOT IN unknown. A row-level predicate status='Shipped' AND status<>'Delivered' is redundant and cannot inspect another event for the same order. Instructor discusses a subquery but its exact spoken form is ambiguous; this corrected alternative is supplementary. Assume non-NULL order IDs for the anti-join equivalence.

## 25. Thinking framework
```mermaid
flowchart TD
 A[Define output grain] --> B[Choose aligned columns]
 B --> C[Validate meaning and types]
 C --> D[Choose set operator]
 D --> E[Check duplicates and NULLs]
 E --> F[Test each branch and final result]
```
Use UNION ALL for appending, UNION for distinct combined rows, INTERSECT for common rows, EXCEPT for left-side absence. For status history project order_id alone before comparing; including status would prevent matching shipped with delivered.

## 26. Practice and mastery
[Practice SQL](Practice.sql) · [Flashcards](Flashcards.md) · [Interactive HTML](Flashcards.html) · [Mastery checklist](Mastery-Checklist.md)

## Final revision
| Need | Pattern |
|---|---|
| Append | UNION ALL |
| Distinct combined | UNION |
| Common | INTERSECT |
| Left-only | EXCEPT |
| Type conversion | CAST(value AS TEXT/INTEGER) |
| Type inspection | TYPEOF(value) |
| Duplicate comparison | Entire projected tuple |
| Shipment history | Shipped IDs EXCEPT delivered IDs |
| Global ordering | Final ORDER BY |
| Explicit grouping | CTEs / derived tables |

[Back to index](../README.md)
