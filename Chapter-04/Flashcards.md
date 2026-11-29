# Chapter 4 — Interview revision flashcards

Recall each answer before revealing it.

<details>
<summary>1. What does CSV stand for?</summary>

Comma-Separated Values.

</details>

<details>
<summary>2. Why import datasets instead of manually inserting records?</summary>

To efficiently load existing tabular data, especially large datasets.

</details>

<details>
<summary>3. Can one database contain several imported tables?</summary>

Yes.

</details>

<details>
<summary>4. How can an Excel worksheet be imported into SQLite?</summary>

Export it as CSV and import the CSV, or use an appropriate external tool.

</details>

<details>
<summary>5. How do you import a CSV in the SQLite shell?</summary>

Use .mode csv followed by .import customers.csv customers.

</details>

<details>
<summary>6. How do you skip a header when importing into an existing table?</summary>

Use .import --skip 1 customers.csv customers in CSV mode.

</details>

<details>
<summary>7. Are .mode and .import SQL statements?</summary>

No, they are SQLite shell commands.

</details>

<details>
<summary>8. What should you review before accepting inferred data types?</summary>

Whether types preserve the meaning and representation of the source values.

</details>

<details>
<summary>9. Why store phone numbers as TEXT?</summary>

To preserve leading zeros and identifier formatting.

</details>

<details>
<summary>10. When is customer_id a suitable primary key?</summary>

When it uniquely and reliably identifies customers.

</details>

<details>
<summary>11. Is an empty CSV field necessarily SQL NULL?</summary>

No. It may be imported as an empty string.

</details>

<details>
<summary>12. How can you inspect the imported schema?</summary>

PRAGMA table_info(customers);

</details>

<details>
<summary>13. How can you check the imported row count?</summary>

SELECT COUNT(*) FROM customers;

</details>

<details>
<summary>14. What is a staging table?</summary>

A table used to load raw data before validation and transformation.

</details>

<details>
<summary>15. What does SELECT * retrieve?</summary>

All columns, and all rows if there is no filter.

</details>

<details>
<summary>16. What is projection?</summary>

Selecting particular output columns.

</details>

<details>
<summary>17. What does WHERE do?</summary>

Filters rows based on a condition.

</details>

<details>
<summary>18. Which rows does WHERE retain?</summary>

Only those for which the condition evaluates to true.

</details>

<details>
<summary>19. How are SQL string literals quoted?</summary>

With single quotes.

</details>

<details>
<summary>20. What is AND?</summary>

All combined conditions must be true.

</details>

<details>
<summary>21. What is OR?</summary>

At least one combined condition must be true.

</details>

<details>
<summary>22. Can AND be used twice on the same column?</summary>

Yes, for example a lower and upper bound.

</details>

<details>
<summary>23. Can OR combine conditions across different columns?</summary>

Yes, if either condition is acceptable.

</details>

<details>
<summary>24. What determines whether to use AND or OR?</summary>

The business requirement, not the number of columns.

</details>

<details>
<summary>25. Which has higher precedence, AND or OR?</summary>

AND.

</details>

<details>
<summary>26. Why use parentheses with AND and OR?</summary>

To explicitly control the grouping of conditions.

</details>

<details>
<summary>27. What does IN do?</summary>

Checks membership in a list of values.

</details>

<details>
<summary>28. How many OR operators connect six equality conditions?</summary>

Five.

</details>

<details>
<summary>29. Does IN support numerical values?</summary>

Yes.

</details>

<details>
<summary>30. What does NOT IN do?</summary>

Excludes listed values, subject to SQL NULL semantics.

</details>

<details>
<summary>31. Why is NOT IN with NULL dangerous?</summary>

Nonmatching comparisons can evaluate to unknown, so WHERE excludes those rows.

</details>

<details>
<summary>32. How can you keep unknown cities while excluding Chicago?</summary>

WHERE city NOT IN ('Chicago') OR city IS NULL.

</details>

<details>
<summary>33. What does LIKE do?</summary>

Matches text against a pattern.

</details>

<details>
<summary>34. What does % match in LIKE?</summary>

Zero or more characters.

</details>

<details>
<summary>35. What does _ match in LIKE?</summary>

Exactly one character.

</details>

<details>
<summary>36. Which pattern matches names starting with A?</summary>

LIKE 'a%'.

</details>

<details>
<summary>37. Which pattern matches names ending with A?</summary>

LIKE '%a'.

</details>

<details>
<summary>38. Which pattern matches names starting with A and ending with B?</summary>

LIKE 'a%b'.

</details>

<details>
<summary>39. Which pattern matches A at position two?</summary>

LIKE '_a%'.

</details>

<details>
<summary>40. Which pattern matches A at position three?</summary>

LIKE '__a%'.

</details>

<details>
<summary>41. Which pattern matches A at the second-last position?</summary>

LIKE '%a_'.

</details>

<details>
<summary>42. Which pattern matches A at the third-last position?</summary>

LIKE '%a__'.

</details>

<details>
<summary>43. Which pattern matches exactly four characters?</summary>

LIKE '____'.

</details>

<details>
<summary>44. What is a substring?</summary>

A contiguous sequence of characters within a larger string.

</details>

<details>
<summary>45. Which pattern matches AB anywhere?</summary>

LIKE '%ab%'.

</details>

<details>
<summary>46. Does default SQLite LIKE match ASCII letters case-insensitively?</summary>

Yes; full Unicode case folding is not provided by default.

</details>

<details>
<summary>47. What does NOT LIKE do?</summary>

Negates a pattern match; NULL still evaluates to unknown.

</details>

<details>
<summary>48. Does SQLite LIKE support bracket character sets?</summary>

No.

</details>

<details>
<summary>49. Which SQLite operator supports bracket character sets?</summary>

GLOB.

</details>

<details>
<summary>50. What are the GLOB equivalents of % and _?</summary>

* and ? respectively.

</details>

<details>
<summary>51. Is SQLite GLOB case-sensitive?</summary>

Yes.

</details>

<details>
<summary>52. What does GLOB '[abc]' match?</summary>

One character from the set a, b or c.

</details>

<details>
<summary>53. What does GLOB '[^abc]' match?</summary>

One character outside the set a, b or c.

</details>

<details>
<summary>54. How do you extract the first character of a string?</summary>

SUBSTR(column, 1, 1).

</details>

<details>
<summary>55. How do you extract the last character in SQLite?</summary>

SUBSTR(column, -1, 1).

</details>

<details>
<summary>56. How can you match names starting and ending with vowels in SQLite?</summary>

LOWER(first_name) GLOB '[aeiou]*[aeiou]', or test both endpoints with SUBSTR and IN.

</details>

<details>
<summary>57. Why can the SUBSTR solution handle one-letter vowel names better?</summary>

It checks the same character as both endpoints; the two-set GLOB pattern requires two positions.

</details>

<details>
<summary>58. How many OR operators are needed in the grouped ten-LIKE vowel solution?</summary>

Eight OR operators and one AND.

</details>

<details>
<summary>59. Does negating the vowel-vowel pattern guarantee consonants at both ends?</summary>

No. It also accepts names with just one vowel endpoint.

</details>

<details>
<summary>60. How can both endpoints be checked for English consonants?</summary>

Use LOWER(SUBSTR(...)) GLOB '[bcdfghjklmnpqrstvwxyz]' for both endpoints with AND.

</details>

<details>
<summary>61. How do you match a literal % using LIKE?</summary>

For example LIKE '50!%' ESCAPE '!'.

</details>

<details>
<summary>62. What is a function?</summary>

An operation that accepts arguments and returns a result.

</details>

<details>
<summary>63. What is a built-in function?</summary>

A predefined function provided by the database engine.

</details>

<details>
<summary>64. What is a user-defined function?</summary>

A custom function created by a developer.

</details>

<details>
<summary>65. What is aggregation?</summary>

Summarising multiple input records into a result.

</details>

<details>
<summary>66. What does SUM() do?</summary>

Adds non-NULL numerical inputs.

</details>

<details>
<summary>67. What does COUNT(*) do?</summary>

Counts all qualifying rows.

</details>

<details>
<summary>68. What does COUNT(column) do?</summary>

Counts non-NULL values in that column.

</details>

<details>
<summary>69. What does AVG() do?</summary>

Calculates the average of non-NULL inputs.

</details>

<details>
<summary>70. What does MIN() do?</summary>

Returns the smallest non-NULL value.

</details>

<details>
<summary>71. What does MAX() do?</summary>

Returns the largest non-NULL value.

</details>

<details>
<summary>72. What does COUNT return for an empty result?</summary>

Zero.

</details>

<details>
<summary>73. What do SUM, AVG, MIN and MAX return for no non-NULL inputs?</summary>

NULL.

</details>

<details>
<summary>74. Does WHERE filter before aggregation?</summary>

Yes.

</details>

<details>
<summary>75. How many rows does a simple aggregate query without GROUP BY return?</summary>

One aggregate result row, including for empty input if no later clause removes it.

</details>

<details>
<summary>76. What is the recommended thinking approach for a SQL query?</summary>

Identify output, source, conditions, operators, aggregation and verify the result.

</details>

[Interactive version](Flashcards.html) · [Notes](Notes.md) · [Index](../README.md)


## Lecture 14 additions

<details>
<summary>77. What is data granularity?</summary>

What a single row represents.

</details>

<details>
<summary>78. One order has three item rows. What does COUNT(order_id) return?</summary>

3, assuming all IDs are non-NULL.

</details>

<details>
<summary>79. How do you count unique orders in an item-level table?</summary>

COUNT(DISTINCT order_id).

</details>

<details>
<summary>80. Does COUNT(DISTINCT id) count NULL?</summary>

No.

</details>

<details>
<summary>81. Should DISTINCT always be used when counting?</summary>

No; choose based on intended entity or event grain.

</details>

<details>
<summary>82. Can MIN and MAX operate on text?</summary>

Yes, using applicable collation.

</details>

<details>
<summary>83. When do ISO date strings sort chronologically?</summary>

When consistently formatted with compatible time semantics.

</details>

<details>
<summary>84. Are SUM and AVG restricted to integers?</summary>

No, they also support numerical decimals and real values.

</details>


## Mathematical and statistical supplement

<details>
<summary>85. What does ABS measure?</summary>

Nonnegative magnitude; direction is lost.

</details>

<details>
<summary>86. ABS of minimum signed integer?</summary>

Raises integer overflow in SQLite.

</details>

<details>
<summary>87. CEIL(-4.2)?</summary>

-4.

</details>

<details>
<summary>88. FLOOR(-4.2)?</summary>

-5.

</details>

<details>
<summary>89. How does CAST(-4.2 AS INTEGER) differ?</summary>

-4, truncation toward zero.

</details>

<details>
<summary>90. How to calculate pages for n records?</summary>

CEIL(1.0*n/size) or n/size+(n%size&lt;>0) for nonnegative integers.

</details>

<details>
<summary>91. Why does 5.5%2 differ from MOD(5.5,2)?</summary>

% coerces to integers; MOD supports fractional operands.

</details>

<details>
<summary>92. Nonnegative remainder for positive integer k?</summary>

((n%k)+k)%k, subject to integer range.

</details>

<details>
<summary>93. SIGN of negative, zero, positive?</summary>

-1,0,1.

</details>

<details>
<summary>94. POWER(2,3)?</summary>

8.

</details>

<details>
<summary>95. SQRT(-1) in SQLite math build?</summary>

NULL.

</details>

<details>
<summary>96. SQLite LOG base?</summary>

10 for single argument; LN is natural log.

</details>

<details>
<summary>97. How check optional math functions?</summary>

SQLITE_COMPILEOPTION_USED('ENABLE_MATH_FUNCTIONS').

</details>

<details>
<summary>98. Mean vs median under extreme outliers?</summary>

Mean is more sensitive; median is middle sorted observation.

</details>

<details>
<summary>99. How calculate median per group?</summary>

Partition row number and count by group, average middle positions per group.

</details>

<details>
<summary>100. What is mode?</summary>

Most frequent observed value; ties can yield multiple modes.

</details>

<details>
<summary>101. Nearest-rank percentile position?</summary>

ceil(p*N) for p in (0,1].

</details>

<details>
<summary>102. Continuous percentile position?</summary>

Zero-based p*(N-1), interpolate adjacent values.

</details>

<details>
<summary>103. p75 nearest rank of 10,20,30,40?</summary>

30.

</details>

<details>
<summary>104. p75 continuous of 10,20,30,40?</summary>

32.5.

</details>

<details>
<summary>105. Are percentile_disc conventions identical across dialects?</summary>

No; SQLite optional extension uses lower-bracket convention.

</details>

<details>
<summary>106. Continuous quartile probabilities?</summary>

0.25, 0.5, 0.75.

</details>

<details>
<summary>107. Population variance formula?</summary>

SUM((x-mean)^2)/N.

</details>

<details>
<summary>108. Sample variance formula?</summary>

SUM((x-mean)^2)/(N-1).

</details>

<details>
<summary>109. Standard deviation formula?</summary>

Square root of variance.

</details>

<details>
<summary>110. Population variance for one observation?</summary>

0.

</details>

<details>
<summary>111. Sample variance for one observation?</summary>

NULL or undefined.

</details>

<details>
<summary>112. Why prefer centered variance?</summary>

Reduces numerical cancellation relative to mean of squares minus square of mean.

</details>

<details>
<summary>113. Z-score formula?</summary>

(x-mean)/standard deviation.

</details>

<details>
<summary>114. What if standard deviation is zero?</summary>

Z-score is undefined; use NULLIF.

</details>

<details>
<summary>115. IQR formula?</summary>

Q3-Q1.

</details>

<details>
<summary>116. Tukey fences?</summary>

Q1-1.5*IQR and Q3+1.5*IQR.

</details>

<details>
<summary>117. Does an outlier flag prove bad data?</summary>

No; it is a heuristic requiring context.

</details>

<details>
<summary>118. Should duplicates be removed before percentiles?</summary>

Only if the required observation grain demands it.

</details>