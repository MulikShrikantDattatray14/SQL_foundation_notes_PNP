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
