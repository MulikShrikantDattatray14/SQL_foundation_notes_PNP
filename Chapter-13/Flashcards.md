# Chapter 13 — Interview revision flashcards

Recall before revealing.

<details>
<summary>1. What are the three ranking functions taught?</summary>

RANK(), DENSE_RANK(), ROW_NUMBER().

</details>

<details>
<summary>2. Do ranking functions take a column argument?</summary>

No; the ordering expression belongs inside OVER.

</details>

<details>
<summary>3. What does PARTITION BY do for ranking?</summary>

Restarts ranking independently per partition.

</details>

<details>
<summary>4. What does DESC do for ranking numeric values?</summary>

Highest values receive the first position.

</details>

<details>
<summary>5. What does ASC do?</summary>

Lowest values receive the first position.

</details>

<details>
<summary>6. Does ranking collapse rows?</summary>

No.

</details>

<details>
<summary>7. Does window ORDER BY guarantee final output order?</summary>

No; use outer ORDER BY.

</details>

<details>
<summary>8. Why aggregate orders before ranking monthly payments?</summary>

The required grain is one row per payment ID and month.

</details>

<details>
<summary>9. How to extract year-month in SQLite?</summary>

STRFTIME('%Y-%m',order_date).

</details>

<details>
<summary>10. Does grouping by month automatically generate all twelve months?</summary>

No; only observed groups are produced.

</details>

<details>
<summary>11. What are the classroom payment 1 top three months?</summary>

December, August, November.

</details>

<details>
<summary>12. What is the reported payment 1 February amount?</summary>

2835.

</details>

<details>
<summary>13. What are the classroom payment 2 top three months?</summary>

December, October, September.

</details>

<details>
<summary>14. Why use a CTE before ranking monthly totals?</summary>

To expose the aggregated result as an intermediate dataset.

</details>

<details>
<summary>15. What does RANK do with equal order keys?</summary>

Assigns the same rank to peers.

</details>

<details>
<summary>16. Does RANK skip ranks after ties?</summary>

Yes.

</details>

<details>
<summary>17. What is RANK for 98,78,78,45,45?</summary>

1,2,2,4,4.

</details>

<details>
<summary>18. What RANK does a following 35 receive?</summary>

6.

</details>

<details>
<summary>19. How is RANK calculated for descending non-NULL marks?</summary>

1 plus the number of rows with strictly greater marks.

</details>

<details>
<summary>20. What does DENSE_RANK do with ties?</summary>

Assigns equal rank without gaps.

</details>

<details>
<summary>21. What is DENSE_RANK for 98,78,78,45,45?</summary>

1,2,2,3,3.

</details>

<details>
<summary>22. What DENSE_RANK does a following 35 receive?</summary>

4.

</details>

<details>
<summary>23. How is DENSE_RANK calculated for descending non-NULL marks?</summary>

1 plus the number of distinct greater values.

</details>

<details>
<summary>24. What does ROW_NUMBER assign?</summary>

A unique sequential number within each partition.

</details>

<details>
<summary>25. What is ROW_NUMBER for five rows?</summary>

1,2,3,4,5.

</details>

<details>
<summary>26. Is tied ROW_NUMBER assignment deterministic without a tie-breaker?</summary>

No.

</details>

<details>
<summary>27. How can tied rows be numbered deterministically?</summary>

Add a stable unique key to window ORDER BY.

</details>

<details>
<summary>28. Should a unique key be added to RANK when marks ties must survive?</summary>

No; it breaks the peer groups.

</details>

<details>
<summary>29. If all marks are equal, what are RANK and DENSE_RANK?</summary>

1 for all rows.

</details>

<details>
<summary>30. If all ordering keys are unique, how do the three functions compare?</summary>

They produce the same numerical sequence.

</details>

<details>
<summary>31. Does ROW_NUMBER permanently create a primary key?</summary>

No.

</details>

<details>
<summary>32. Which ranking function is best universally?</summary>

None; select based on business tie policy.

</details>

<details>
<summary>33. Which function selects exactly N available rows per partition?</summary>

ROW_NUMBER, with deterministic ordering.

</details>

<details>
<summary>34. Which function selects top N distinct value levels?</summary>

DENSE_RANK.

</details>

<details>
<summary>35. Which function expresses competition positions?</summary>

RANK.

</details>

<details>
<summary>36. Can RANK&lt;=N return more than N rows?</summary>

Yes, when a tie crosses the boundary.

</details>

<details>
<summary>37. Can RANK&lt;=N return fewer than N rows even with at least N input rows?</summary>

No; the first N ordered rows have ranks &lt;=N. It can return fewer than N distinct rank levels.

</details>

<details>
<summary>38. Can DENSE_RANK&lt;=N return more than N rows?</summary>

Yes, because multiple rows may share each level.

</details>

<details>
<summary>39. How to find second-highest distinct salary?</summary>

Filter DENSE_RANK=2 in an outer query.

</details>

<details>
<summary>40. Can RANK=2 be absent when first place is tied?</summary>

Yes.

</details>

<details>
<summary>41. How to preserve all maximum-value ties?</summary>

Filter RANK=1 or DENSE_RANK=1.

</details>

<details>
<summary>42. Can SQLite filter a window function directly in WHERE?</summary>

No; use an outer query or CTE.

</details>

<details>
<summary>43. Does SQL Server require ranking window ORDER BY?</summary>

Yes for the three functions taught.

</details>

<details>
<summary>44. Does SQLite support ROW_NUMBER() OVER()?</summary>

Yes, but numbering is arbitrary.

</details>

<details>
<summary>45. What is SQLite RANK() OVER() without ordering?</summary>

1 for every row in each partition.

</details>

<details>
<summary>46. What is SQLite DENSE_RANK() OVER() without ordering?</summary>

1 for every row in each partition.

</details>

<details>
<summary>47. Does SQLite prohibit ORDER BY inside a CTE?</summary>

No; final output order still needs outer ORDER BY.

</details>

<details>
<summary>48. What is the intended original mark sequence?</summary>

45,78,78,98,45.

</details>

<details>
<summary>49. What are its cumulative sums?</summary>

45,123,201,299,344.

</details>

<details>
<summary>50. Why does sorting jumbled IDs change intermediate totals?</summary>

It changes the accumulation sequence.

</details>

<details>
<summary>51. Does changing order change the final integer sum?</summary>

No for the same input rows.

</details>

<details>
<summary>52. What classroom trick assigns arbitrary row numbers?</summary>

ROW_NUMBER() OVER(ORDER BY (SELECT 0)).

</details>

<details>
<summary>53. What alternative constant does the instructor mention?</summary>

(SELECT NULL).

</details>

<details>
<summary>54. Why does the trick satisfy SQL Server ordering syntax?</summary>

It supplies a constant scalar subquery as ordering expression.

</details>

<details>
<summary>55. Does constant ordering guarantee original scan or insertion order?</summary>

No; all ordering keys tie.

</details>

<details>
<summary>56. Do SQL tables possess an inherent logical order?</summary>

No.

</details>

<details>
<summary>57. Can a missing original sequence reliably be reconstructed?</summary>

Not in general.

</details>

<details>
<summary>58. How to preserve ingestion order?</summary>

Store a meaningful source sequence or equivalent ordering key.

</details>

<details>
<summary>59. Does SQLite rowid always represent original business order?</summary>

No.

</details>

<details>
<summary>60. How to use row numbers for deterministic cumulative sum?</summary>

Number by stored sequence in CTE, then SUM OVER(ORDER BY rn ROWS ...).

</details>

<details>
<summary>61. Is row numbering necessary when a sequence already exists?</summary>

No; order the cumulative SUM directly by that sequence.

</details>

<details>
<summary>62. Why use final ORDER BY rn?</summary>

To present rows in the intended numbered order.

</details>

<details>
<summary>63. What is the second classroom interview question?</summary>

Last ten of 100 pets rows, preserving order, without LIMIT/OFFSET.

</details>

<details>
<summary>64. Was a complete instructor solution present?</summary>

No; the transcript ends during student discussion.

</details>

<details>
<summary>65. What must be established before selecting last rows?</summary>

A meaningful ordering key.

</details>

<details>
<summary>66. What fixed range selects the last ten of exactly 100 numbered rows?</summary>

91 through 100 inclusive.

</details>

<details>
<summary>67. Why is hardcoding 91–100 fragile?</summary>

It assumes exactly 100 rows.

</details>

<details>
<summary>68. What window expression gives total input count?</summary>

COUNT(*) OVER().

</details>

<details>
<summary>69. What dynamic predicate retrieves last N numbered rows?</summary>

rn > total_rows - N.

</details>

<details>
<summary>70. For 100 rows and N=10, which positions qualify?</summary>

91–100.

</details>

<details>
<summary>71. For 7 rows and N=10, how many qualify?</summary>

All seven.

</details>

<details>
<summary>72. For empty input, how many qualify?</summary>

Zero.

</details>

<details>
<summary>73. How can reverse numbering retrieve last N?</summary>

ROW_NUMBER ordered descending, filter rn&lt;=N, then ORDER BY rn DESC.

</details>

<details>
<summary>74. Why does COUNT(*) OVER(ORDER BY key) differ from OVER()?</summary>

It is usually cumulative with the default frame.

</details>

<details>
<summary>75. How to avoid exposing helper columns?</summary>

Select the original requested columns explicitly.

</details>

<details>
<summary>76. What is the overall ranking interview framework?</summary>

Define grain, partition, order, tie policy, ranking function, outer filter and final order.

</details>

[Interactive](Flashcards.html) · [Notes](Notes.md) · [Index](../README.md)


## Supplement — Advanced ranking and deduplication

<details>
<summary>77. Explain Top-N tie policy and its edge cases.</summary>

ROW_NUMBER&lt;=N returns min(N,partition size) rows; RANK&lt;=N returns at least N if available and may include boundary ties; DENSE_RANK&lt;=N returns top N distinct ordering levels. RANK=N can be absent. Keep unique tie-breakers out of business rank when ties must survive.

</details>

<details>
<summary>78. Write the Top-N tie policy practice query.</summary>

WITH t(id,s) AS (VALUES(1,100),(2,100),(3,90),(4,80),(5,80),(6,70)) SELECT id,ROW_NUMBER() OVER(ORDER BY s DESC,id),RANK() OVER(ORDER BY s DESC),DENSE_RANK() OVER(ORDER BY s DESC) FROM t ORDER BY id;

</details>

<details>
<summary>79. Predict Top-N tie policy fixture output.</summary>

RN 1,2,3,4,5,6; rank 1,1,3,4,4,6; dense 1,1,2,3,3,4.

</details>

<details>
<summary>80. Explain Top N with boundary ties and its edge cases.</summary>

Rank by business metric alone, filter rank&lt;=N and apply deterministic final ORDER BY. Unlike DENSE_RANK, RANK matches top N row positions with ties. Exclude NULL metrics if ineligible.

</details>

<details>
<summary>81. Write the Top N with boundary ties practice query.</summary>

WITH t(id,s) AS (VALUES(1,100),(2,90),(3,90),(4,80),(5,NULL)),r AS (SELECT *,RANK() OVER(ORDER BY s DESC) AS rk FROM t WHERE s IS NOT NULL) SELECT id,s FROM r WHERE rk&lt;=2 ORDER BY rk,id;

</details>

<details>
<summary>82. Predict Top N with boundary ties fixture output.</summary>

IDs 1,2,3.

</details>

<details>
<summary>83. Explain Top percentage and minimum group size and its edge cases.</summary>

For exactly ceil(p*n) records use ROW_NUMBER and COUNT OVER partition; SQLite integer arithmetic (n+9)/10 for top 10%. Ties require explicit policy. NTILE distributes rows, not distinct levels; PERCENT_RANK/CUME_DIST have different meanings.

</details>

<details>
<summary>84. Write the Top percentage and minimum group size practice query.</summary>

WITH t(id,d,s) AS (VALUES(1,'A',100),(2,'A',90),(3,'A',80),(4,'B',50)),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY d ORDER BY s DESC,id) AS rn,COUNT(*) OVER(PARTITION BY d) AS n FROM t) SELECT id FROM r WHERE rn&lt;=(n+9)/10 ORDER BY id;

</details>

<details>
<summary>85. Predict Top percentage and minimum group size fixture output.</summary>

1,4.

</details>

<details>
<summary>86. Explain Multiple ranking dimensions and its edge cases.</summary>

Compute independent windows for global and regional ranking. A multi-column ORDER BY defines lexicographic priority, not separate rank dimensions; partition by all keys for independent subgroup ranking.

</details>

<details>
<summary>87. Write the Multiple ranking dimensions practice query.</summary>

WITH t(id,d,s) AS (VALUES(1,'A',100),(2,'A',80),(3,'B',90),(4,'B',80)) SELECT id,RANK() OVER(ORDER BY s DESC) AS global_rank,RANK() OVER(PARTITION BY d ORDER BY s DESC) AS dept_rank FROM t ORDER BY id;

</details>

<details>
<summary>88. Predict Multiple ranking dimensions fixture output.</summary>

(1,1,1),(2,3,2),(3,2,1),(4,3,2).

</details>

<details>
<summary>89. Explain Rank aggregate metrics before filtering and its edge cases.</summary>

First aggregate to required entity-period grain, then rank, then filter. WHERE before aggregation changes population; filter ranked output in outer query. Include inactive dimension rows via spine only if business requires.

</details>

<details>
<summary>90. Write the Rank aggregate metrics before filtering practice query.</summary>

WITH t(d,p,a) AS (VALUES('A','X',40),('A','X',40),('A','Y',70),('B','X',10),('B','Y',20)),g AS (SELECT d,p,SUM(a) AS total FROM t GROUP BY d,p),r AS (SELECT *,DENSE_RANK() OVER(PARTITION BY d ORDER BY total DESC) AS rk FROM g) SELECT d,p,total FROM r WHERE rk=1 ORDER BY d;

</details>

<details>
<summary>91. Predict Rank aggregate metrics before filtering fixture output.</summary>

A X 80; B Y 20.

</details>

<details>
<summary>92. Explain Duplicate classification and its edge cases.</summary>

Exact duplicate projected rows differ from duplicate business keys and conflicting versions. GROUP BY full relevant key HAVING COUNT(*)>1 locates duplicated keys. COUNT(*) counts NULL keys together; decide whether unknown keys are valid. DISTINCT does not choose a preferred version.

</details>

<details>
<summary>93. Write the Duplicate classification practice query.</summary>

WITH t(id,k,v) AS (VALUES(1,'A','x'),(2,'A','x'),(3,'A','y'),(4,'B','z')) SELECT k,COUNT(*) AS n,COUNT(DISTINCT v) AS known_versions FROM t GROUP BY k HAVING COUNT(*)>1;

</details>

<details>
<summary>94. Predict Duplicate classification fixture output.</summary>

A,3,2.

</details>

<details>
<summary>95. Explain Flag all duplicate records versus excess records and its edge cases.</summary>

COUNT(*) OVER(PARTITION BY key)>1 flags every member of duplicated key groups. ROW_NUMBER>1 flags rows beyond a selected survivor. Sum excess counts = sum(group_size-1). NULL key policy explicit.

</details>

<details>
<summary>96. Write the Flag all duplicate records versus excess records practice query.</summary>

WITH t(id,k) AS (VALUES(1,'A'),(2,'A'),(3,'A'),(4,'B')),r AS (SELECT *,COUNT(*) OVER(PARTITION BY k) AS n,ROW_NUMBER() OVER(PARTITION BY k ORDER BY id) AS rn FROM t) SELECT id,n,rn FROM r WHERE n>1 ORDER BY id;

</details>

<details>
<summary>97. Predict Flag all duplicate records versus excess records fixture output.</summary>

1:3,1; 2:3,2; 3:3,3. Excess IDs 2,3.

</details>

<details>
<summary>98. Explain Deterministic survivor selection and its edge cases.</summary>

Rank rows per business key by explicit quality, source priority, updated time and unique stable ID. Selection policy is a business decision. Avoid deduplicating unrelated NULL keys; preserve or quarantine them. A selected row is not necessarily the most complete across all attributes.

</details>

<details>
<summary>99. Write the Deterministic survivor selection practice query.</summary>

WITH t(id,k,quality,ts) AS (VALUES(1,'A',1,'2026-01-02'),(2,'A',2,'2026-01-01'),(3,'A',2,'2026-01-01'),(4,'B',1,'2026-01-03')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY quality DESC,ts DESC,id DESC) AS rn FROM t) SELECT id,k FROM r WHERE rn=1 ORDER BY k;

</details>

<details>
<summary>100. Predict Deterministic survivor selection fixture output.</summary>

3 A; 4 B.

</details>

<details>
<summary>101. Explain Latest and earliest records and its edge cases.</summary>

Use ROW_NUMBER ordered by timestamp DESC or ASC plus stable unique ID. NULL timestamps explicitly sort last or exclude. MAX(timestamp) alone does not retrieve associated attributes; joining back can retain multiple ties. Use RANK=1 when all tied versions required.

</details>

<details>
<summary>102. Write the Latest and earliest records practice query.</summary>

WITH t(id,k,ts,v) AS (VALUES(1,'A','2026-01-01','old'),(2,'A','2026-01-02','new'),(3,'A','2026-01-02','corrected'),(4,'B',NULL,'unknown')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC NULLS LAST,id DESC) AS rn FROM t) SELECT id,k,v FROM r WHERE rn=1 ORDER BY k;

</details>

<details>
<summary>103. Predict Latest and earliest records fixture output.</summary>

3 A corrected; 4 B unknown (fallback policy).

</details>

<details>
<summary>104. Explain Latest record versus latest qualifying record and its edge cases.</summary>

Rank all history then filter status to identify entities whose latest state qualifies. Filtering status before rank finds latest qualifying historical event, not current state. Timestamp ties must resolve using meaningful sequence.

</details>

<details>
<summary>105. Write the Latest record versus latest qualifying record practice query.</summary>

WITH t(id,k,ts,s) AS (VALUES(1,'A',1,'active'),(2,'A',2,'closed'),(3,'B',1,'active')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC,id DESC) AS rn FROM t) SELECT k FROM r WHERE rn=1 AND s='active';

</details>

<details>
<summary>106. Predict Latest record versus latest qualifying record fixture output.</summary>

B only.

</details>

<details>
<summary>107. Explain Retrieve first and last attributes together and its edge cases.</summary>

Rank ascending and descending separately, then conditional aggregate selected rows. Do not use MIN/MAX on unrelated attributes. Decide if one observation can be both first and last.

</details>

<details>
<summary>108. Write the Retrieve first and last attributes together practice query.</summary>

WITH t(id,k,ts,v) AS (VALUES(1,'A',1,'z'),(2,'A',2,'a'),(3,'B',1,'m')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts,id) AS first_rn,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC,id DESC) AS last_rn FROM t) SELECT k,MAX(CASE WHEN first_rn=1 THEN v END),MAX(CASE WHEN last_rn=1 THEN v END) FROM r GROUP BY k ORDER BY k;

</details>

<details>
<summary>109. Predict Retrieve first and last attributes together fixture output.</summary>

A z,a; B m,m.

</details>

<details>
<summary>110. Explain Safe duplicate deletion and its edge cases.</summary>

Use a unique non-NULL physical record identifier. Preview candidate IDs and survivors, backup and transaction, verify counts and constraints before commit. SQL below uses isolated TEMP table and ROLLBACK; never run against production blindly. No assumption that rowid exists for WITHOUT ROWID tables.

</details>

<details>
<summary>111. Write the Safe duplicate deletion practice query.</summary>

CREATE TEMP TABLE IF NOT EXISTS dedup_demo13(id INTEGER PRIMARY KEY,k TEXT NOT NULL,ts INTEGER NOT NULL); DELETE FROM dedup_demo13; INSERT INTO dedup_demo13 VALUES(1,'A',1),(2,'A',2),(3,'B',1); SAVEPOINT dedup_demo13_sp; WITH r AS (SELECT id,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC,id DESC) AS rn FROM dedup_demo13) DELETE FROM dedup_demo13 WHERE id IN (SELECT id FROM r WHERE rn>1); SELECT * FROM dedup_demo13 ORDER BY id; ROLLBACK TO dedup_demo13_sp; RELEASE dedup_demo13_sp; DROP TABLE dedup_demo13;

</details>

<details>
<summary>112. Predict Safe duplicate deletion fixture output.</summary>

After deletion IDs 2,3; rollback restores fixture before cleanup.

</details>

<details>
<summary>113. Explain Prevent duplicate keys and its edge cases.</summary>

After cleaning, enforce intended UNIQUE business key and NOT NULL where appropriate. SQLite UNIQUE permits multiple NULLs. For event ingestion use a genuine idempotency key and ON CONFLICT policy. Do not overwrite newer state with stale incoming record.

</details>

<details>
<summary>114. Write the Prevent duplicate keys practice query.</summary>

CREATE TEMP TABLE IF NOT EXISTS upsert_demo13(k TEXT NOT NULL UNIQUE,version INTEGER NOT NULL,v TEXT); DELETE FROM upsert_demo13; INSERT INTO upsert_demo13 VALUES('A',2,'new'); INSERT INTO upsert_demo13 VALUES('A',1,'stale') ON CONFLICT(k) DO UPDATE SET version=excluded.version,v=excluded.v WHERE excluded.version>upsert_demo13.version; SELECT * FROM upsert_demo13; DROP TABLE upsert_demo13;

</details>

<details>
<summary>115. Predict Prevent duplicate keys fixture output.</summary>

A,2,new.

</details>

<details>
<summary>116. Explain Rank gaps and adjacent distinct levels and its edge cases.</summary>

RANK gaps reflect preceding peer counts. DENSE_RANK supports adjacent distinct level comparisons; aggregate by metric level first then LAG to avoid zero differences among tied observations. Exclude missing metrics if appropriate.

</details>

<details>
<summary>117. Write the Rank gaps and adjacent distinct levels practice query.</summary>

WITH t(s) AS (VALUES(100),(100),(90),(80),(80)),d AS (SELECT DISTINCT s FROM t),r AS (SELECT s,DENSE_RANK() OVER(ORDER BY s DESC) AS rk,LAG(s) OVER(ORDER BY s DESC) AS prev FROM d) SELECT s,rk,prev-s AS gap FROM r ORDER BY rk;

</details>

<details>
<summary>118. Predict Rank gaps and adjacent distinct levels fixture output.</summary>

100,1,NULL; 90,2,10; 80,3,10.

</details>

<details>
<summary>119. Explain Deduplication versus reconciliation and its edge cases.</summary>

Deduplicate only if repeated records are not legitimate observations. For multiset reconciliation compare counts per full tuple (Chapter 16). For duplicate event IDs with conflicting payloads, quarantine or resolve by explicit priority. Do not use arbitrary GROUP BY bare columns, MAX of each attribute, or constant ORDER BY to invent a survivor.

</details>

<details>
<summary>120. Write the Deduplication versus reconciliation practice query.</summary>

WITH t(id,k,v) AS (VALUES(1,'A','x'),(2,'A','y'),(3,'B','z')),g AS (SELECT k,COUNT(*) AS n FROM t GROUP BY k) SELECT t.* FROM t JOIN g USING(k) WHERE g.n>1 ORDER BY id;

</details>

<details>
<summary>121. Predict Deduplication versus reconciliation fixture output.</summary>

IDs 1,2 for review.

</details>

## Supplement — Pagination and sampling

<details>
<summary>122. Explain LIMIT and OFFSET and edge cases.</summary>

Use deterministic ORDER BY with a unique final tie-breaker. For one-based page p and positive size n, offset=(p-1)*n. Bind validated parameters; SQLite negative LIMIT is unbounded, negative OFFSET treated as zero. Prefer LIMIT n OFFSET m over comma syntax (reversed argument order).

</details>

<details>
<summary>123. Write the LIMIT and OFFSET practice query.</summary>

WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6),(7)) SELECT id FROM t ORDER BY id LIMIT 3 OFFSET 3;

</details>

<details>
<summary>124. Predict LIMIT and OFFSET fixture output.</summary>

4,5,6.

</details>

<details>
<summary>125. Explain Deep offset and page counts and edge cases.</summary>

Deep offsets generally require traversing/skipping preceding qualifying records even with index; actual cost depends on plan. COUNT(*) with same filters yields total; integer ceiling (count+n-1)/n for positive n; count and page may differ if not same snapshot.

</details>

<details>
<summary>126. Write the Deep offset and page counts practice query.</summary>

WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6),(7)) SELECT COUNT(*) AS n,(COUNT(*)+3-1)/3 AS pages FROM t;

</details>

<details>
<summary>127. Predict Deep offset and page counts fixture output.</summary>

7 rows,3 pages.

</details>

<details>
<summary>128. Explain ROW_NUMBER pagination and edge cases.</summary>

Rank full eligible population deterministically in CTE then filter inclusive row-number bounds. Useful when LIMIT/OFFSET forbidden, but not inherently faster. COUNT(*) OVER() adds total to returned rows; empty page has no row carrying count.

</details>

<details>
<summary>129. Write the ROW_NUMBER pagination practice query.</summary>

WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6),(7)),r AS (SELECT id,ROW_NUMBER() OVER(ORDER BY id) AS rn,COUNT(*) OVER() AS total FROM t) SELECT id,total FROM r WHERE rn BETWEEN 4 AND 6 ORDER BY rn;

</details>

<details>
<summary>130. Predict ROW_NUMBER pagination fixture output.</summary>

4,5,6 each total 7.

</details>

<details>
<summary>131. Explain Keyset pagination and edge cases.</summary>

For unique ascending non-NULL key, next page uses key > last_key, ORDER BY key LIMIT n; descending uses &lt;. First page has no cursor predicate. Gaps in IDs do not matter. Cursor is last returned key, not page number. Matching index supports seek.

</details>

<details>
<summary>132. Write the Keyset pagination practice query.</summary>

WITH t(id) AS (VALUES(10),(20),(40),(80),(90)) SELECT id FROM t WHERE id>20 ORDER BY id LIMIT 2;

</details>

<details>
<summary>133. Predict Keyset pagination fixture output.</summary>

40,80.

</details>

<details>
<summary>134. Explain Composite cursor and ties and edge cases.</summary>

For ascending (ts,id), WHERE ts>last_ts OR (ts=last_ts AND id>last_id), or SQLite row-value comparison (ts,id)>(last_ts,last_id) since 3.15. Require non-NULL normalized keys and unique ordering tuple. Matching composite index; keep filters consistent.

</details>

<details>
<summary>135. Write the Composite cursor and ties practice query.</summary>

WITH t(id,ts) AS (VALUES(1,'2026-01-01'),(2,'2026-01-01'),(3,'2026-01-02'),(4,'2026-01-02')) SELECT id FROM t WHERE (ts,id)>('2026-01-01',1) ORDER BY ts,id LIMIT 2;

</details>

<details>
<summary>136. Predict Composite cursor and ties fixture output.</summary>

2,3.

</details>

<details>
<summary>137. Explain Mixed direction and nullable keys and edge cases.</summary>

For ORDER BY score DESC,id ASC use score&lt;last_score OR (score=last_score AND id>last_id). A single tuple inequality is not equivalent for mixed directions. Exclude NULL sort keys or define explicit null-order component and null-safe continuation; NULLS LAST alone does not solve comparison.

</details>

<details>
<summary>138. Write the Mixed direction and nullable keys practice query.</summary>

WITH t(id,s) AS (VALUES(1,100),(2,100),(3,90),(4,80),(5,NULL)) SELECT id FROM t WHERE s IS NOT NULL AND (s&lt;100 OR (s=100 AND id>1)) ORDER BY s DESC,id ASC LIMIT 2;

</details>

<details>
<summary>139. Predict Mixed direction and nullable keys fixture output.</summary>

2,3.

</details>

<details>
<summary>140. Explain Previous page and has_more and edge cases.</summary>

Fetch page_size+1 to detect another row, return first page_size, cursor from last returned row not extra row. Previous page reverses predicate and ordering then reorders returned subset into original presentation order. Keyset does not directly jump to arbitrary numbered page.

</details>

<details>
<summary>141. Write the Previous page and has_more practice query.</summary>

WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6)),p AS (SELECT id FROM t WHERE id&lt;5 ORDER BY id DESC LIMIT 2) SELECT id FROM p ORDER BY id;

</details>

<details>
<summary>142. Predict Previous page and has_more fixture output.</summary>

3,4.

</details>

<details>
<summary>143. Explain Concurrent changes and cursor contract and edge cases.</summary>

Offset can skip/repeat when preceding rows inserted/deleted. Keyset handles shifts before cursor better but updates to sort keys, inserts behind cursor and deletions still affect traversal. Use stable snapshot or immutable sequence plus high-water bound if needed; high-water alone is not a snapshot. Cursor token should bind sort/filter/version and be validated; opaque is not inherently authenticated.

</details>

<details>
<summary>144. Write the Concurrent changes and cursor contract practice query.</summary>

WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6)) SELECT id FROM t WHERE id>2 AND id&lt;=5 ORDER BY id LIMIT 2;

</details>

<details>
<summary>145. Predict Concurrent changes and cursor contract fixture output.</summary>

3,4; bound excludes id6.

</details>

<details>
<summary>146. Explain Batch processing and checkpoints and edge cases.</summary>

Use immutable unique ingestion sequence or composite watermark, not mutable business timestamp alone. Capture high-water bound, load idempotently and advance checkpoint atomically with destination write when possible. Late arrivals require ingestion sequence or overlap/reconciliation. Avoid OFFSET on rows being deleted/updated out of eligibility.

</details>

<details>
<summary>147. Write the Batch processing and checkpoints practice query.</summary>

WITH t(seq,k) AS (VALUES(1,'A'),(2,'B'),(5,'C'),(6,'D')) SELECT seq,k FROM t WHERE seq>2 AND seq&lt;=5 ORDER BY seq LIMIT 100;

</details>

<details>
<summary>148. Predict Batch processing and checkpoints fixture output.</summary>

5,C.

</details>

<details>
<summary>149. Explain Random fixed-size sample and edge cases.</summary>

ORDER BY RANDOM() LIMIT n selects up to n rows without replacement from eligible rows, assuming random keys and negligible ties; add unique tie-breaker. Full scan/random ordering work may be expensive. Sample at intended entity grain, not duplicate fact rows.

</details>

<details>
<summary>150. Write the Random fixed-size sample practice query.</summary>

WITH t(id) AS (VALUES(1),(2),(3),(4),(5)),s AS (SELECT id FROM t ORDER BY RANDOM(),id LIMIT 3) SELECT COUNT(*),COUNT(DISTINCT id) FROM s;

</details>

<details>
<summary>151. Predict Random fixed-size sample fixture output.</summary>

3,3; selected IDs vary.

</details>

<details>
<summary>152. Explain Approximate Bernoulli sample and edge cases.</summary>

Independent per-row random threshold yields variable count, not exact n. Avoid ABS(RANDOM()) integer overflow concerns using bit mask on random integer; low-bit mask gives approximately uniform 0..1023. SQLite RANDOM excludes minimum signed integer; tiny bias immaterial for teaching.

</details>

<details>
<summary>153. Write the Approximate Bernoulli sample practice query.</summary>

WITH t(id) AS (VALUES(1),(2),(3),(4),(5)) SELECT id FROM t WHERE (RANDOM() &amp; 1023)&lt;102 ORDER BY id;

</details>

<details>
<summary>154. Predict Approximate Bernoulli sample fixture output.</summary>

Variable sample, approximately 9.96% inclusion.

</details>

<details>
<summary>155. Explain Deterministic sampling and buckets and edge cases.</summary>

Stable hash of canonical non-NULL business key plus fixed seed supports reproducible assignment across runs and related rows. SQLite core has no portable general hash or seeded RANDOM; use application-provided stable hash or UDF. ID modulo is reproducible but systematic, may be biased by periodic data; not random.

</details>

<details>
<summary>156. Write the Deterministic sampling and buckets practice query.</summary>

WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6),(7),(8),(9),(10)) SELECT id FROM t WHERE id%5=0 ORDER BY id;

</details>

<details>
<summary>157. Predict Deterministic sampling and buckets fixture output.</summary>

5,10.

</details>

<details>
<summary>158. Explain Stratified fixed-count sampling and edge cases.</summary>

Partition by stratum, rank by random key and select rn&lt;=n. Returns min(n,stratum size) each; equal counts oversample small groups relative to population. For proportional quotas use group counts and explicit rounding/allocation policy; ceil per group may exceed desired total.

</details>

<details>
<summary>159. Write the Stratified fixed-count sampling practice query.</summary>

WITH t(id,g) AS (VALUES(1,'A'),(2,'A'),(3,'A'),(4,'B')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY g ORDER BY RANDOM(),id) AS rn FROM t) SELECT g,COUNT(*) FROM r WHERE rn&lt;=2 GROUP BY g ORDER BY g;

</details>

<details>
<summary>160. Predict Stratified fixed-count sampling fixture output.</summary>

A:2,B:1; identities vary.

</details>

<details>
<summary>161. Explain Weighted sampling concept and edge cases.</summary>

For positive finite weights, generate independent U in (0,1), order by -ln(U)/weight ascending and take n for weighted sequential sampling without replacement. Math functions optional in SQLite builds; use application RNG if absent. Not equivalent to multiplying random rank by weight; inclusion probabilities for n>1 not simply normalized weights. Zero/negative/NULL weights excluded by policy.

</details>

<details>
<summary>162. Write the Weighted sampling concept practice query.</summary>

WITH t(id,w,u) AS (VALUES(1,2.0,0.5),(2,1.0,0.5),(3,4.0,0.5)) SELECT id FROM t WHERE w>0 ORDER BY -LN(u)/w,id LIMIT 1;

</details>

<details>
<summary>163. Predict Weighted sampling concept fixture output.</summary>

3 for fixed illustrative U; requires LN support, actual sample needs independent U.

</details>

<details>
<summary>164. Explain Sampling bias and validation and edge cases.</summary>

Specify sampling unit, eligible population, size, replacement, seed/reproducibility and strata. Sampling after join may overweight entities with many children; select distinct entity keys first then retrieve details. Convenience first N is not random. Validate group coverage and rates; sampling does not guarantee exact population statistics.

</details>

<details>
<summary>165. Write the Sampling bias and validation practice query.</summary>

WITH e(id,k) AS (VALUES(1,'A'),(2,'A'),(3,'A'),(4,'B')),keys AS (SELECT DISTINCT k FROM e),s AS (SELECT k FROM keys ORDER BY RANDOM(),k LIMIT 1) SELECT COUNT(DISTINCT e.k) FROM e JOIN s USING(k);

</details>

<details>
<summary>166. Predict Sampling bias and validation fixture output.</summary>

1 selected entity, variable number of events.

</details>

<details>
<summary>167. Explain Index and pagination plan and edge cases.</summary>

Use index matching filters and ordering tuple, e.g. (status,ts,id). Compare EQP for deep OFFSET and keyset; both may show same index but different work. Benchmark actual execution and validate same snapshot and ordering. Avoid claiming universally faster.

</details>

<details>
<summary>168. Write the Index and pagination plan practice query.</summary>

CREATE TEMP TABLE page13_demo(id INTEGER PRIMARY KEY,ts TEXT NOT NULL,status TEXT NOT NULL); INSERT INTO page13_demo VALUES(1,'2026-01-01','paid'),(2,'2026-01-01','paid'),(3,'2026-01-02','paid'); CREATE INDEX page13_idx ON page13_demo(status,ts,id); EXPLAIN QUERY PLAN SELECT id,ts FROM page13_demo WHERE status='paid' AND (ts,id)>('2026-01-01',1) ORDER BY ts,id LIMIT 2; DROP TABLE page13_demo;

</details>

<details>
<summary>169. Predict Index and pagination plan fixture output.</summary>

Plan varies; candidate matching index; result would be IDs 2,3.

</details>