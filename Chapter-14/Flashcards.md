# Chapter 14 — Active recall

Recall before revealing.

<details>
<summary>1. What does LAG retrieve?</summary>

An expression from a preceding ordered partition row.

</details>

<details>
<summary>2. What does LEAD retrieve?</summary>

An expression from a subsequent ordered partition row.

</details>

<details>
<summary>3. Default offset?</summary>

1.

</details>

<details>
<summary>4. Default fallback?</summary>

NULL.

</details>

<details>
<summary>5. What does offset zero retrieve?</summary>

The current row's expression.

</details>

<details>
<summary>6. Can navigation cross partitions?</summary>

No.

</details>

<details>
<summary>7. Does default 0 replace a NULL in an existing target row?</summary>

No.

</details>

<details>
<summary>8. What can replace either kind of NULL?</summary>

COALESCE, if business semantics justify it.

</details>

<details>
<summary>9. Does LAG guarantee previous calendar month?</summary>

No; previous observed ordered row.

</details>

<details>
<summary>10. How to resolve timestamp ties?</summary>

Add a stable unique transaction ID.

</details>

<details>
<summary>11. Do LAG and LEAD respect frame boundaries in SQLite?</summary>

No.

</details>

<details>
<summary>12. Does SQLite support IGNORE NULLS?</summary>

No.

</details>

<details>
<summary>13. What does reversing ORDER BY change?</summary>

Which row is preceding or subsequent.

</details>

<details>
<summary>14. Why filter after navigation?</summary>

Early filters change the rows available to the function.

</details>

<details>
<summary>15. What does FIRST_VALUE retrieve?</summary>

First frame row's expression.

</details>

<details>
<summary>16. What does LAST_VALUE retrieve?</summary>

Final frame row's expression.

</details>

<details>
<summary>17. What does NTH_VALUE retrieve?</summary>

Nth frame row's expression.

</details>

<details>
<summary>18. Is NTH_VALUE zero-based?</summary>

No, one-based.

</details>

<details>
<summary>19. What if N exceeds frame size?</summary>

NULL.

</details>

<details>
<summary>20. What if a value function's frame is empty?</summary>

NULL.

</details>

<details>
<summary>21. What is the default ordered frame?</summary>

RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW.

</details>

<details>
<summary>22. Why does default LAST_VALUE often return current value?</summary>

The frame ends at current row or its peer group.

</details>

<details>
<summary>23. How to return final partition value?</summary>

ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING.

</details>

<details>
<summary>24. Alternative to full-frame LAST_VALUE?</summary>

FIRST_VALUE with reversed meaningful ordering.

</details>

<details>
<summary>25. Is FIRST_VALUE equivalent to MIN?</summary>

No; position versus numerical or lexical minimum.

</details>

<details>
<summary>26. Does FIRST_VALUE change in sliding frames?</summary>

It can.

</details>

<details>
<summary>27. Is NTH_VALUE a distinct-value rank?</summary>

No.

</details>

<details>
<summary>28. Which function finds nth distinct rank?</summary>

DENSE_RANK.

</details>

<details>
<summary>29. What three specialized functions respect frames?</summary>

FIRST_VALUE, LAST_VALUE, NTH_VALUE.

</details>

<details>
<summary>30. What does NTILE(k) do?</summary>

Divides ordered partition rows into k nearly equal-count buckets.

</details>

<details>
<summary>31. Ten rows, four buckets: sizes?</summary>

3,3,2,2.

</details>

<details>
<summary>32. Eleven rows, four buckets: sizes?</summary>

3,3,3,2.

</details>

<details>
<summary>33. Which buckets receive remainder rows?</summary>

The earliest buckets.

</details>

<details>
<summary>34. Can NTILE split equal values?</summary>

Yes.

</details>

<details>
<summary>35. What if buckets exceed rows?</summary>

Only initial bucket numbers appear, one per row.

</details>

<details>
<summary>36. Does NTILE balance total spending amounts?</summary>

No, row counts.

</details>

<details>
<summary>37. What is PERCENT_RANK formula?</summary>

(RANK-1)/(N-1) when N>1.

</details>

<details>
<summary>38. Single-row PERCENT_RANK?</summary>

0.

</details>

<details>
<summary>39. Can maximum PERCENT_RANK be less than 1?</summary>

Yes, when last ordered group has ties.

</details>

<details>
<summary>40. All equal PERCENT_RANK?</summary>

0.

</details>

<details>
<summary>41. What is CUME_DIST formula?</summary>

Number of rows through current peer group divided by N.

</details>

<details>
<summary>42. Single-row CUME_DIST?</summary>

1.

</details>

<details>
<summary>43. All equal CUME_DIST?</summary>

1.

</details>

<details>
<summary>44. Can CUME_DIST equal zero on an existing row?</summary>

No.

</details>

<details>
<summary>45. Does last peer group always have CUME_DIST 1?</summary>

Yes.

</details>

<details>
<summary>46. What does CUME_DIST mean with ascending non-NULL salaries?</summary>

Fraction earning current salary or less.

</details>

<details>
<summary>47. What does CUME_DIST mean with descending non-NULL salaries?</summary>

Fraction earning current salary or more.

</details>

<details>
<summary>48. Should unique ID be added to PERCENT_RANK to preserve salary ties?</summary>

No; use it in final ORDER BY instead.

</details>

<details>
<summary>49. Are NULL salaries automatically ignored?</summary>

No; filter them if the distribution excludes them.

</details>

<details>
<summary>50. How to calculate a discrete p80?</summary>

MIN(value) where CUME_DIST >= 0.8 over ascending non-NULL values.

</details>

<details>
<summary>51. Is NTILE(4) exactly 25% per bucket?</summary>

Not necessarily, due to indivisible rows.

</details>

<details>
<summary>52. What is absolute change?</summary>

Current minus previous.

</details>

<details>
<summary>53. What is growth percentage?</summary>

100.0*(current-previous)/NULLIF(previous,0).

</details>

<details>
<summary>54. Why use 100.0?</summary>

To force real arithmetic in SQLite.

</details>

<details>
<summary>55. Why use NULLIF(previous,0)?</summary>

To avoid undefined division by zero.

</details>

<details>
<summary>56. Growth from 10000 to 12000?</summary>

20%.

</details>

<details>
<summary>57. Growth from 12000 to 9000?</summary>

-25%.

</details>

<details>
<summary>58. How to compare sparse month data?</summary>

Join on actual previous month key or generate a date spine.

</details>

<details>
<summary>59. When does LAG(revenue,12) mean same month last year?</summary>

When the monthly series is complete and unique per month.

</details>

<details>
<summary>60. How to find purchases larger than previous purchase?</summary>

LAG per customer then filter amount>prev in outer query.

</details>

<details>
<summary>61. How to calculate days until next purchase?</summary>

JULIANDAY(LEAD(timestamp) OVER(...))-JULIANDAY(timestamp).

</details>

<details>
<summary>62. Why is final purchase interval NULL?</summary>

No next purchase exists.

</details>

<details>
<summary>63. What is a named window?</summary>

A reusable window specification defined by WINDOW name AS (...).

</details>

<details>
<summary>64. Can window functions be used directly in SQLite WHERE?</summary>

No; use outer query or CTE.

</details>

<details>
<summary>65. Does SQLite support QUALIFY?</summary>

No.

</details>

<details>
<summary>66. How to retrieve previous non-NULL record?</summary>

Find maximum qualifying sequence ID in frame ending 1 PRECEDING, then join to value.

</details>

<details>
<summary>67. Why MAX(sequence), not MAX(amount)?</summary>

Recency depends on ordering, not amount magnitude.

</details>

<details>
<summary>68. How to adapt previous non-NULL to forward fill?</summary>

Include current row in the qualifying frame.

</details>

<details>
<summary>69. What if previous non-NULL analysis spans customers?</summary>

Partition by customer and join using customer plus sequence.

</details>

<details>
<summary>70. What is the final window interview decision process?</summary>

Define grain, partition, order, ties, frame, NULL policy, calendar completeness and outer filter.

</details>
