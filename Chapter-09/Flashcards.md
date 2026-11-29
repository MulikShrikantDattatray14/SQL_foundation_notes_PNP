# Chapter 9 — Interview revision flashcards

Recall before revealing each answer.

<details>
<summary>1. What is a result set?</summary>

Rows and columns returned by a query.

</details>

<details>
<summary>2. What does CTE stand for?</summary>

Common Table Expression.

</details>

<details>
<summary>3. What is a CTE?</summary>

A named query result available within a single SQL statement.

</details>

<details>
<summary>4. Which keyword introduces a CTE?</summary>

WITH.

</details>

<details>
<summary>5. What is the basic CTE syntax?</summary>

WITH name AS (SELECT ...) SELECT * FROM name.

</details>

<details>
<summary>6. Is a CTE a separately created physical temporary table?</summary>

No; it is a logical named query result.

</details>

<details>
<summary>7. How long is a CTE in scope?</summary>

For the defining SQL statement.

</details>

<details>
<summary>8. Can another separate statement reuse a CTE automatically?</summary>

No.

</details>

<details>
<summary>9. Which SQLite statements can use WITH?</summary>

SELECT, INSERT, UPDATE and DELETE.

</details>

<details>
<summary>10. Can a CTE be used in a subquery?</summary>

Yes, within its statement scope.

</details>

<details>
<summary>11. Can two CTEs be joined?</summary>

Yes, using ordinary JOIN syntax and a suitable relationship.

</details>

<details>
<summary>12. Can CTE results be combined with set operations?</summary>

Yes.

</details>

<details>
<summary>13. Why use CTEs?</summary>

To organize complex transformations into understandable named stages.

</details>

<details>
<summary>14. How do you define multiple CTEs?</summary>

Write WITH once and separate definitions with commas.

</details>

<details>
<summary>15. Can a CTE reference another CTE?</summary>

Yes.

</details>

<details>
<summary>16. Why use meaningful CTE names?</summary>

They communicate the purpose of each transformation.

</details>

<details>
<summary>17. What is the classroom pets table structure?</summary>

pet_id, name, kind, gender, age, owner_id.

</details>

<details>
<summary>18. How do you select dogs?</summary>

WHERE kind='Dog'.

</details>

<details>
<summary>19. How do you find dog names beginning with A?</summary>

Filter the dogs CTE using WHERE name LIKE 'A%'.

</details>

<details>
<summary>20. How do you select names beginning A, B or C?</summary>

name LIKE 'A%' OR name LIKE 'B%' OR name LIKE 'C%'.

</details>

<details>
<summary>21. What SQLite function measures text length?</summary>

LENGTH().

</details>

<details>
<summary>22. How do you select names longer than seven characters?</summary>

LENGTH(name)>7.

</details>

<details>
<summary>23. Does a name of exactly seven characters qualify for >7?</summary>

No.

</details>

<details>
<summary>24. What is the SQL Server equivalent of LENGTH in this lecture?</summary>

LEN; trailing-space behaviour differs.

</details>

<details>
<summary>25. Why alias SUM(price) inside a CTE?</summary>

For a meaningful, portable output column name.

</details>

<details>
<summary>26. Does SQLite always reject unaliased computed CTE columns?</summary>

No; it can generate expression-based column names.

</details>

<details>
<summary>27. What does SQL Server require for CTE output names?</summary>

Named, nonduplicate columns.

</details>

<details>
<summary>28. How can CTE output names be declared explicitly?</summary>

WITH cte(col1,col2) AS (SELECT ...).

</details>

<details>
<summary>29. What must match the CTE header name count?</summary>

The number of columns returned by the defining query.

</details>

<details>
<summary>30. Which function extracts the first four characters in SQLite?</summary>

SUBSTR(value,1,4).

</details>

<details>
<summary>31. What expressions group the procedure totals exercise?</summary>

procedure_subcode and SUBSTR(procedure_type,1,4).

</details>

<details>
<summary>32. Is bare ORDER BY generally restricted in SQL Server CTEs?</summary>

Yes, with exceptions such as TOP or OFFSET/FETCH.

</details>

<details>
<summary>33. Can SQLite use ORDER BY inside a CTE?</summary>

Yes.

</details>

<details>
<summary>34. What guarantees final result ordering?</summary>

ORDER BY in the outermost query.

</details>

<details>
<summary>35. Why use ORDER BY with LIMIT inside a CTE?</summary>

To determine which top-N rows are selected.

</details>

<details>
<summary>36. Does a CTE automatically cache its result across statements?</summary>

No.

</details>

<details>
<summary>37. Does a CTE always materialise?</summary>

No; the planner chooses an execution strategy.

</details>

<details>
<summary>38. What execution strategies might SQLite use?</summary>

Flattening, materialisation or co-routines, depending on the query.

</details>

<details>
<summary>39. Does faster second execution prove CTE-result caching?</summary>

No; page caches and other factors can affect timing.

</details>

<details>
<summary>40. Is a subquery always faster for urgent requests?</summary>

No; syntax and urgency do not determine execution speed.

</details>

<details>
<summary>41. What object can explicitly preserve intermediate rows across SQLite statements?</summary>

A TEMP TABLE within the same connection.

</details>

<details>
<summary>42. How do you inspect a query execution plan?</summary>

EXPLAIN QUERY PLAN followed by the query.

</details>

<details>
<summary>43. What do SQLite MATERIALIZED hints do?</summary>

Influence planning within a statement; they do not create a session cache.

</details>

<details>
<summary>44. Which two tables form the pet-procedure CTE exercise?</summary>

pets and procedures_history.

</details>

<details>
<summary>45. Which key connects them?</summary>

pet_id.

</details>

<details>
<summary>46. Which procedure codes are used in the reconstructed exercise?</summary>

1A2 and 3A4, interpreted from the phonetic transcript.

</details>

<details>
<summary>47. How do you filter for those codes?</summary>

WHERE procedure_code IN ('1A2','3A4').

</details>

<details>
<summary>48. How can you name the joined result of two CTEs?</summary>

Define a third CTE containing the JOIN.

</details>

<details>
<summary>49. Why avoid SELECT * when joining CTEs into another CTE?</summary>

It can expose duplicate column names and unnecessary fields.

</details>

<details>
<summary>50. Does SQLite automatically disambiguate some duplicate column names?</summary>

Yes, but do not rely on generated names.

</details>

<details>
<summary>51. Which ID must be retained to join the owners table?</summary>

owner_id.

</details>

<details>
<summary>52. Why not join owners on pet_id?</summary>

The owners table has owner_id, not pet_id, in the lecture schema.

</details>

<details>
<summary>53. What can happen when one pet has several selected procedure records?</summary>

The JOIN returns several rows for that pet.

</details>

<details>
<summary>54. How can you obtain one row per eligible pet?</summary>

Use DISTINCT pet_id,owner_id or an EXISTS-based filter.

</details>

<details>
<summary>55. What does UNION between pet-ID queries return?</summary>

Distinct IDs from either result set.

</details>

<details>
<summary>56. What does UNION ALL preserve?</summary>

All result rows, including repeats.

</details>

<details>
<summary>57. How do you preview five rows in SQLite?</summary>

SELECT * FROM table_name LIMIT 5.

</details>

<details>
<summary>58. Does LIMIT 5 alone guarantee a meaningful top five?</summary>

No; specify ORDER BY for a defined ranking.

</details>

<details>
<summary>59. What SQLite command inspects column metadata?</summary>

PRAGMA table_info(table_name).

</details>

<details>
<summary>60. What SQLite command lists declared foreign keys?</summary>

PRAGMA foreign_key_list(table_name).

</details>

<details>
<summary>61. What is SQL Server sp_help?</summary>

A built-in stored procedure for object metadata.

</details>

<details>
<summary>62. Does DESCRIBE syntax work universally?</summary>

No; metadata commands depend on the database engine.

</details>

<details>
<summary>63. What was the large-order threshold in the final classroom example?</summary>

Greater than 15,120.

</details>

<details>
<summary>64. Which customer prefix eventually yielded classroom matches?</summary>

J.

</details>

<details>
<summary>65. Does selecting qualifying orders automatically count them?</summary>

No; use COUNT with appropriate grouping for counts.

</details>

<details>
<summary>66. What is a subquery?</summary>

A query nested within another SQL statement.

</details>

<details>
<summary>67. Which subquery form is the lecture mainly about?</summary>

FROM subqueries, also called derived tables.

</details>

<details>
<summary>68. How do you define a derived table?</summary>

FROM (SELECT ...) AS alias.

</details>

<details>
<summary>69. Is AS mandatory for a table alias in SQLite?</summary>

No.

</details>

<details>
<summary>70. Does SQL Server require a derived-table alias only for multiple columns?</summary>

No; it requires a derived-table alias regardless of column count.

</details>

<details>
<summary>71. Does SQLite require every derived table to have an alias?</summary>

No, though meaningful aliases improve readability.

</details>

<details>
<summary>72. What does the inner B-name query select?</summary>

Customers whose first_name starts with B.

</details>

<details>
<summary>73. What does the outer Germany filter do?</summary>

Keeps those selected customers whose country is Germany.

</details>

<details>
<summary>74. What is a nested derived table?</summary>

A FROM subquery containing another derived table or query layer.

</details>

<details>
<summary>75. Does nesting guarantee separate physical execution stages?</summary>

No.

</details>

<details>
<summary>76. Does SQLite allow ORDER BY in a derived table?</summary>

Yes; use an outer ORDER BY for guaranteed final order.

</details>

<details>
<summary>77. Which aggregate retrieves earliest order date?</summary>

MIN(order_date), assuming a suitable date representation.

</details>

<details>
<summary>78. Which tables are needed for the first-order-date question?</summary>

customers and orders.

</details>

<details>
<summary>79. Which columns connect those tables?</summary>

customer_id.

</details>

<details>
<summary>80. Why group by customer ID in addition to first name and state?</summary>

Different customers can share a name and state.

</details>

<details>
<summary>81. Why include customer_id in a narrow derived table?</summary>

It is needed for the JOIN even if not required in the displayed output.

</details>

<details>
<summary>82. What does projection mean?</summary>

Selecting only the required columns.

</details>

<details>
<summary>83. Does narrowing derived-table projections guarantee a faster query?</summary>

No; optimisers may already prune unused columns.

</details>

<details>
<summary>84. How can pre-aggregation reduce join input?</summary>

Calculate MIN(order_date) per customer before joining customer details.

</details>

<details>
<summary>85. How do you include customers who never ordered?</summary>

LEFT JOIN customers to first_orders; unmatched dates are NULL.

</details>

<details>
<summary>86. What does MIN do with NULL dates?</summary>

Ignores NULL values; returns NULL if no non-NULL values exist.

</details>

<details>
<summary>87. When should you use CTEs rather than derived tables?</summary>

When named stages improve clarity; compare actual execution when performance matters.

</details>

<details>
<summary>88. What is the recommended complex SQL thinking approach?</summary>

Identify grain, required keys, stages, aggregation, then verify results and performance.

</details>

<details>
<summary>89. Were further subquery and CTE practice questions supplied in Lecture 9?</summary>

No; the instructor announced them for the next class.

</details>

[Interactive version](Flashcards.html) · [Notes](Notes.md) · [Index](../README.md)


## Supplement — Advanced subqueries and recursive CTEs

<details>
<summary>90. Explain Scalar and row-value subqueries, including edge cases.</summary>

Scalar context expects one column; SQLite returns first row or NULL for zero rows, unlike engines that reject multiple rows. Use deterministic ORDER BY and LIMIT or aggregate. Row-value IN compares complete tuples; NULL can cause UNKNOWN. SQLite supports row values from 3.15.

</details>

<details>
<summary>91. Write the Scalar and row-value subqueries fixture query.</summary>

WITH e(id,d,s) AS (VALUES(1,'IT',90),(2,'IT',60),(3,'IT',75),(4,'HR',50),(5,'HR',70)) SELECT id,d,s,(SELECT AVG(s) FROM e) AS company_avg FROM e WHERE (d,s) IN (SELECT d,MAX(s) FROM e GROUP BY d) ORDER BY id;

</details>

<details>
<summary>92. Predict Scalar and row-value subqueries fixture output.</summary>

IDs 1,5; company average 69.

</details>

<details>
<summary>93. Explain Uncorrelated versus correlated, including edge cases.</summary>

Uncorrelated query does not refer to outer columns. Correlated query depends on outer row through qualified alias; logically evaluated for needed outer rows, optimizer may transform it. Avoid unqualified names that accidentally bind inner or outer scope.

</details>

<details>
<summary>94. Write the Uncorrelated versus correlated fixture query.</summary>

WITH e(id,d,s) AS (VALUES(1,'IT',90),(2,'IT',60),(3,'IT',75),(4,'HR',50),(5,'HR',70)) SELECT a.id,a.s FROM e a WHERE a.s>(SELECT AVG(b.s) FROM e b WHERE b.d=a.d) ORDER BY a.id;

</details>

<details>
<summary>95. Predict Uncorrelated versus correlated fixture output.</summary>

IDs 1,5.

</details>

<details>
<summary>96. Explain Rewrite correlated aggregate, including edge cases.</summary>

Preaggregate by matching key and join, or use AVG OVER(PARTITION BY). Match NULL policy and population of rows; filtering before window changes denominator. No universal performance winner.

</details>

<details>
<summary>97. Write the Rewrite correlated aggregate fixture query.</summary>

WITH e(id,d,s) AS (VALUES(1,'IT',90),(2,'IT',60),(3,'IT',75),(4,'HR',50),(5,'HR',70)),g AS (SELECT d,AVG(s) AS av FROM e GROUP BY d) SELECT e.id FROM e JOIN g ON e.d=g.d WHERE e.s>g.av ORDER BY e.id;

</details>

<details>
<summary>98. Predict Rewrite correlated aggregate fixture output.</summary>

IDs 1,5.

</details>

<details>
<summary>99. Explain EXISTS and correlated anti-joins, including edge cases.</summary>

EXISTS tests row presence and avoids right-side fanout, NOT EXISTS tests absence. SELECT 1 conventional; projected NULL still counts as a row. Chapter 5 covers 3VL and Chapter 7 semi/anti joins. Correlation must use all key components.

</details>

<details>
<summary>100. Write the EXISTS and correlated anti-joins fixture query.</summary>

WITH c(id) AS (VALUES(1),(2),(3)),o(cid) AS (VALUES(1),(1),(NULL)) SELECT id FROM c WHERE NOT EXISTS(SELECT 1 FROM o WHERE o.cid=c.id) ORDER BY id;

</details>

<details>
<summary>101. Predict EXISTS and correlated anti-joins fixture output.</summary>

2,3.

</details>

<details>
<summary>102. Explain ANY/SOME and ALL with three-valued logic, including edge cases.</summary>

SQLite lacks quantified comparison syntax x > ANY(subquery) and x > ALL(subquery). ANY true if any TRUE, false if empty or all FALSE, UNKNOWN otherwise. ALL false if any FALSE, true if empty or all TRUE, UNKNOWN otherwise. In WHERE, ANY can be EXISTS(WHERE x>v). ALL can be NOT EXISTS(WHERE (x>v) IS NOT TRUE), which excludes UNKNOWN too. Full expression equivalence needs CASE; MIN/MAX shortcuts need nonempty, non-NULL values or explicit guards.

</details>

<details>
<summary>103. Write the ANY/SOME and ALL with three-valued logic fixture query.</summary>

WITH t(v) AS (VALUES(10),(NULL)),x(n) AS (VALUES(5),(20),(NULL)) SELECT n,CASE WHEN EXISTS(SELECT 1 FROM t WHERE n>v) THEN 1 WHEN EXISTS(SELECT 1 FROM t WHERE (n>v) IS NULL) THEN NULL ELSE 0 END AS gt_any,CASE WHEN EXISTS(SELECT 1 FROM t WHERE (n>v) IS FALSE) THEN 0 WHEN EXISTS(SELECT 1 FROM t WHERE (n>v) IS NULL) THEN NULL ELSE 1 END AS gt_all FROM x;

</details>

<details>
<summary>104. Predict ANY/SOME and ALL with three-valued logic fixture output.</summary>

5: NULL,0; 20:1,NULL; NULL:NULL,NULL.

</details>

<details>
<summary>105. Explain Nth distinct value using correlation, including edge cases.</summary>

Count distinct values strictly above current value. Filter NULL current values. This can return every tied employee at nth distinct level; DENSE_RANK usually clearer. For per-group rank correlate department as well.

</details>

<details>
<summary>106. Write the Nth distinct value using correlation fixture query.</summary>

WITH e(id,s) AS (VALUES(1,100),(2,100),(3,90),(4,80),(5,NULL)) SELECT a.id,a.s FROM e a WHERE a.s IS NOT NULL AND (SELECT COUNT(DISTINCT b.s) FROM e b WHERE b.s>a.s)=1;

</details>

<details>
<summary>107. Predict Nth distinct value using correlation fixture output.</summary>

ID 3,90.

</details>

<details>
<summary>108. Explain Recursive CTE fundamentals, including edge cases.</summary>

WITH RECURSIVE uses anchor, UNION ALL recursive member and termination. SQLite conceptual queue processes generated rows; not a guarantee of final presentation order. Recursive member cannot use aggregate or window functions and must reference recursive table once in top-level FROM per recursive SELECT. UNION removes duplicate complete rows, UNION ALL preserves. Guard bounds and use outer ORDER BY.

</details>

<details>
<summary>109. Write the Recursive CTE fundamentals fixture query.</summary>

WITH RECURSIVE seq(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM seq WHERE n&lt;5) SELECT n FROM seq ORDER BY n;

</details>

<details>
<summary>110. Predict Recursive CTE fundamentals fixture output.</summary>

1,2,3,4,5.

</details>

<details>
<summary>111. Explain Parameterized number series, including edge cases.</summary>

Anchor guard handles inverted bounds. Positive step must be nonzero; ensure next value remains within bound, not just current value. Use explicit maximum sensible size and avoid overflow in real workloads.

</details>

<details>
<summary>112. Write the Parameterized number series fixture query.</summary>

WITH RECURSIVE bounds(lo,hi,step) AS (VALUES(2,9,3)),seq(n) AS (SELECT lo FROM bounds WHERE step>0 AND lo&lt;=hi UNION ALL SELECT n+step FROM seq CROSS JOIN bounds WHERE n+step&lt;=hi) SELECT n FROM seq ORDER BY n;

</details>

<details>
<summary>113. Predict Parameterized number series fixture output.</summary>

2,5,8.

</details>

<details>
<summary>114. Explain Hierarchy depth and ancestor paths, including edge cases.</summary>

Chapter 16 covers root-to-child traversal. To find ancestors start at employee, repeatedly match manager ID, guard visited path and depth. Integer IDs delimit with slash to avoid partial matches. Orphans and cycles need explicit detection; depth guard can truncate.

</details>

<details>
<summary>115. Write the Hierarchy depth and ancestor paths fixture query.</summary>

WITH RECURSIVE e(id,manager) AS (VALUES(1,NULL),(2,1),(3,2)),a(id,manager,depth,path) AS (SELECT id,manager,0,PRINTF('/%d/',id) FROM e WHERE id=3 UNION ALL SELECT e.id,e.manager,a.depth+1,a.path||e.id||'/' FROM a JOIN e ON e.id=a.manager WHERE INSTR(a.path,PRINTF('/%d/',e.id))=0 AND a.depth&lt;100) SELECT id,depth FROM a ORDER BY depth;

</details>

<details>
<summary>116. Predict Hierarchy depth and ancestor paths fixture output.</summary>

3:0,2:1,1:2.

</details>

<details>
<summary>117. Explain Graph reachability and cycle handling, including edge cases.</summary>

UNION over node-only recursive state deduplicates visited nodes and terminates finite cyclic graph traversal. Adding depth/path makes rows distinct and can defeat this guard; use explicit path guard/bound for enumerating paths. Different paths to same node are distinct when path enumeration requested.

</details>

<details>
<summary>118. Write the Graph reachability and cycle handling fixture query.</summary>

WITH RECURSIVE edges(a,b) AS (VALUES(1,2),(2,3),(3,1),(2,4)),reach(node) AS (SELECT 1 UNION SELECT e.b FROM reach r JOIN edges e ON e.a=r.node) SELECT node FROM reach ORDER BY node;

</details>

<details>
<summary>119. Predict Graph reachability and cycle handling fixture output.</summary>

1,2,3,4.

</details>

<details>
<summary>120. Explain Recursive state calculations, including edge cases.</summary>

Carry computed state to next row, e.g. factorial; guard integer range (20! fits signed 64-bit, 21! does not). Prefer built-in aggregates for ordinary sums; recursion useful for genuine state dependencies. Date spine and string splitting are in Chapters 15 and 6.

</details>

<details>
<summary>121. Write the Recursive state calculations fixture query.</summary>

WITH RECURSIVE f(n,fact) AS (SELECT 0,1 UNION ALL SELECT n+1,fact*(n+1) FROM f WHERE n&lt;5) SELECT * FROM f ORDER BY n;

</details>

<details>
<summary>122. Predict Recursive state calculations fixture output.</summary>

0:1,1:1,2:2,3:6,4:24,5:120.

</details>

<details>
<summary>123. Explain Logical SQL execution order, including edge cases.</summary>

Conceptual order FROM/JOIN ON and outer extension, WHERE, GROUP BY/aggregates, HAVING, window evaluation on surviving grouped or detail rows, SELECT projection, DISTINCT, ORDER BY, LIMIT/OFFSET. Physical optimizer order may differ. SQLite permits some aliases in WHERE/ON as nonstandard extension; avoid and use CTE. Window functions only SELECT/ORDER BY; filter in outer query. GROUP BY aliases dialect-specific. Aggregate FILTER applies to aggregate inputs, not entire WHERE.

</details>

<details>
<summary>124. Write the Logical SQL execution order fixture query.</summary>

WITH e(d,s) AS (VALUES('IT',90),('IT',60),('HR',50),('HR',70),('HR',NULL)),g AS (SELECT d,SUM(s) AS total FROM e WHERE s IS NOT NULL GROUP BY d HAVING SUM(s)>100),r AS (SELECT *,DENSE_RANK() OVER(ORDER BY total DESC) AS rn FROM g) SELECT d,total FROM r WHERE rn=1;

</details>

<details>
<summary>125. Predict Logical SQL execution order fixture output.</summary>

IT,150.

</details>

<details>
<summary>126. Explain Subquery in SELECT versus JOIN, including edge cases.</summary>

Scalar correlated aggregate preserves outer rows; COUNT returns zero on no matches while SUM returns NULL. LEFT JOIN preaggregated COUNT needs COALESCE to preserve equivalence. Scalar subquery can choose latest record with stable order; as-of matching Chapter 16.

</details>

<details>
<summary>127. Write the Subquery in SELECT versus JOIN fixture query.</summary>

WITH c(id) AS (VALUES(1),(2)),o(cid,amount) AS (VALUES(1,10),(1,20)) SELECT id,(SELECT COUNT(*) FROM o WHERE cid=c.id) AS n,(SELECT SUM(amount) FROM o WHERE cid=c.id) AS total FROM c ORDER BY id;

</details>

<details>
<summary>128. Predict Subquery in SELECT versus JOIN fixture output.</summary>

1:2,30; 2:0,NULL.

</details>

<details>
<summary>129. Explain Relational division and nested correlation, including edge cases.</summary>

Double NOT EXISTS expresses every required match. Empty requirements qualify all entities unless policy excludes them. See Chapter 16 for full worked example; qualify aliases at each scope.

</details>

<details>
<summary>130. Write the Relational division and nested correlation fixture query.</summary>

WITH c(id) AS (VALUES(1),(2)),req(p) AS (VALUES('A'),('B')),buy(id,p) AS (VALUES(1,'A'),(1,'B'),(2,'A')) SELECT c.id FROM c WHERE NOT EXISTS(SELECT 1 FROM req r WHERE NOT EXISTS(SELECT 1 FROM buy b WHERE b.id=c.id AND b.p=r.p));

</details>

<details>
<summary>131. Predict Relational division and nested correlation fixture output.</summary>

1.

</details>