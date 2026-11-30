# Chapter 11 — Interview revision flashcards

Recall before revealing each answer.

<details>
<summary>1. What is a set operator?</summary>

An operator combining or comparing SELECT result rows.

</details>

<details>
<summary>2. Why use set operators?</summary>

To append or compare compatible result sets.

</details>

<details>
<summary>3. How do JOINs differ from set operators?</summary>

JOINs match row pairs; set operators align projected columns and combine or compare rows.

</details>

<details>
<summary>4. Can JOINs operate on query results?</summary>

Yes, including CTEs and derived tables.

</details>

<details>
<summary>5. Do set operators require ON?</summary>

No.

</details>

<details>
<summary>6. Which four operators are taught?</summary>

UNION, UNION ALL, INTERSECT, EXCEPT.

</details>

<details>
<summary>7. What is MINUS?</summary>

A dialect-specific name for set difference.

</details>

<details>
<summary>8. Does SQLite use MINUS?</summary>

Use EXCEPT in SQLite.

</details>

<details>
<summary>9. Must SELECT branches have equal column counts?</summary>

Yes.

</details>

<details>
<summary>10. Must column names match?</summary>

No.

</details>

<details>
<summary>11. How are columns aligned?</summary>

By position.

</details>

<details>
<summary>12. Which SELECT determines output names?</summary>

The leftmost SELECT.

</details>

<details>
<summary>13. Can first SELECT aliases rename output columns?</summary>

Yes.

</details>

<details>
<summary>14. Can NULL placeholders align missing columns?</summary>

Yes, if semantically appropriate.

</details>

<details>
<summary>15. Are identical storage types mandatory in SQLite compounds?</summary>

No; SQLite permits mixed storage types.

</details>

<details>
<summary>16. What does SQL Server require?</summary>

Compatible corresponding types, potentially with implicit conversion.

</details>

<details>
<summary>17. Why can incompatible SQL Server values cause errors?</summary>

Implicit conversion may fail.

</details>

<details>
<summary>18. Is an empty branch a universal type-check exemption?</summary>

No.

</details>

<details>
<summary>19. What matters besides compatible types?</summary>

Compatible business meanings.

</details>

<details>
<summary>20. Why avoid SELECT * across changing schemas?</summary>

Column counts, order and meanings may drift.

</details>

<details>
<summary>21. What does CAST do?</summary>

Explicitly converts a value to a target type.

</details>

<details>
<summary>22. How to convert integer to text in SQLite?</summary>

CAST(value AS TEXT).

</details>

<details>
<summary>23. How to convert text to integer?</summary>

CAST(value AS INTEGER).

</details>

<details>
<summary>24. How to inspect storage type?</summary>

TYPEOF(value).

</details>

<details>
<summary>25. What does CAST('ABC' AS INTEGER) return in SQLite?</summary>

0; not proof of valid numeric input.

</details>

<details>
<summary>26. Does CAST align different entity identities?</summary>

No; preserve entity_type or source where needed.

</details>

<details>
<summary>27. What does UNION return?</summary>

Distinct complete projected rows from either input.

</details>

<details>
<summary>28. What does UNION ALL return?</summary>

All input rows, preserving multiplicity.

</details>

<details>
<summary>29. What does INTERSECT return?</summary>

Distinct complete rows common to both inputs.

</details>

<details>
<summary>30. What does EXCEPT return?</summary>

Distinct left rows absent from the right input.

</details>

<details>
<summary>31. Five plus four rows with exactly one duplicate: UNION count?</summary>

8.

</details>

<details>
<summary>32. Five plus four rows: UNION ALL count?</summary>

9.

</details>

<details>
<summary>33. Does UNION eliminate duplicates within a branch too?</summary>

Yes.

</details>

<details>
<summary>34. Does UNION delete original records?</summary>

No.

</details>

<details>
<summary>35. Does UNION compare only the first column?</summary>

No; all projected values.

</details>

<details>
<summary>36. Two Mulik Shrikant Dattatray rows with different ages: UNION on name and age?</summary>

Both survive.

</details>

<details>
<summary>37. Does projecting name alone change duplicate behavior?</summary>

Yes; distinctness applies only to selected columns.

</details>

<details>
<summary>38. Does UNION enforce a composite primary key?</summary>

No; full-row comparison is merely analogous.

</details>

<details>
<summary>39. Is UNION a universal business deduplication method?</summary>

No; the business key and intended grain matter.

</details>

<details>
<summary>40. A=1,2,3,4 and B=2,3,4,5: INTERSECT?</summary>

2,3,4.

</details>

<details>
<summary>41. A=1,2,3 and B=1,2: EXCEPT?</summary>

3.

</details>

<details>
<summary>42. A=1,2,3 and B=1,3: EXCEPT?</summary>

2, not 4.

</details>

<details>
<summary>43. Is EXCEPT commutative?</summary>

No.

</details>

<details>
<summary>44. Does EXCEPT keep duplicate unmatched left rows?</summary>

No; it returns distinct rows.

</details>

<details>
<summary>45. Does INTERSECT preserve duplicate multiplicity?</summary>

No in ordinary SQLite INTERSECT.

</details>

<details>
<summary>46. Does SQLite support INTERSECT ALL or EXCEPT ALL?</summary>

No.

</details>

<details>
<summary>47. How do SQLite compounds compare NULLs for duplicate removal?</summary>

NULL is considered equal to NULL.

</details>

<details>
<summary>48. Are integer 1 and text '1' equal for SQLite UNION?</summary>

No; they remain distinct.

</details>

<details>
<summary>49. Are integer 1 and real 1.0 equal for SQLite UNION?</summary>

Yes.

</details>

<details>
<summary>50. Does UNION guarantee sorted output?</summary>

No; use ORDER BY.

</details>

<details>
<summary>51. Why is UNION ALL often cheaper?</summary>

It avoids duplicate elimination.

</details>

<details>
<summary>52. Should UNION ALL replace UNION for speed regardless of requirements?</summary>

No.

</details>

<details>
<summary>53. Which two practice tables are used?</summary>

pets and owners.

</details>

<details>
<summary>54. What filters the classroom pet ID branch?</summary>

Age >8 and a B-name pattern; transcript wording is inconsistent.

</details>

<details>
<summary>55. What does LIKE 'B%' mean?</summary>

Starts with B.

</details>

<details>
<summary>56. What does LIKE '%B' mean?</summary>

Ends with B.

</details>

<details>
<summary>57. Which city filters owners?</summary>

Grand Rapids.

</details>

<details>
<summary>58. What if the first UNION ALL input is empty?</summary>

Only the second input rows remain.

</details>

<details>
<summary>59. What was the reported UNION name count?</summary>

54, unverified without original dataset.

</details>

<details>
<summary>60. What was the reported UNION ALL name count?</summary>

110, unverified without original dataset.

</details>

<details>
<summary>61. How many duplicate occurrences were eliminated?</summary>

56 according to the reported counts.

</details>

<details>
<summary>62. Can branches have different WHERE clauses?</summary>

Yes.

</details>

<details>
<summary>63. Can a branch use GROUP BY and HAVING?</summary>

Yes.

</details>

<details>
<summary>64. What does HAVING COUNT(name)>2 select?</summary>

Name groups with more than two non-NULL name occurrences.

</details>

<details>
<summary>65. Why did SQL Server reject selecting kind and age while grouping only name?</summary>

Nonaggregated columns were not included in GROUP BY.

</details>

<details>
<summary>66. Why is SQLite bare-column grouping risky?</summary>

It may select arbitrary values within a group.

</details>

<details>
<summary>67. What happens when zip_code aligns with age?</summary>

ZIP values appear under the leftmost age label.

</details>

<details>
<summary>68. Does renaming age to zip_code fix semantic mismatch?</summary>

No.

</details>

<details>
<summary>69. Why can repeated names survive three-column UNION?</summary>

Other projected values differ.

</details>

<details>
<summary>70. What if one INTERSECT branch is empty?</summary>

The result is empty.

</details>

<details>
<summary>71. Why might intersecting pet and owner tuples return nothing?</summary>

All projected values must match, not only names.

</details>

<details>
<summary>72. How to debug an unexpectedly empty compound?</summary>

Run each branch separately and inspect projection and types.

</details>

<details>
<summary>73. Can more than two SELECT queries be combined?</summary>

Yes, with consistent column counts.

</details>

<details>
<summary>74. How does SQLite group compound operators?</summary>

Left to right.

</details>

<details>
<summary>75. What is SELECT 1 UNION SELECT 2 INTERSECT SELECT 2 in SQLite?</summary>

2.

</details>

<details>
<summary>76. How to make intended operator grouping explicit?</summary>

Use CTEs or derived tables.

</details>

<details>
<summary>77. Do all SQL dialects have identical compound precedence?</summary>

No.

</details>

<details>
<summary>78. Where to place global ORDER BY?</summary>

At the end of the compound SELECT.

</details>

<details>
<summary>79. How to limit one branch independently?</summary>

Use a CTE or derived table with its own ORDER BY/LIMIT.

</details>

<details>
<summary>80. Is UNION ALL equivalent to FULL OUTER JOIN?</summary>

No; appending rows differs from joining and NULL padding.

</details>

<details>
<summary>81. Is INTERSECT equivalent to INNER JOIN?</summary>

Not generally; INTERSECT deduplicates projected tuples, JOIN preserves matching pairs.

</details>

<details>
<summary>82. Three matching rows on left, two on right: INNER JOIN count?</summary>

6.

</details>

<details>
<summary>83. Same duplicate inputs: INTERSECT on key count?</summary>

1.

</details>

<details>
<summary>84. What is the final classroom question?</summary>

Find orders shipped but never delivered.

</details>

<details>
<summary>85. What is the source grain?</summary>

One status event per order record; multiple events may exist per order.

</details>

<details>
<summary>86. Which IDs are in the intended shipped set?</summary>

1,2,5.

</details>

<details>
<summary>87. Which shipped IDs also have delivered events?</summary>

1,2.

</details>

<details>
<summary>88. Which ID is the intended result?</summary>

5.

</details>

<details>
<summary>89. What is the simplest set-operator solution?</summary>

SELECT order_id FROM orders WHERE status='Shipped' EXCEPT SELECT order_id FROM orders WHERE status='Delivered'.

</details>

<details>
<summary>90. Why project order_id rather than order_id,status?</summary>

Different statuses prevent full-row matching.

</details>

<details>
<summary>91. Do repeated shipped events duplicate EXCEPT output?</summary>

No.

</details>

<details>
<summary>92. Does status='Shipped' AND status&lt;>'Delivered' solve history-level absence?</summary>

No; it only filters individual rows.

</details>

<details>
<summary>93. What is an anti-join alternative?</summary>

NOT EXISTS a delivered event with the same order ID.

</details>

<details>
<summary>94. What is the NULL danger with NOT IN?</summary>

A NULL in the right-hand list can make unmatched comparisons unknown.

</details>

<details>
<summary>95. Does ever shipped and never delivered necessarily equal current status?</summary>

No; later cancellations, returns or reshipments may alter the business definition.

</details>

<details>
<summary>96. Was the original order history fully consistent in the transcript?</summary>

No; the practice data reconstructs the intended sets and labels the added events.

</details>

<details>
<summary>97. What is the set-operator problem-solving framework?</summary>

Define grain, align projections, choose operator, validate duplicates/types/NULLs and test each branch.

</details>

[Interactive version](Flashcards.html) · [Notes](Notes.md) · [Index](../README.md)
