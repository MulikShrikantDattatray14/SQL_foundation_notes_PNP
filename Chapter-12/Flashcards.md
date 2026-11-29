# Chapter 12 — Interview revision flashcards

Recall before revealing.

<details>
<summary>1. What is a window function?</summary>

A calculation over rows related to the current result row.

</details>

<details>
<summary>2. Why use windows for top product per category?</summary>

They support independent per-category calculations and ranking.

</details>

<details>
<summary>3. Why does global LIMIT 1 fail for top per category?</summary>

It returns one row overall.

</details>

<details>
<summary>4. Can GROUP BY plus other SQL constructs solve top per group?</summary>

Yes; ranking windows are not the only approach.

</details>

<details>
<summary>5. What does OVER specify?</summary>

The window specification.

</details>

<details>
<summary>6. What does PARTITION BY do?</summary>

Creates independent groups of input rows.

</details>

<details>
<summary>7. What does window ORDER BY do?</summary>

Defines calculation order and peers.

</details>

<details>
<summary>8. What is a window frame?</summary>

The subset of partition rows used for a frame-sensitive calculation.

</details>

<details>
<summary>9. Does GROUP BY collapse rows?</summary>

Yes, to the grouping grain.

</details>

<details>
<summary>10. Does an aggregate window collapse its input rows?</summary>

No.

</details>

<details>
<summary>11. Can GROUP BY and windows coexist?</summary>

Yes; windows operate on the resulting grouped rows.

</details>

<details>
<summary>12. Which SQLite version introduced windows?</summary>

3.25.0.

</details>

<details>
<summary>13. How to repeat departmental maximum on every employee?</summary>

MAX(salary) OVER(PARTITION BY department).

</details>

<details>
<summary>14. How to calculate a subcategory price total?</summary>

SUM(sale_price) OVER(PARTITION BY subcategory).

</details>

<details>
<summary>15. Does sum of listed prices necessarily equal revenue?</summary>

No; transactional quantities may be required.

</details>

<details>
<summary>16. How to count customers per country retaining details?</summary>

COUNT(customer_id) OVER(PARTITION BY country).

</details>

<details>
<summary>17. What does COUNT(customer_id) ignore?</summary>

NULL IDs.

</details>

<details>
<summary>18. What does COUNT(*) count?</summary>

All rows in the window/frame.

</details>

<details>
<summary>19. How to retain order IDs with monthly counts?</summary>

COUNT(order_id) OVER(PARTITION BY STRFTIME('%Y-%m',order_date)).

</details>

<details>
<summary>20. Why not group by a unique order ID and month?</summary>

It changes the grain to individual orders.

</details>

<details>
<summary>21. Why use year-month instead of month?</summary>

Avoid merging the same month across years.

</details>

<details>
<summary>22. How are multiple partition keys combined?</summary>

One partition per distinct combination.

</details>

<details>
<summary>23. How to sum per payment and month?</summary>

SUM(total_order_amount) OVER(PARTITION BY payment_id,STRFTIME('%Y-%m',order_date)).

</details>

<details>
<summary>24. What is the reported payment 1 January total?</summary>

5930 across three orders.

</details>

<details>
<summary>25. What is the reported payment 1 February total?</summary>

2835.

</details>

<details>
<summary>26. How to preview 200 rows in SQLite?</summary>

ORDER BY a stable key LIMIT 200.

</details>

<details>
<summary>27. How to count products per brand?</summary>

COUNT(brand) OVER(PARTITION BY brand).

</details>

<details>
<summary>28. Can several window aggregates appear in SELECT?</summary>

Yes.

</details>

<details>
<summary>29. What does SUM(x) OVER() calculate?</summary>

One overall total repeated on every input row.

</details>

<details>
<summary>30. Does OVER() on a 200-row CTE see the whole source table?</summary>

No; it sees the input result.

</details>

<details>
<summary>31. Is PARTITION BY mandatory?</summary>

No.

</details>

<details>
<summary>32. Is ORDER BY mandatory for an overall aggregate window?</summary>

No.

</details>

<details>
<summary>33. What is a running sum?</summary>

Accumulated total as ordered rows or peer groups are processed.

</details>

<details>
<summary>34. What is SQLite's default ordered window frame?</summary>

RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW, EXCLUDE NO OTHERS.

</details>

<details>
<summary>35. What are peers?</summary>

Rows with equal values for all window ORDER BY expressions.

</details>

<details>
<summary>36. Does default RANGE include every current peer?</summary>

Yes.

</details>

<details>
<summary>37. Why do identical prices share the same running total?</summary>

They are peers under the default RANGE frame.

</details>

<details>
<summary>38. Price 3 followed by seventeen 5s: cumulative value at 5?</summary>

88.

</details>

<details>
<summary>39. After three 6s, what is cumulative total?</summary>

106.

</details>

<details>
<summary>40. After one 8, what is cumulative total?</summary>

114.

</details>

<details>
<summary>41. After ten 9s, what is cumulative total?</summary>

204.

</details>

<details>
<summary>42. Sales 100,500,400: running turnover?</summary>

100,600,1000.

</details>

<details>
<summary>43. How to calculate cumulative marks ordered by ID?</summary>

SUM(marks) OVER(ORDER BY id).

</details>

<details>
<summary>44. Initial marks 85,75,80,95,85: total?</summary>

420.

</details>

<details>
<summary>45. Initial ascending running totals?</summary>

85,160,240,335,420.

</details>

<details>
<summary>46. Initial descending running totals?</summary>

85,180,260,335,420.

</details>

<details>
<summary>47. Does reversing order change the final sum?</summary>

No, for the same numeric input.

</details>

<details>
<summary>48. Two ID 1 rows with 85 and 95: default running total?</summary>

180 on both rows.

</details>

<details>
<summary>49. What is the next cumulative total after ID 2 mark 75?</summary>

255.

</details>

<details>
<summary>50. What does ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW mean?</summary>

Include each ordered row from partition start through current row.

</details>

<details>
<summary>51. How to make row-by-row running total deterministic?</summary>

Use ROWS and a unique ordering tie-breaker.

</details>

<details>
<summary>52. When do default RANGE and cumulative ROWS agree?</summary>

When window order keys uniquely identify rows.

</details>

<details>
<summary>53. Does window ORDER BY guarantee final display order?</summary>

No.

</details>

<details>
<summary>54. What happens if ordered by brand rather than price?</summary>

Peer groups are based on brand, not price.

</details>

<details>
<summary>55. What does PARTITION BY subject ORDER BY subject do?</summary>

All rows of each subject are peers; subject total repeats.

</details>

<details>
<summary>56. What does PARTITION BY subject ORDER BY marks do?</summary>

Accumulates marks independently per subject in mark order.

</details>

<details>
<summary>57. What are the reconstructed English marks?</summary>

20 and 80.

</details>

<details>
<summary>58. English running totals by marks?</summary>

20,100.

</details>

<details>
<summary>59. What are reconstructed Math marks?</summary>

85,95,95.

</details>

<details>
<summary>60. Math default RANGE running totals?</summary>

85,275,275.

</details>

<details>
<summary>61. Math deterministic ROWS running totals?</summary>

85,180,275.

</details>

<details>
<summary>62. Science marks 45 and 75: running totals?</summary>

45,120.

</details>

<details>
<summary>63. What is the Data Analytics subject total?</summary>

85.

</details>

<details>
<summary>64. What is the Social Science subject total?</summary>

95.

</details>

<details>
<summary>65. What is the overall extended marks total?</summary>

675.

</details>

<details>
<summary>66. Does cumulative aggregation reset at a new partition?</summary>

Yes.

</details>

<details>
<summary>67. Why not use ORDER BY subject within a subject partition for row-wise accumulation?</summary>

All rows are peers unless another order key distinguishes them.

</details>

<details>
<summary>68. How to get daily cumulative revenue from transaction-level rows?</summary>

Aggregate to day first or explicitly choose peer-inclusive/per-row semantics.

</details>

<details>
<summary>69. Is a CTE mandatory to sort window output?</summary>

No; SQLite permits ORDER BY the output alias.

</details>

<details>
<summary>70. Why use a CTE to filter window output?</summary>

Window functions are not permitted directly in WHERE.

</details>

<details>
<summary>71. Where can SQLite window functions appear?</summary>

SELECT result expressions and ORDER BY.

</details>

<details>
<summary>72. Can SQLite use DISTINCT inside a window function?</summary>

No.

</details>

<details>
<summary>73. How does SUM treat NULL?</summary>

Ignores NULL; all-NULL frame returns NULL.

</details>

<details>
<summary>74. How are NULL partition keys grouped?</summary>

They form a partition.

</details>

<details>
<summary>75. Why not sum repeated partition totals over all detail rows?</summary>

It counts the same group total repeatedly.

</details>

<details>
<summary>76. What is the key difference between window order and output order?</summary>

Calculation order versus presentation order.

</details>

<details>
<summary>77. What was the lecture's scope?</summary>

Aggregate window functions and cumulative sums.

</details>

<details>
<summary>78. What topics were deferred?</summary>

Ranking and analytical window functions.

</details>

<details>
<summary>79. What is the interview workflow?</summary>

Identify grain, aggregate, partition, order, frame, tie-breaker and verify output.

</details>

[Interactive](Flashcards.html) · [Notes](Notes.md) · [Index](../README.md)


## Supplement — Advanced window frames

<details>
<summary>80. Explain Partition, order and frame and its edge cases.</summary>

PARTITION BY defines group, ORDER BY logical sequence, frame selects subset per current row. ROWS counts positions; RANGE uses ordering values and peers; GROUPS counts peer groups. Frames never cross partitions. Final ORDER BY is separate.

</details>

<details>
<summary>81. Write the Partition, order and frame practice query.</summary>

WITH t(id,x) AS (VALUES(1,100),(2,200),(3,300),(4,400),(5,500)) SELECT id,SUM(x) OVER(ORDER BY id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) FROM t ORDER BY id;

</details>

<details>
<summary>82. Predict Partition, order and frame fixture output.</summary>

100,300,600,900,1200.

</details>

<details>
<summary>83. Explain Default frame and peers and its edge cases.</summary>

With ORDER BY and no explicit frame, default is RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE NO OTHERS. Without ORDER BY all rows are peers and default includes full partition. Peer equality uses all window ordering terms. ROWS needs stable unique tie breaker for deterministic positional calculations.

</details>

<details>
<summary>84. Write the Default frame and peers practice query.</summary>

WITH t(id,k,x) AS (VALUES(1,10,100),(2,10,200),(3,20,300),(4,40,400)) SELECT id,SUM(x) OVER(ORDER BY k),SUM(x) OVER(ORDER BY k,id ROWS UNBOUNDED PRECEDING) FROM t ORDER BY id;

</details>

<details>
<summary>85. Predict Default frame and peers fixture output.</summary>

Default 300,300,600,1000; ROWS 100,300,600,1000.

</details>

<details>
<summary>86. Explain ROWS versus RANGE versus GROUPS and its edge cases.</summary>

ROWS offsets count rows; GROUPS offsets count peer groups. Numeric offset RANGE requires exactly one ORDER BY expression in SQLite. For ascending numeric k, RANGE n PRECEDING starts at k-n; descending reverses direction. Non-numeric RANGE offset uses IS-based peer boundary rather than calendar distance. Offsets nonnegative constant numeric; ROWS/GROUPS require integers.

</details>

<details>
<summary>87. Write the ROWS versus RANGE versus GROUPS practice query.</summary>

WITH t(id,k,x) AS (VALUES(1,10,100),(2,10,200),(3,20,300),(4,40,400)) SELECT id,SUM(x) OVER(ORDER BY k,id ROWS BETWEEN 1 PRECEDING AND CURRENT ROW),SUM(x) OVER(ORDER BY k RANGE BETWEEN 10 PRECEDING AND CURRENT ROW),SUM(x) OVER(ORDER BY k GROUPS BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t ORDER BY id;

</details>

<details>
<summary>88. Predict ROWS versus RANGE versus GROUPS fixture output.</summary>

ROWS 100,300,500,700; RANGE 300,300,600,400; GROUPS 300,300,600,700.

</details>

<details>
<summary>89. Explain Frame boundaries and its edge cases.</summary>

UNBOUNDED PRECEDING begins partition; n PRECEDING looks backward; CURRENT ROW includes current position for ROWS or peers for RANGE/GROUPS; n FOLLOWING looks forward; UNBOUNDED FOLLOWING ends partition. End boundary cannot precede start in boundary-type ordering. UNBOUNDED FOLLOWING cannot start; UNBOUNDED PRECEDING cannot end. Frames clipped to partition; may be empty. Single boundary defaults end CURRENT ROW.

</details>

<details>
<summary>90. Write the Frame boundaries practice query.</summary>

WITH t(id,x) AS (VALUES(1,10),(2,20),(3,30)) SELECT id,SUM(x) OVER(ORDER BY id ROWS BETWEEN 1 PRECEDING AND 1 PRECEDING),SUM(x) OVER(ORDER BY id ROWS BETWEEN 1 FOLLOWING AND UNBOUNDED FOLLOWING) FROM t ORDER BY id;

</details>

<details>
<summary>91. Predict Frame boundaries fixture output.</summary>

Previous only NULL,10,20; future 50,30,NULL.

</details>

<details>
<summary>92. Explain Moving average and complete frames and its edge cases.</summary>

AVG over last N rows includes available records and skips NULL. Use COUNT(*) to require N rows and COUNT(value) to require N known observations. Compute before filtering report period if earlier history required.

</details>

<details>
<summary>93. Write the Moving average and complete frames practice query.</summary>

WITH t(id,x) AS (VALUES(1,100),(2,200),(3,NULL),(4,400),(5,500),(6,600)) SELECT id,AVG(x) OVER w AS partial_avg,CASE WHEN COUNT(x) OVER w=3 THEN AVG(x) OVER w END AS complete_avg FROM t WINDOW w AS (ORDER BY id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) ORDER BY id;

</details>

<details>
<summary>94. Predict Moving average and complete frames fixture output.</summary>

Partial 100,150,150,300,450,500; complete NULL until row6, then 500.

</details>

<details>
<summary>95. Explain Calendar-time rolling windows and its edge cases.</summary>

ROWS 6 PRECEDING means seven records, not seven days. Aggregate at daily grain and use RANGE BETWEEN 6 PRECEDING AND CURRENT ROW ORDER BY JULIANDAY(day) for seven calendar dates on normalized date values. Missing days absent; use date spine if output needs missing days or zero-day average. For timestamps use numeric epoch and explicit duration/boundary policy.

</details>

<details>
<summary>96. Write the Calendar-time rolling windows practice query.</summary>

WITH t(d,x) AS (VALUES('2026-01-01',100),('2026-01-02',200),('2026-01-08',300),('2026-01-09',400)) SELECT d,SUM(x) OVER(ORDER BY JULIANDAY(d) RANGE BETWEEN 6 PRECEDING AND CURRENT ROW) AS rolling FROM t ORDER BY d;

</details>

<details>
<summary>97. Predict Calendar-time rolling windows fixture output.</summary>

100,300,500,700.

</details>

<details>
<summary>98. Explain Centered and forward-looking windows and its edge cases.</summary>

ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING includes neighbors and current row; future-only frame begins 1 FOLLOWING. For forecasting features avoid future leakage. MIN/MAX over frame produce rolling extrema.

</details>

<details>
<summary>99. Write the Centered and forward-looking windows practice query.</summary>

WITH t(id,x) AS (VALUES(1,10),(2,20),(3,30),(4,40)) SELECT id,AVG(x) OVER(ORDER BY id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING),MAX(x) OVER(ORDER BY id ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) FROM t ORDER BY id;

</details>

<details>
<summary>100. Predict Centered and forward-looking windows fixture output.</summary>

Centered 15,20,30,35; max 20,30,40,40.

</details>

<details>
<summary>101. Explain EXCLUDE clause and its edge cases.</summary>

SQLite 3.28+ supports GROUPS, EXCLUDE and numeric RANGE offsets. EXCLUDE NO OTHERS default; CURRENT ROW removes current record; GROUP removes current and all peers; TIES removes other peers but keeps current if present. GROUP/TIES peer definition uses ORDER BY values even for ROWS frame; without ORDER BY all are peers. Exclusion never adds rows outside original frame.

</details>

<details>
<summary>102. Write the EXCLUDE clause practice query.</summary>

WITH t(id,k,x) AS (VALUES(1,10,100),(2,10,200),(3,20,300)) SELECT id,SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE NO OTHERS),SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE CURRENT ROW),SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE GROUP),SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE TIES) FROM t ORDER BY id;

</details>

<details>
<summary>103. Predict EXCLUDE clause fixture output.</summary>

Rows: (1,300,200,NULL,100),(2,300,100,NULL,200),(3,600,300,300,600).

</details>

<details>
<summary>104. Explain Leave-one-out statistics and its edge cases.</summary>

Use full partition frame EXCLUDE CURRENT ROW to compare current observation to other members. Singleton gives empty frame, AVG NULL. NULL current values are excluded but do not affect known-value AVG anyway.

</details>

<details>
<summary>105. Write the Leave-one-out statistics practice query.</summary>

WITH t(id,d,x) AS (VALUES(1,'A',10),(2,'A',20),(3,'A',30),(4,'B',40)) SELECT id,AVG(x) OVER(PARTITION BY d ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING EXCLUDE CURRENT ROW) FROM t ORDER BY id;

</details>

<details>
<summary>106. Predict Leave-one-out statistics fixture output.</summary>

25,20,15,NULL.

</details>

<details>
<summary>107. Explain Named windows and chaining and its edge cases.</summary>

WINDOW after HAVING before ORDER BY. Define shared partition and ordering, then inherit with OVER(base ROWS ...). Derived window cannot add PARTITION BY; cannot override base ORDER BY; base must have no frame for chaining. OVER name can use a fully framed named window directly. Named windows improve readability, not guaranteed physical performance.

</details>

<details>
<summary>108. Write the Named windows and chaining practice query.</summary>

WITH t(id,d,x) AS (VALUES(1,'A',10),(2,'A',20),(3,'A',30)) SELECT id,SUM(x) OVER(w ROWS UNBOUNDED PRECEDING),AVG(x) OVER(w ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t WINDOW w AS (PARTITION BY d ORDER BY id) ORDER BY id;

</details>

<details>
<summary>109. Predict Named windows and chaining fixture output.</summary>

Running 10,30,60; avg 10,15,25.

</details>

<details>
<summary>110. Explain Frame-sensitive versus frame-insensitive functions and its edge cases.</summary>

Aggregate windows and FIRST_VALUE, LAST_VALUE, NTH_VALUE respect frame. LAG, LEAD, ROW_NUMBER, RANK, DENSE_RANK, NTILE, PERCENT_RANK, CUME_DIST ignore frame in SQLite. LAST_VALUE default often returns current peer's last value, not final partition value; use full frame and stable ordering. NTH_VALUE returns NULL when frame has too few rows.

</details>

<details>
<summary>111. Write the Frame-sensitive versus frame-insensitive functions practice query.</summary>

WITH t(id,x) AS (VALUES(1,10),(2,20),(3,30)) SELECT id,LAST_VALUE(x) OVER(ORDER BY id),LAST_VALUE(x) OVER(ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING),LAG(x) OVER(ORDER BY id ROWS BETWEEN CURRENT ROW AND CURRENT ROW) FROM t ORDER BY id;

</details>

<details>
<summary>112. Predict Frame-sensitive versus frame-insensitive functions fixture output.</summary>

Default last 10,20,30; full last 30,30,30; lag NULL,10,20.

</details>

<details>
<summary>113. Explain Conditional rolling aggregates and its edge cases.</summary>

FILTER applies to aggregate window inputs but not frame membership. Last 3 rows filtered to paid does not mean last 3 paid rows. For last 3 paid transactions, filter first in separate CTE and join result back if all rows needed. SQLite window DISTINCT not supported.

</details>

<details>
<summary>114. Write the Conditional rolling aggregates practice query.</summary>

WITH t(id,s,x) AS (VALUES(1,'paid',10),(2,'failed',20),(3,'paid',30),(4,'paid',40)) SELECT id,SUM(x) FILTER(WHERE s='paid') OVER(ORDER BY id ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t ORDER BY id;

</details>

<details>
<summary>115. Predict Conditional rolling aggregates fixture output.</summary>

10,10,30,70.

</details>

<details>
<summary>116. Explain Rolling distinct counts and its edge cases.</summary>

SQLite disallows COUNT(DISTINCT x) OVER. For rolling distinct users per calendar date, build report date spine and join events in half-open or inclusive date range, then GROUP BY report date and COUNT DISTINCT. First-occurrence cumulative trick works for expanding distinct only, not sliding distinct with expiration.

</details>

<details>
<summary>117. Write the Rolling distinct counts practice query.</summary>

WITH days(d) AS (VALUES('2026-01-02'),('2026-01-03'),('2026-01-04')),e(d,u) AS (VALUES('2026-01-01',1),('2026-01-02',1),('2026-01-03',2)) SELECT days.d,COUNT(DISTINCT e.u) FROM days LEFT JOIN e ON e.d>=DATE(days.d,'-1 day') AND e.d&lt;=days.d GROUP BY days.d ORDER BY days.d;

</details>

<details>
<summary>118. Predict Rolling distinct counts fixture output.</summary>

1,2,1.

</details>

<details>
<summary>119. Explain Running balance and prior cumulative value and its edge cases.</summary>

Explicit ROWS with unique sequence supports deterministic running sums. Prior balance uses frame ending 1 PRECEDING, empty first result NULL; COALESCE zero only if opening balance zero. Threshold crossing compares current and previous balances; signed amounts may cross multiple times.

</details>

<details>
<summary>120. Write the Running balance and prior cumulative value practice query.</summary>

WITH t(id,x) AS (VALUES(1,40),(2,30),(3,-20),(4,60)),b AS (SELECT id,SUM(x) OVER(ORDER BY id ROWS UNBOUNDED PRECEDING) AS bal,COALESCE(SUM(x) OVER(ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING),0) AS prior FROM t) SELECT id,bal FROM b WHERE prior&lt;60 AND bal>=60 ORDER BY id;

</details>

<details>
<summary>121. Predict Running balance and prior cumulative value fixture output.</summary>

IDs 2 and 4; balances 70 and 110.

</details>

<details>
<summary>122. Explain Filtering and reporting boundaries and its edge cases.</summary>

Window calculations see only rows surviving WHERE/GROUP BY/HAVING in same query. Compute historical rolling metric in CTE before report-date filter. Preaggregate to correct grain, use stable ordering, define missing days and NULL policy. No universal performance claim.

</details>

<details>
<summary>123. Write the Filtering and reporting boundaries practice query.</summary>

WITH t(d,x) AS (VALUES('2026-01-01',10),('2026-01-02',20),('2026-01-03',30)),w AS (SELECT d,SUM(x) OVER(ORDER BY d ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS rolling FROM t) SELECT * FROM w WHERE d>='2026-01-02' ORDER BY d;

</details>

<details>
<summary>124. Predict Filtering and reporting boundaries fixture output.</summary>

Jan2 30, Jan3 50.

</details>