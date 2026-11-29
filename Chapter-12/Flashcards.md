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
