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
