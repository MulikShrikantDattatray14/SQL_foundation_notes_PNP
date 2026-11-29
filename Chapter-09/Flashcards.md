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
