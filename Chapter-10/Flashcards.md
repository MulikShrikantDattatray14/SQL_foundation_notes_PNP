# Chapter 10 — Interview revision flashcards

Recall before revealing each answer.

<details>
<summary>1. What does CASE do?</summary>

Evaluates conditions and returns a corresponding value.

</details>

<details>
<summary>2. Is CASE a procedural IF-ELSE statement?</summary>

No, it is a conditional SQL expression.

</details>

<details>
<summary>3. Which keyword starts a CASE expression?</summary>

CASE.

</details>

<details>
<summary>4. What does WHEN specify?</summary>

A condition to evaluate.

</details>

<details>
<summary>5. What does THEN specify?</summary>

The value returned when the associated condition is true.

</details>

<details>
<summary>6. What does ELSE specify?</summary>

The fallback when no WHEN is true.

</details>

<details>
<summary>7. What closes CASE?</summary>

END.

</details>

<details>
<summary>8. Is END mandatory?</summary>

Yes.

</details>

<details>
<summary>9. Is ELSE mandatory?</summary>

No; omitted ELSE defaults to NULL.

</details>

<details>
<summary>10. What if two WHEN conditions are true?</summary>

The first true WHEN determines the returned value.

</details>

<details>
<summary>11. Does CASE in SELECT permanently add a table column?</summary>

No; it creates a calculated output value.

</details>

<details>
<summary>12. How do you name a CASE result column?</summary>

Use END AS alias_name.

</details>

<details>
<summary>13. What are the five English vowels?</summary>

A, E, I, O, U.

</details>

<details>
<summary>14. How does the classroom classify a name beginning with a vowel?</summary>

V; otherwise C.

</details>

<details>
<summary>15. How do you extract a first character in SQLite?</summary>

SUBSTR(first_name,1,1).

</details>

<details>
<summary>16. Why use UPPER in vowel matching?</summary>

To normalise ASCII letter case.

</details>

<details>
<summary>17. Does SQLite LIKE support SQL Server bracket character classes?</summary>

No.

</details>

<details>
<summary>18. Which SQLite operator supports bracket character classes?</summary>

GLOB.

</details>

<details>
<summary>19. Which wildcard represents any sequence in GLOB?</summary>

*.

</details>

<details>
<summary>20. Which wildcard represents any sequence in LIKE?</summary>

%.

</details>

<details>
<summary>21. Is GLOB case-sensitive?</summary>

Yes.

</details>

<details>
<summary>22. What is the problem with ELSE C on invalid names?</summary>

NULL, blanks and nonalphabetic names may be misclassified as consonants.

</details>

<details>
<summary>23. How can missing names be identified?</summary>

first_name IS NULL OR TRIM(first_name)=''.

</details>

<details>
<summary>24. What SQLite function measures email length?</summary>

LENGTH(email).

</details>

<details>
<summary>25. What email length is Long email?</summary>

Greater than 10.

</details>

<details>
<summary>26. What email length is Short email?</summary>

Less than 10.

</details>

<details>
<summary>27. What email length is Medium email?</summary>

Exactly 10 for non-NULL lengths.

</details>

<details>
<summary>28. What happens to NULL email in the original two-WHEN solution?</summary>

It falls through to ELSE Medium email.

</details>

<details>
<summary>29. How do you handle NULL emails explicitly?</summary>

Add WHEN email IS NULL THEN 'Unknown'.

</details>

<details>
<summary>30. Can one SELECT contain multiple CASE expressions?</summary>

Yes; each produces its own calculated value.

</details>

<details>
<summary>31. How do you require both first and last names to start with vowels?</summary>

Combine the two vowel conditions using AND.

</details>

<details>
<summary>32. What does OR require?</summary>

At least one operand to be true.

</details>

<details>
<summary>33. How does the derived-table approach count categories?</summary>

Create a CASE flag, then GROUP BY flag and COUNT(customer_id).

</details>

<details>
<summary>34. What counts did the instructor report for consonants and vowels?</summary>

429 consonants and 97 vowels; original data unavailable.

</details>

<details>
<summary>35. What is conditional aggregation?</summary>

Aggregating values selected according to conditions.

</details>

<details>
<summary>36. Where does CASE go in a conditional COUNT?</summary>

Inside COUNT(...).

</details>

<details>
<summary>37. What does COUNT(expression) ignore?</summary>

NULL values.

</details>

<details>
<summary>38. Does COUNT ignore zero?</summary>

No; zero is non-NULL.

</details>

<details>
<summary>39. What does COUNT(*) count?</summary>

All input rows.

</details>

<details>
<summary>40. What does COUNT(0) count?</summary>

Every input row.

</details>

<details>
<summary>41. What does COUNT(NULL) return?</summary>

Zero.

</details>

<details>
<summary>42. Why is COUNT(CASE WHEN condition THEN 1 ELSE 0 END) wrong for matches?</summary>

Both 1 and 0 are counted, so it counts every input row.

</details>

<details>
<summary>43. What is a correct conditional count pattern?</summary>

COUNT(CASE WHEN condition THEN 1 END).

</details>

<details>
<summary>44. What can replace THEN 1 in COUNT for non-NULL customer IDs?</summary>

THEN customer_id.

</details>

<details>
<summary>45. What is the equivalent SUM-based count pattern?</summary>

SUM(CASE WHEN condition THEN 1 ELSE 0 END).

</details>

<details>
<summary>46. How do COUNT and SUM differ on empty input?</summary>

COUNT returns zero; SUM returns NULL.

</details>

<details>
<summary>47. How can empty SUM be converted to zero?</summary>

COALESCE(SUM(...),0).

</details>

<details>
<summary>48. How do you count unique qualifying customers?</summary>

COUNT(DISTINCT CASE WHEN condition THEN customer_id END).

</details>

<details>
<summary>49. Does NULL NOT IN a vowel list evaluate true?</summary>

No; it evaluates unknown.

</details>

<details>
<summary>50. Why can original flag counts differ from conditional IN/NOT IN counts?</summary>

The ELSE C flag includes NULL names, whereas IN and NOT IN conditions exclude them.

</details>

<details>
<summary>51. What shape does GROUP BY flag produce?</summary>

One row per observed category.

</details>

<details>
<summary>52. What shape does conditional COUNT without GROUP BY produce?</summary>

One aggregate row containing separate category columns.

</details>

<details>
<summary>53. Does a missing category always produce a GROUP BY row?</summary>

No.

</details>

<details>
<summary>54. What does conditional COUNT return for no matches in an existing group?</summary>

Zero.

</details>

<details>
<summary>55. Which source column is used for the monthly classroom count?</summary>

date_entered.

</details>

<details>
<summary>56. How do you extract month in SQLite?</summary>

STRFTIME('%m',date_entered).

</details>

<details>
<summary>57. How do you avoid combining months from different years?</summary>

Group by STRFTIME('%Y-%m',date_entered).

</details>

<details>
<summary>58. Why does monthly analysis require GROUP BY?</summary>

It needs a separate aggregate result for each month.

</details>

<details>
<summary>59. Can SQLite generally group by SELECT aliases?</summary>

Yes, but repeating the expression improves portability and avoids ambiguity.

</details>

<details>
<summary>60. What can NULL date_entered produce?</summary>

A NULL month group.

</details>

<details>
<summary>61. What are the four payment-data columns?</summary>

transaction_date, merchant, amount, payment_mode.

</details>

<details>
<summary>62. What is the target grain of the merchant question?</summary>

One row per merchant.

</details>

<details>
<summary>63. What is the stated cash total for Merchant 1?</summary>

250 from cash amounts 150 and 100.

</details>

<details>
<summary>64. What is the stated online total for Merchant 1?</summary>

500.

</details>

<details>
<summary>65. How do you calculate online totals per merchant?</summary>

SUM(CASE WHEN payment_mode='Online' THEN amount ELSE 0 END), grouped by merchant.

</details>

<details>
<summary>66. How do you calculate cash totals per merchant?</summary>

SUM(CASE WHEN payment_mode='Cash' THEN amount ELSE 0 END), grouped by merchant.

</details>

<details>
<summary>67. Why use ELSE 0 with SUM?</summary>

It contributes zero for nonmatching rows.

</details>

<details>
<summary>68. Does SUM count zero values?</summary>

No; SUM adds numeric values.

</details>

<details>
<summary>69. What can ELSE NULL yield when a merchant has no matching mode?</summary>

NULL for that conditional SUM.

</details>

<details>
<summary>70. Should a NULL matching amount always be replaced by zero?</summary>

No; decide based on whether missing amount means unknown or zero.

</details>

<details>
<summary>71. Why not GROUP BY merchant,payment_mode for the requested pivot?</summary>

It returns separate rows per mode instead of separate columns.

</details>

<details>
<summary>72. What is pivoting in this context?</summary>

Turning category values from rows into separate output columns.

</details>

<details>
<summary>73. Does SQLite have a native SQL Server-style PIVOT clause?</summary>

No; conditional aggregation is a common alternative.

</details>

<details>
<summary>74. What did the instructor say about DECODE?</summary>

He had not used it and recommended CASE.

</details>

<details>
<summary>75. Is Oracle DECODE a built-in SQLite function?</summary>

No.

</details>

<details>
<summary>76. Is conditional aggregation universally faster than derived-table grouping?</summary>

No; compare equivalent requirements and execution plans.

</details>

<details>
<summary>77. What command inspects a SQLite query plan?</summary>

EXPLAIN QUERY PLAN.

</details>

<details>
<summary>78. What are the input columns in the student marks problem?</summary>

student_id, subject, marks.

</details>

<details>
<summary>79. What is the output grain of the student question?</summary>

One row per student.

</details>

<details>
<summary>80. Which subjects become output columns?</summary>

English, Math and Science.

</details>

<details>
<summary>81. What is student 1001's stated Math mark?</summary>

85.

</details>

<details>
<summary>82. Why does AVG(CASE WHEN subject='Math' THEN marks ELSE 0 END) fail?</summary>

Unrelated subject rows contribute zero and inflate the denominator.

</details>

<details>
<summary>83. How can SUM recover a single subject mark?</summary>

SUM(CASE WHEN subject='Math' THEN marks ELSE 0 END), assuming one matching mark.

</details>

<details>
<summary>84. Why can MAX also recover a subject mark?</summary>

The only matching mark is necessarily the maximum.

</details>

<details>
<summary>85. What is a NULL-preserving MAX pivot pattern?</summary>

MAX(CASE WHEN subject='Math' THEN marks END).

</details>

<details>
<summary>86. What is the risk of ELSE 0 for missing subjects?</summary>

It may incorrectly imply an actual mark of zero.

</details>

<details>
<summary>87. What happens to repeated subject marks with SUM?</summary>

They are added.

</details>

<details>
<summary>88. What happens to repeated subject marks with MAX?</summary>

The highest non-NULL mark is returned.

</details>

<details>
<summary>89. What happens to repeated subject marks with AVG and ELSE NULL?</summary>

The matching non-NULL marks are averaged.

</details>

<details>
<summary>90. How do you detect duplicate student-subject records?</summary>

GROUP BY student_id,subject HAVING COUNT(*)>1.

</details>

<details>
<summary>91. What determines the correct aggregate?</summary>

The intended business metric and source/output grain.

</details>

<details>
<summary>92. Which third CASE application was deferred?</summary>

ORDER BY with CASE WHEN.

</details>

<details>
<summary>93. Were PIVOT and UNPIVOT taught in detail?</summary>

No, only mentioned for a future class.

</details>

[Interactive version](Flashcards.html) · [Notes](Notes.md) · [Index](../README.md)


## Supplement — Advanced conditional aggregation

<details>
<summary>94. Explain Advanced CASE and priority, including edge cases.</summary>

Simple CASE uses equality matching; searched CASE handles predicates. First true branch wins. Explicitly handle missing and invalid inputs. SQLite CASE uses lazy branch evaluation; don't generalize to all expression evaluation in other engines.

</details>

<details>
<summary>95. Write the Advanced CASE and priority practice query independently.</summary>

WITH t(a) AS (VALUES(12000),(5000),(1000),(0),(NULL),(-1)) SELECT a,CASE WHEN a IS NULL OR a&lt;0 THEN 'Unknown' WHEN a>=10000 THEN 'Platinum' WHEN a>=5000 THEN 'Gold' WHEN a>=1000 THEN 'Silver' ELSE 'Basic' END FROM t;

</details>

<details>
<summary>96. Predict Advanced CASE and priority fixture output.</summary>

Platinum, Gold, Silver, Basic, Unknown, Unknown.

</details>

<details>
<summary>97. Explain ORDER BY CASE, including edge cases.</summary>

Map business priority to numeric keys; specify ELSE and stable unique tie-breaker. Conditional secondary ordering can use separate CASE expressions with ASC/DESC.

</details>

<details>
<summary>98. Write the ORDER BY CASE practice query independently.</summary>

WITH t(id,p) AS (VALUES(101,'Medium'),(102,'Low'),(103,'Critical'),(104,'High'),(105,'Critical')) SELECT id,p FROM t ORDER BY CASE p WHEN 'Critical' THEN 1 WHEN 'High' THEN 2 WHEN 'Medium' THEN 3 WHEN 'Low' THEN 4 ELSE 5 END,id;

</details>

<details>
<summary>99. Predict ORDER BY CASE fixture output.</summary>

103,105,104,101,102.

</details>

<details>
<summary>100. Explain Conditional secondary sorting, including edge cases.</summary>

Order groups first, then sort each group's dates in its required direction using separate CASE expressions. ISO dates assumed; explicitly handle NULL dates if relevant.

</details>

<details>
<summary>101. Write the Conditional secondary sorting practice query independently.</summary>

WITH t(id,s,d) AS (VALUES(1,'Pending','2026-01-03'),(2,'Pending','2026-01-01'),(3,'Completed','2026-01-01'),(4,'Completed','2026-01-04')) SELECT id FROM t ORDER BY CASE s WHEN 'Pending' THEN 1 WHEN 'Completed' THEN 2 ELSE 3 END,CASE WHEN s='Pending' THEN d END ASC,CASE WHEN s='Completed' THEN d END DESC,id;

</details>

<details>
<summary>102. Predict Conditional secondary sorting fixture output.</summary>

2,1,4,3.

</details>

<details>
<summary>103. Explain Aggregate FILTER, including edge cases.</summary>

SQLite 3.30+ supports aggregate FILTER (WHERE predicate). It restricts only that aggregate, unlike query WHERE. COUNT(*) FILTER equals COUNT(CASE WHEN predicate THEN 1 END). SUM(x) FILTER equals SUM(CASE WHEN predicate THEN x END); ELSE 0 changes missingness. AVG likewise omits nonmatching rows. FILTER works with aggregate window functions, not built-in ranking functions.

</details>

<details>
<summary>104. Write the Aggregate FILTER practice query independently.</summary>

WITH t(s,a) AS (VALUES('paid',100),('failed',50),('paid',NULL),('pending',20)) SELECT COUNT(*) AS n,COUNT(*) FILTER(WHERE s='paid') AS paid,COUNT(a) FILTER(WHERE s='paid') AS known_paid,SUM(a) FILTER(WHERE s='paid') AS paid_amount,AVG(a) FILTER(WHERE s='paid') AS paid_avg FROM t;

</details>

<details>
<summary>105. Predict Aggregate FILTER fixture output.</summary>

4,2,1,100,100.

</details>

<details>
<summary>106. Explain Conditional distinct counts and denominator grain, including edge cases.</summary>

COUNT(DISTINCT CASE WHEN predicate THEN user_id END) counts qualifying distinct known users. User-level conversion denominator must use users, not events. Distinct categories may overlap, so their counts or shares need not add to total. Explicit NULL identifier policy.

</details>

<details>
<summary>107. Write the Conditional distinct counts and denominator grain practice query independently.</summary>

WITH t(u,s) AS (VALUES(1,'view'),(1,'buy'),(1,'buy'),(2,'view'),(3,'view')) SELECT COUNT(DISTINCT u),COUNT(DISTINCT u) FILTER(WHERE s='buy'),100.0*COUNT(DISTINCT u) FILTER(WHERE s='buy')/NULLIF(COUNT(DISTINCT u),0) FROM t;

</details>

<details>
<summary>108. Predict Conditional distinct counts and denominator grain fixture output.</summary>

3,1,33.333... percent.

</details>

<details>
<summary>109. Explain Multiple conditions and metric eligibility, including edge cases.</summary>

Count qualifying numerator and eligible denominator independently. Failed attempts among finalised attempts excludes pending and unknown statuses. Avoid denominator mismatch; conditional COUNT counts zero too when ELSE 0 used.

</details>

<details>
<summary>110. Write the Multiple conditions and metric eligibility practice query independently.</summary>

WITH t(s) AS (VALUES('success'),('success'),('failed'),('pending'),(NULL)) SELECT COUNT(*) FILTER(WHERE s='failed') AS failures,COUNT(*) FILTER(WHERE s IN ('success','failed')) AS eligible,100.0*COUNT(*) FILTER(WHERE s='failed')/NULLIF(COUNT(*) FILTER(WHERE s IN ('success','failed')),0) AS failure_pct FROM t;

</details>

<details>
<summary>111. Predict Multiple conditions and metric eligibility fixture output.</summary>

1,3,33.333... percent.

</details>

<details>
<summary>112. Explain Percentage of total and within group, including edge cases.</summary>

Aggregate to category grain then use SUM(total) OVER() for overall denominator or PARTITION BY parent for group denominator. Calculate unrounded share, round only presentation. Zero total gives NULL; negative values may make share interpretation unsuitable.

</details>

<details>
<summary>113. Write the Percentage of total and within group practice query independently.</summary>

WITH t(d,p,a) AS (VALUES('A','X',30),('A','Y',70),('B','X',100)),g AS (SELECT d,p,SUM(a) AS total FROM t GROUP BY d,p) SELECT d,p,total,100.0*total/NULLIF(SUM(total) OVER(),0) AS overall_pct,100.0*total/NULLIF(SUM(total) OVER(PARTITION BY d),0) AS dept_pct FROM g ORDER BY d,p;

</details>

<details>
<summary>114. Predict Percentage of total and within group fixture output.</summary>

A X:15%,30%; A Y:35%,70%; B X:50%,100%.

</details>

<details>
<summary>115. Explain HAVING multiple conditional requirements, including edge cases.</summary>

Group at entity grain, then test conditions using independent conditional aggregates. WHERE before grouping may erase evidence needed by other conditions.

</details>

<details>
<summary>116. Write the HAVING multiple conditional requirements practice query independently.</summary>

WITH t(u,p) AS (VALUES(1,'A'),(1,'B'),(2,'A'),(3,'B'),(3,'C')) SELECT u FROM t GROUP BY u HAVING COUNT(*) FILTER(WHERE p='A')>0 AND COUNT(*) FILTER(WHERE p='B')>0 AND COUNT(*) FILTER(WHERE p='C')=0;

</details>

<details>
<summary>117. Predict HAVING multiple conditional requirements fixture output.</summary>

1.

</details>

<details>
<summary>118. Explain Pivot and missing categories, including edge cases.</summary>

Static pivot uses conditional aggregates; select SUM for additive amounts or MAX for single known value at validated unique grain. FILTER or omitted ELSE preserves missing category as NULL; zero fallback is a business choice. Distinguish missing row, NULL amount and actual zero with conditional counts.

</details>

<details>
<summary>119. Write the Pivot and missing categories practice query independently.</summary>

WITH t(u,p,a) AS (VALUES(1,'cash',100),(1,'online',NULL),(2,'cash',0)),g AS (SELECT u,SUM(a) FILTER(WHERE p='cash') AS cash,SUM(a) FILTER(WHERE p='online') AS online,COUNT(*) FILTER(WHERE p='online') AS online_rows,COUNT(a) FILTER(WHERE p='online') AS online_known FROM t GROUP BY u) SELECT * FROM g ORDER BY u;

</details>

<details>
<summary>120. Predict Pivot and missing categories fixture output.</summary>

1:100,NULL,1,0; 2:0,NULL,0,0.

</details>

<details>
<summary>121. Explain Unpivot and dynamic categories, including edge cases.</summary>

UNION ALL turns named columns into metric rows, preserves duplicates and NULLs. Filter NULL only by requirement. Static SQL cannot create arbitrary output columns from data values; generate validated/quoted SQL in application or use long-form/JSON output. Never concatenate untrusted identifiers into SQL.

</details>

<details>
<summary>122. Write the Unpivot and dynamic categories practice query independently.</summary>

WITH t(id,jan,feb) AS (VALUES(1,100,NULL),(2,0,200)) SELECT id,'Jan' AS month,jan AS amount FROM t UNION ALL SELECT id,'Feb',feb FROM t ORDER BY id,month;

</details>

<details>
<summary>123. Predict Unpivot and dynamic categories fixture output.</summary>

Four rows; id1 Feb NULL; id2 Jan zero.

</details>

<details>
<summary>124. Explain Subtotals, ROLLUP and GROUPING SETS, including edge cases.</summary>

SQLite core lacks ROLLUP, CUBE and GROUPING SETS. Emulate with UNION ALL and explicit level labels; actual NULL group keys must be distinguishable from subtotal placeholder NULL. ROLLUP hierarchical prefixes, CUBE all subsets, GROUPING SETS chosen subsets. Avoid summing detail and subtotal rows together.

</details>

<details>
<summary>125. Write the Subtotals, ROLLUP and GROUPING SETS practice query independently.</summary>

WITH t(d,p,a) AS (VALUES('A','X',30),('A','Y',70),('B','X',100),(NULL,'X',10)) SELECT 'detail' AS level,d,p,SUM(a) AS total FROM t GROUP BY d,p UNION ALL SELECT 'department',d,NULL,SUM(a) FROM t GROUP BY d UNION ALL SELECT 'grand',NULL,NULL,SUM(a) FROM t;

</details>

<details>
<summary>126. Predict Subtotals, ROLLUP and GROUPING SETS fixture output.</summary>

Four detail rows, three department subtotals, grand total 210.

</details>

<details>
<summary>127. Explain Conditional window aggregation, including edge cases.</summary>

Aggregate FILTER can precede OVER; conditional sums over ordered ROWS frames retain detail grain. Include stable tie-breaker; use COALESCE only if missing qualifying amounts should be zero. Window DISTINCT unsupported in SQLite.

</details>

<details>
<summary>128. Write the Conditional window aggregation practice query independently.</summary>

WITH t(id,s,a) AS (VALUES(1,'failed',50),(2,'paid',100),(3,'paid',20),(4,'failed',30)) SELECT id,SUM(a) FILTER(WHERE s='paid') OVER(ORDER BY id ROWS UNBOUNDED PRECEDING) AS running_paid FROM t ORDER BY id;

</details>

<details>
<summary>129. Predict Conditional window aggregation fixture output.</summary>

NULL,100,120,120.

</details>

<details>
<summary>130. Explain Boolean sums and empty inputs, including edge cases.</summary>

SQLite comparisons yield 1,0,NULL. SUM(predicate) can count true comparisons but returns NULL when all comparisons unknown or input empty. COUNT(*) FILTER returns zero. Explicit CASE improves portability. GROUP BY empty input gives no groups; use dimension spine for expected categories.

</details>

<details>
<summary>131. Write the Boolean sums and empty inputs practice query independently.</summary>

WITH t(x) AS (VALUES(NULL),(NULL)) SELECT SUM(x>0),COUNT(*) FILTER(WHERE x>0),SUM(CASE WHEN x>0 THEN 1 ELSE 0 END) FROM t;

</details>

<details>
<summary>132. Predict Boolean sums and empty inputs fixture output.</summary>

NULL,0,0.

</details>

<details>
<summary>133. Explain Weighted conditional ratios, including edge cases.</summary>

Divide sums at matching observation grain, not average of per-row ratios unless equal weighting intended. Include only eligible rows with known numerator and denominator; handle zero denominator explicitly.

</details>

<details>
<summary>134. Write the Weighted conditional ratios practice query independently.</summary>

WITH t(s,success,attempts) AS (VALUES('A',1,2),('A',9,10),('B',1,1)) SELECT 100.0*SUM(success) FILTER(WHERE s='A')/NULLIF(SUM(attempts) FILTER(WHERE s='A'),0) AS weighted_rate FROM t;

</details>

<details>
<summary>135. Predict Weighted conditional ratios fixture output.</summary>

83.333... percent; mean of row rates would be 70%.

</details>