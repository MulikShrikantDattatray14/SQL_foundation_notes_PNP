# Chapter 8 — Interview revision flashcards

Recall before revealing each answer.

<details>
<summary>1. Why are JOINs needed?</summary>

To combine related information stored in multiple tables.

</details>

<details>
<summary>2. Can columns with different names be joined?</summary>

Yes; the matching predicate must express a meaningful relationship.

</details>

<details>
<summary>3. Which keys connect students and subjects in the lecture?</summary>

students.id and subjects.student_id.

</details>

<details>
<summary>4. Which student is unmatched in the example?</summary>

Student 4.

</details>

<details>
<summary>5. How can an implicit inner join be written?</summary>

FROM customers C, orders O WHERE C.customer_id=O.customer_id.

</details>

<details>
<summary>6. What happens without a matching predicate in the comma join?</summary>

A Cartesian product.

</details>

<details>
<summary>7. Does the optimiser have to materialise every Cartesian pair?</summary>

No; it can choose an equivalent physical plan.

</details>

<details>
<summary>8. How is an explicit inner join written?</summary>

FROM A JOIN B ON A.key=B.key.

</details>

<details>
<summary>9. What does plain JOIN mean in this context?</summary>

INNER JOIN.

</details>

<details>
<summary>10. What is ON used for?</summary>

Defines the matching condition.

</details>

<details>
<summary>11. Is AS mandatory for table aliases?</summary>

No.

</details>

<details>
<summary>12. Why does SELECT customer_id become ambiguous?</summary>

Both joined tables expose a column with that name.

</details>

<details>
<summary>13. How do you resolve ambiguous customer_id?</summary>

Qualify it, e.g. C.customer_id.

</details>

<details>
<summary>14. What does INNER JOIN return?</summary>

Only matching row pairs.

</details>

<details>
<summary>15. What does LEFT JOIN return?</summary>

All left rows with matches, plus NULL-padded unmatched left rows.

</details>

<details>
<summary>16. What does RIGHT JOIN return?</summary>

All right rows with matches, plus NULL-padded unmatched right rows.

</details>

<details>
<summary>17. What does FULL OUTER JOIN return?</summary>

Matching pairs and unmatched rows from both sides.

</details>

<details>
<summary>18. Is LEFT OUTER JOIN different from LEFT JOIN?</summary>

No.

</details>

<details>
<summary>19. Does NULL padding update the source table?</summary>

No.

</details>

<details>
<summary>20. How can A RIGHT JOIN B be rewritten?</summary>

B LEFT JOIN A with equivalent ON and explicit projection.

</details>

<details>
<summary>21. Does SELECT * necessarily preserve column order after reversing tables?</summary>

No.

</details>

<details>
<summary>22. Which SQLite version added native RIGHT and FULL JOIN?</summary>

3.39.0.

</details>

<details>
<summary>23. Does JOIN guarantee result ordering?</summary>

No; use ORDER BY.

</details>

<details>
<summary>24. Is INNER JOIN always faster than LEFT JOIN?</summary>

No; performance depends on the plan, data and indexes.

</details>

<details>
<summary>25. How do you inspect a SQLite query plan?</summary>

EXPLAIN QUERY PLAN followed by the query.

</details>

<details>
<summary>26. What are the unique A values in the reconstructed example?</summary>

1,2,3,4,5,9.

</details>

<details>
<summary>27. What are the unique B values?</summary>

1,2,3,4,5,6,7,8.

</details>

<details>
<summary>28. How many INNER rows in unique A/B example?</summary>

5.

</details>

<details>
<summary>29. How many LEFT rows in unique A/B example?</summary>

6.

</details>

<details>
<summary>30. How many RIGHT rows in unique A/B example?</summary>

8.

</details>

<details>
<summary>31. How many FULL rows in unique A/B example?</summary>

9.

</details>

<details>
<summary>32. A has 12, B has 5, three one-to-one matches: FULL count?</summary>

14 = 3+9+2.

</details>

<details>
<summary>33. Why is that formula assumption important?</summary>

Duplicate keys can generate multiple matched pairs.

</details>

<details>
<summary>34. What are exact classroom S values?</summary>

1,2,3,4,5,3,3,2,1,9.

</details>

<details>
<summary>35. What are exact classroom T values?</summary>

1,2,2,3,3,7,8,9.

</details>

<details>
<summary>36. Which keys match in S/T?</summary>

1,2,3,9.

</details>

<details>
<summary>37. Which keys are unmatched in S?</summary>

4,5.

</details>

<details>
<summary>38. Which keys are unmatched in T?</summary>

7,8.

</details>

<details>
<summary>39. If a key occurs m times on left and n on right, how many pairs?</summary>

m times n.

</details>

<details>
<summary>40. How many matching pairs for key 1?</summary>

2×1=2.

</details>

<details>
<summary>41. How many matching pairs for key 2?</summary>

2×2=4.

</details>

<details>
<summary>42. How many matching pairs for key 3?</summary>

3×2=6.

</details>

<details>
<summary>43. How many matching pairs for key 9?</summary>

1×1=1.

</details>

<details>
<summary>44. What is the S/T INNER count?</summary>

13.

</details>

<details>
<summary>45. What is the S/T LEFT count?</summary>

15.

</details>

<details>
<summary>46. What is the S/T RIGHT count?</summary>

15.

</details>

<details>
<summary>47. What is the S/T FULL count?</summary>

17.

</details>

<details>
<summary>48. Why was the initial INNER answer of 12 incorrect?</summary>

A second occurrence of 1 in S was overlooked.

</details>

<details>
<summary>49. What is M?</summary>

Total matching row pairs, summed over keys.

</details>

<details>
<summary>50. What is L?</summary>

Number of unmatched left input rows.

</details>

<details>
<summary>51. What is R?</summary>

Number of unmatched right input rows.

</details>

<details>
<summary>52. What are the four cardinality formulas?</summary>

INNER=M; LEFT=M+L; RIGHT=M+R; FULL=M+L+R.

</details>

<details>
<summary>53. If three copies of an unmatched key occur on left, how many LEFT-only rows?</summary>

Three.

</details>

<details>
<summary>54. Can LEFT JOIN return more rows than its left input?</summary>

Yes, due to multiple matching right rows.

</details>

<details>
<summary>55. Does SQL automatically deduplicate JOIN output?</summary>

No.

</details>

<details>
<summary>56. How many unrestricted CROSS JOIN pairs for S and T?</summary>

80.

</details>

<details>
<summary>57. Does NULL = NULL match in an ordinary equality join?</summary>

No.

</details>

<details>
<summary>58. How can SQLite compare NULL keys safely as equal?</summary>

Use IS when that behavior is desired.

</details>

<details>
<summary>59. How do you make a RIGHT JOIN return inner results for S/T?</summary>

WHERE S.a IS NOT NULL.

</details>

<details>
<summary>60. How do you make a LEFT JOIN return inner results for S/T?</summary>

WHERE T.a IS NOT NULL.

</details>

<details>
<summary>61. Why choose a non-nullable match indicator in general?</summary>

A nullable descriptive field could be NULL in a valid match.

</details>

<details>
<summary>62. Can filtering LEFT JOIN alone recover unmatched right rows?</summary>

No.

</details>

<details>
<summary>63. How does UNION differ from FULL OUTER JOIN?</summary>

UNION stacks compatible results; JOIN combines related rows horizontally.

</details>

<details>
<summary>64. Why use UNION ALL for FULL JOIN emulation?</summary>

To preserve all legitimate repeated rows.

</details>

<details>
<summary>65. What connects customers and orders?</summary>

customer_id.

</details>

<details>
<summary>66. What connects orders and orderdetails?</summary>

order_id.

</details>

<details>
<summary>67. Which columns are requested in the three-table question?</summary>

first_name, last_name, order_date, product_id and quantity.

</details>

<details>
<summary>68. What is the grain of the three-table result?</summary>

Order line.

</details>

<details>
<summary>69. What does DISTINCT remove?</summary>

Duplicate combinations of all selected expressions.

</details>

<details>
<summary>70. Why include order or detail ID when identifying transactions?</summary>

Identical projected attributes may represent distinct transactions.

</details>

<details>
<summary>71. How do you select only customer columns?</summary>

SELECT C.*.

</details>

<details>
<summary>72. How do you find customers who never ordered?</summary>

LEFT JOIN orders then WHERE O.customer_id IS NULL (or non-null order primary key IS NULL).

</details>

<details>
<summary>73. How many no-order customers did the instructor report in this lecture?</summary>

78; the source dataset is unavailable for verification.

</details>

<details>
<summary>74. Is a self join restricted to INNER JOIN?</summary>

No; it is a join of a table to itself.

</details>

<details>
<summary>75. What is the recommended row-count thinking approach?</summary>

Count frequencies, multiply matching pairs, then add unmatched rows from preserved sides.

</details>

[Interactive version](Flashcards.html) · [Notes](Notes.md) · [Index](../README.md)


## Supplement — Advanced JOIN cardinality and fanout prevention

<details>
<summary>76. Explain CROSS JOIN and zero-filled combinations and its key edge cases.</summary>

Cartesian product makes every pair; m*n rows, zero if either input empty. Build expected dimension/date combinations, then LEFT JOIN preaggregated facts. Restrict to meaningful eligible pairs.

</details>

<details>
<summary>77. Write the CROSS JOIN and zero-filled combinations practice query independently.</summary>

WITH stores(s) AS (VALUES('A'),('B')),days(d) AS (VALUES('2026-01-01'),('2026-01-02')),sales(s,d,amount) AS (VALUES('A','2026-01-01',10),('A','2026-01-01',20)),f AS (SELECT s,d,SUM(amount) AS total FROM sales GROUP BY s,d) SELECT stores.s,days.d,COALESCE(f.total,0) FROM stores CROSS JOIN days LEFT JOIN f ON f.s=stores.s AND f.d=days.d ORDER BY stores.s,days.d;

</details>

<details>
<summary>78. Predict CROSS JOIN and zero-filled combinations fixture output.</summary>

A day1 30, remaining three 0; assumes absence means zero.

</details>

<details>
<summary>79. Explain Composite join keys and its key edge cases.</summary>

Join every component of the business key. A partial key can cross tenants, versions or dates. Check uniqueness with GROUP BY key columns HAVING COUNT(*)>1. NULL-safe equality policy must be explicit.

</details>

<details>
<summary>80. Write the Composite join keys practice query independently.</summary>

WITH o(tenant,id) AS (VALUES('A',1),('B',1)),d(tenant,id,amount) AS (VALUES('A',1,10),('B',1,20)) SELECT o.tenant,o.id,d.amount FROM o JOIN d ON o.tenant=d.tenant AND o.id=d.id ORDER BY o.tenant;

</details>

<details>
<summary>81. Predict Composite join keys fixture output.</summary>

A 1 10; B 1 20. Joining id alone yields four rows.

</details>

<details>
<summary>82. Explain Multiple fact tables and fanout and its key edge cases.</summary>

Joining two independent one-to-many children on a parent key creates m*n matched combinations per parent. Example 2 orders and 3 payments -> 6 rows, repeating order total three times and payment total twice. Preaggregate each child to parent grain before joining. SUM(DISTINCT amount) is not a fix because equal legitimate amounts are lost.

</details>

<details>
<summary>83. Write the Multiple fact tables and fanout practice query independently.</summary>

WITH c(id) AS (VALUES(1),(2)),o(cid,amount) AS (VALUES(1,100),(1,100)),p(cid,amount) AS (VALUES(1,10),(1,20),(1,30)),oa AS (SELECT cid,SUM(amount) AS orders FROM o GROUP BY cid),pa AS (SELECT cid,SUM(amount) AS payments FROM p GROUP BY cid) SELECT c.id,COALESCE(oa.orders,0),COALESCE(pa.payments,0) FROM c LEFT JOIN oa ON c.id=oa.cid LEFT JOIN pa ON c.id=pa.cid ORDER BY c.id;

</details>

<details>
<summary>84. Predict Multiple fact tables and fanout fixture output.</summary>

1: 200,60; 2: 0,0. Raw join gives 600,120.

</details>

<details>
<summary>85. Explain Join grain and cardinality audit and its key edge cases.</summary>

For expected many-to-one joins validate right key uniqueness and count rows before and after. A LEFT JOIN can increase rows; an INNER JOIN can increase, decrease or preserve rows. COUNT DISTINCT on left ID can hide fanout. Group joined rows per unique left row ID to identify >1 matches.

</details>

<details>
<summary>86. Write the Join grain and cardinality audit practice query independently.</summary>

WITH a(id,k) AS (VALUES(1,10),(2,20),(3,30)),b(id,k) AS (VALUES(11,10),(12,10),(13,20)) SELECT a.id,COUNT(b.id) AS matches FROM a LEFT JOIN b ON a.k=b.k GROUP BY a.id ORDER BY a.id;

</details>

<details>
<summary>87. Predict Join grain and cardinality audit fixture output.</summary>

1:2, 2:1, 3:0.

</details>

<details>
<summary>88. Explain Bridge tables and allocation and its key edge cases.</summary>

Many-to-many bridge joins repeat facts for each category. For additive allocated revenue use defined weights summing to one per fact; otherwise category totals are intentionally overlapping and not additive. Validate duplicate links and weight sums.

</details>

<details>
<summary>89. Write the Bridge tables and allocation practice query independently.</summary>

WITH sales(id,amount) AS (VALUES(1,100),(2,200)),bridge(id,tag,w) AS (VALUES(1,'X',0.5),(1,'Y',0.5),(2,'X',1.0)) SELECT tag,SUM(amount*w) AS allocated FROM sales JOIN bridge USING(id) GROUP BY tag ORDER BY tag;

</details>

<details>
<summary>90. Predict Bridge tables and allocation fixture output.</summary>

X 250, Y 50.

</details>

<details>
<summary>91. Explain USING, NATURAL and join predicates and its key edge cases.</summary>

USING(k) joins same-named columns and suppresses redundant key in unqualified star output. NATURAL JOIN uses every common column name and can silently change when schema changes; prefer explicit ON. OR predicates can match multiple candidates; use explicit match priority and rank when exactly one match required. Do not confuse ON and WHERE with outer joins (Chapter 7).

</details>

<details>
<summary>92. Write the USING, NATURAL and join predicates practice query independently.</summary>

WITH a(k,v) AS (VALUES(1,'a')),b(k,v) AS (VALUES(1,'b')) SELECT a.k,a.v,b.v FROM a JOIN b USING(k);

</details>

<details>
<summary>93. Predict USING, NATURAL and join predicates fixture output.</summary>

1,a,b; NATURAL JOIN would return no rows here.

</details>

<details>
<summary>94. Explain Full reconciliation and NULL-safe matching and its key edge cases.</summary>

FULL JOIN available SQLite 3.39+. Older emulation LEFT JOIN UNION ALL reversed unmatched rows covered in Chapter 8. Compare nullable attributes using IS NOT (Chapter 5); validate key uniqueness first, and distinguish absent row from NULL attribute using non-NULL identifier. Multiset reconciliation Chapter 16.

</details>

<details>
<summary>95. Write the Full reconciliation and NULL-safe matching practice query independently.</summary>

WITH a(id,v) AS (VALUES(1,'x'),(2,NULL),(3,'z')),b(id,v) AS (VALUES(1,'x'),(2,'y'),(4,'w')),k AS (SELECT id FROM a UNION SELECT id FROM b) SELECT k.id,CASE WHEN a.id IS NULL THEN 'inserted' WHEN b.id IS NULL THEN 'deleted' WHEN a.v IS NOT b.v THEN 'changed' ELSE 'same' END AS status FROM k LEFT JOIN a USING(id) LEFT JOIN b USING(id) ORDER BY k.id;

</details>

<details>
<summary>96. Predict Full reconciliation and NULL-safe matching fixture output.</summary>

same,changed,deleted,inserted.

</details>

<details>
<summary>97. Explain Join performance and correctness and its key edge cases.</summary>

Indexes on join keys and composite keys can help; inspect EXPLAIN QUERY PLAN. Avoid unnecessary joins, Cartesian products and function-wrapped keys where practical. SQLite CROSS JOIN can constrain optimizer join reordering; not a universal performance improvement. Choose syntax for semantics first. Correlated EXISTS may short-circuit logically; actual plans vary.

</details>

<details>
<summary>98. Write the Join performance and correctness practice query independently.</summary>

EXPLAIN QUERY PLAN WITH a(k) AS (VALUES(1),(2)),b(k) AS (VALUES(1),(3)) SELECT * FROM a JOIN b ON a.k=b.k;

</details>

<details>
<summary>99. Predict Join performance and correctness fixture output.</summary>

Plan varies by version; inspect scans/searches.

</details>

## Supplement — Query optimisation and execution plans

<details>
<summary>100. Explain Scan versus search and edge cases.</summary>

SQLite chooses cost-based plans. SCAN can traverse a table or index; SEARCH visits a subset using constraints. Neither is inherently good or bad. A B-tree lookup is roughly logarithmic plus output cost; actual I/O varies.

</details>

<details>
<summary>101. Write the Scan versus search practice query.</summary>

CREATE TEMP TABLE opt08_orders(id INTEGER PRIMARY KEY,cid INTEGER,d TEXT,status TEXT,amount INTEGER); WITH RECURSIVE n(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM n WHERE i&lt;1000) INSERT INTO opt08_orders SELECT i,i%100,DATE('2026-01-01','+'||(i%365)||' days'),CASE WHEN i%10=0 THEN 'pending' ELSE 'paid' END,i*10 FROM n; EXPLAIN QUERY PLAN SELECT * FROM opt08_orders WHERE cid=42;

</details>

<details>
<summary>102. Predict Scan versus search fixture output.</summary>

Normally SCAN before index.

</details>

<details>
<summary>103. Explain Single-column index and edge cases.</summary>

CREATE INDEX adds an access path; it costs storage and write maintenance. INTEGER PRIMARY KEY aliases rowid in ordinary SQLite rowid tables subject to documented exceptions. Do not add redundant indexes blindly.

</details>

<details>
<summary>104. Write the Single-column index practice query.</summary>

CREATE INDEX opt08_cid ON opt08_orders(cid); EXPLAIN QUERY PLAN SELECT * FROM opt08_orders WHERE cid=42;

</details>

<details>
<summary>105. Predict Single-column index fixture output.</summary>

Typically SEARCH using opt08_cid.

</details>

<details>
<summary>106. Explain Composite index and leftmost prefix and edge cases.</summary>

An index (cid,d,amount) is ordered lexicographically. Equality on leading key and range on next key are useful; after first range later columns generally cannot further narrow a contiguous lookup. Missing leading key may permit skip-scan depending on stats. Predicate written order does not determine index order.

</details>

<details>
<summary>107. Write the Composite index and leftmost prefix practice query.</summary>

CREATE INDEX opt08_cda ON opt08_orders(cid,d,amount); EXPLAIN QUERY PLAN SELECT amount FROM opt08_orders WHERE cid=42 AND d>='2026-03-01' AND d&lt;'2026-04-01';

</details>

<details>
<summary>108. Predict Composite index and leftmost prefix fixture output.</summary>

Typically covering SEARCH with cid and d bounds.

</details>

<details>
<summary>109. Explain Covering index and projection and edge cases.</summary>

Covering means all required values available from index, avoiding base table lookup. SELECT only needed columns; ordinary rowid indexes also contain rowid. Covering depends on query, not a separate index type.

</details>

<details>
<summary>110. Write the Covering index and projection practice query.</summary>

EXPLAIN QUERY PLAN SELECT cid,d,amount FROM opt08_orders WHERE cid=42 ORDER BY d; EXPLAIN QUERY PLAN SELECT * FROM opt08_orders WHERE cid=42 ORDER BY d;

</details>

<details>
<summary>111. Predict Covering index and projection fixture output.</summary>

First typically covering; second requires status from table.

</details>

<details>
<summary>112. Explain Sorting and index ordering and edge cases.</summary>

Matching index order can avoid temporary sorting; equality on leading columns can expose ordered suffix. Mixed ASC/DESC and collation matter. Always specify final ORDER BY, even when index appears ordered.

</details>

<details>
<summary>113. Write the Sorting and index ordering practice query.</summary>

EXPLAIN QUERY PLAN SELECT id,d FROM opt08_orders WHERE cid=42 ORDER BY d; EXPLAIN QUERY PLAN SELECT id,amount FROM opt08_orders ORDER BY amount;

</details>

<details>
<summary>114. Predict Sorting and index ordering fixture output.</summary>

Second normally temporary B-tree for ORDER BY.

</details>

<details>
<summary>115. Explain SARGability and date ranges and edge cases.</summary>

Search-argument-friendly predicates expose indexed columns directly. Replace DATE(timestamp)=day with half-open bounds on normalized ISO timestamps in same timezone. Do not assume arbitrary text dates or timezone offsets sort chronologically.

</details>

<details>
<summary>116. Write the SARGability and date ranges practice query.</summary>

CREATE INDEX opt08_date ON opt08_orders(d); EXPLAIN QUERY PLAN SELECT id FROM opt08_orders WHERE STRFTIME('%Y-%m',d)='2026-03'; EXPLAIN QUERY PLAN SELECT id FROM opt08_orders WHERE d>='2026-03-01' AND d&lt;'2026-04-01';

</details>

<details>
<summary>117. Predict SARGability and date ranges fixture output.</summary>

Range typically SEARCH; function typically scans.

</details>

<details>
<summary>118. Explain Expression indexes and edge cases.</summary>

SQLite requires indexed expression to match query expression except minor syntax differences; mathematical equivalence alone insufficient. Deterministic functions only. Useful when expression cannot reasonably be removed.

</details>

<details>
<summary>119. Write the Expression indexes practice query.</summary>

CREATE INDEX opt08_month ON opt08_orders(STRFTIME('%Y-%m',d)); EXPLAIN QUERY PLAN SELECT id FROM opt08_orders WHERE STRFTIME('%Y-%m',d)='2026-03';

</details>

<details>
<summary>120. Predict Expression indexes fixture output.</summary>

Typically SEARCH using expression index.

</details>

<details>
<summary>121. Explain Partial and unique indexes and edge cases.</summary>

Partial index includes rows satisfying predicate; query predicate must imply index predicate in a way planner recognizes. UNIQUE enforces uniqueness but SQLite allows multiple NULLs. Index constraints and access paths are separate concerns.

</details>

<details>
<summary>122. Write the Partial and unique indexes practice query.</summary>

CREATE INDEX opt08_pending ON opt08_orders(d) WHERE status='pending'; EXPLAIN QUERY PLAN SELECT id FROM opt08_orders WHERE status='pending' AND d>='2026-03-01';

</details>

<details>
<summary>123. Predict Partial and unique indexes fixture output.</summary>

Planner may choose partial index or other access path.

</details>

<details>
<summary>124. Explain LIKE and text filtering and edge cases.</summary>

Prefix LIKE can use index under SQLite collation, affinity and built-in LIKE conditions. Leading wildcard usually prevents prefix search. Case-insensitive ASCII LIKE typically needs NOCASE index; Unicode case folding needs separate policy.

</details>

<details>
<summary>125. Write the LIKE and text filtering practice query.</summary>

CREATE TEMP TABLE opt08_users(id INTEGER PRIMARY KEY,email TEXT); INSERT INTO opt08_users VALUES(1,'amit@example.com'),(2,'priya@example.com'); CREATE INDEX opt08_email ON opt08_users(email COLLATE NOCASE); EXPLAIN QUERY PLAN SELECT id FROM opt08_users WHERE email LIKE 'amit%'; EXPLAIN QUERY PLAN SELECT id FROM opt08_users WHERE email LIKE '%example.com';

</details>

<details>
<summary>126. Predict LIKE and text filtering fixture output.</summary>

Prefix eligible for index range; suffix generally scan.

</details>

<details>
<summary>127. Explain Reading EXPLAIN QUERY PLAN and edge cases.</summary>

EQP reports high-level access paths, nested loops, temporary B-trees, correlated subqueries, materialization and automatic indexes. EXPLAIN gives VM instructions, not elapsed time. Plan text varies by version and stats; do not parse as stable API.

</details>

<details>
<summary>128. Write the Reading EXPLAIN QUERY PLAN practice query.</summary>

EXPLAIN QUERY PLAN SELECT status,COUNT(*) FROM opt08_orders GROUP BY status ORDER BY COUNT(*) DESC;

</details>

<details>
<summary>129. Predict Reading EXPLAIN QUERY PLAN fixture output.</summary>

Typically scan and temporary grouping/sorting structures.

</details>

<details>
<summary>130. Explain JOIN optimisation and edge cases.</summary>

SQLite joins use nested scans; index inner lookup keys where appropriate, inspect plan order. INNER JOIN may reorder; CROSS JOIN in SQLite constrains loop ordering, avoid forcing casually. Preserve outer join ON versus WHERE semantics and grain.

</details>

<details>
<summary>131. Write the JOIN optimisation practice query.</summary>

CREATE TEMP TABLE opt08_customers(cid INTEGER PRIMARY KEY); INSERT INTO opt08_customers VALUES(42),(43); EXPLAIN QUERY PLAN SELECT c.cid,o.amount FROM opt08_customers c JOIN opt08_orders o ON o.cid=c.cid WHERE c.cid=42;

</details>

<details>
<summary>132. Predict JOIN optimisation fixture output.</summary>

Typically primary key lookup plus indexed orders search.

</details>

<details>
<summary>133. Explain EXISTS and preaggregation and edge cases.</summary>

EXISTS expresses presence without fanout; indexed correlated probes may be efficient. Preaggregate facts before joining at target grain. Compare actual plans rather than assuming JOIN always faster than subquery.

</details>

<details>
<summary>134. Write the EXISTS and preaggregation practice query.</summary>

SELECT c.cid FROM opt08_customers c WHERE EXISTS(SELECT 1 FROM opt08_orders o WHERE o.cid=c.cid AND o.amount>0) ORDER BY c.cid;

</details>

<details>
<summary>135. Predict EXISTS and preaggregation fixture output.</summary>

42,43.

</details>

<details>
<summary>136. Explain OR, UNION ALL and duplicate semantics and edge cases.</summary>

SQLite may use multi-index OR optimisation. Rewriting OR as UNION ALL can duplicate rows satisfying both predicates; UNION can remove legitimate identical projected records. Use disjoint branches or preserve unique row identity.

</details>

<details>
<summary>137. Write the OR, UNION ALL and duplicate semantics practice query.</summary>

WITH t(id,a,b) AS (VALUES(1,1,1),(2,1,0),(3,0,1),(4,NULL,1)) SELECT id FROM t WHERE a=1 UNION ALL SELECT id FROM t WHERE b=1 AND (a=1) IS NOT TRUE ORDER BY id;

</details>

<details>
<summary>138. Predict OR, UNION ALL and duplicate semantics fixture output.</summary>

1,2,3,4, same as OR.

</details>

<details>
<summary>139. Explain Statistics and selectivity and edge cases.</summary>

Selectivity describes proportion of rows matched; low match fraction often favors index, but costs vary. ANALYZE gathers planner stats; PRAGMA optimize is recommended routine maintenance in modern SQLite. Indexes incur write costs. No universal fastest plan.

</details>

<details>
<summary>140. Write the Statistics and selectivity practice query.</summary>

ANALYZE temp; EXPLAIN QUERY PLAN SELECT * FROM opt08_orders WHERE cid=42;

</details>

<details>
<summary>141. Predict Statistics and selectivity fixture output.</summary>

Plan may change; inspect.

</details>

<details>
<summary>142. Explain CTE and sorting tradeoffs and edge cases.</summary>

Ordinary CTE may be flattened, materialized or co-routine; not guaranteed cache. MATERIALIZED is optimization fence; NOT MATERIALIZED is nonbinding guidance. Avoid unnecessary DISTINCT/ORDER BY but preserve semantics. UNION ALL only when duplicate preservation intended.

</details>

<details>
<summary>143. Write the CTE and sorting tradeoffs practice query.</summary>

EXPLAIN QUERY PLAN WITH q AS (SELECT * FROM opt08_orders WHERE cid=42) SELECT SUM(amount) FROM q;

</details>

<details>
<summary>144. Predict CTE and sorting tradeoffs fixture output.</summary>

Typical indexed search; plan varies.

</details>

<details>
<summary>145. Explain Benchmark and validation and edge cases.</summary>

Compare equivalent results including NULLs, duplicates, ordering if required, and boundary dates; test realistic distribution, warm/cold caches, repeated timings and write overhead. EQP is not runtime measurement. Use parameter binding, avoid forced indexes until measured.

</details>

<details>
<summary>146. Write the Benchmark and validation practice query.</summary>

SELECT COUNT(*) FROM opt08_orders WHERE STRFTIME('%Y-%m',d)='2026-03'; SELECT COUNT(*) FROM opt08_orders WHERE d>='2026-03-01' AND d&lt;'2026-04-01'; DROP TABLE opt08_customers; DROP TABLE opt08_users; DROP TABLE opt08_orders;

</details>

<details>
<summary>147. Predict Benchmark and validation fixture output.</summary>

Both counts equal (fixture: 93); cleanup.

</details>