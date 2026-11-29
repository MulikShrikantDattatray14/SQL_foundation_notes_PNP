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
