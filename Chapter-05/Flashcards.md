# Chapter 5 — Interview revision flashcards

Recall before revealing each answer.

<details>
<summary>1. How many CSV tables does the instructor request in one e-commerce database?</summary>

Seven; the original filenames are not specified.

</details>

<details>
<summary>2. How do you import CSV into SQLite shell?</summary>

Use .mode csv and .import hackers.csv hackers.

</details>

<details>
<summary>3. How do you skip CSV headers for a pre-created table?</summary>

Use .import --skip 1 hackers.csv hackers in CSV mode.

</details>

<details>
<summary>4. Does CSV import require manual CREATE TABLE?</summary>

Not always; the SQLite shell can create a table from headers.

</details>

<details>
<summary>5. Does allowing NULL guarantee a complete import?</summary>

No; malformed records, duplicate keys and other errors can still cause failures.

</details>

<details>
<summary>6. How do you verify an imported dataset?</summary>

Inspect SELECT *, COUNT(*) and PRAGMA table_info.

</details>

<details>
<summary>7. What does TRIM do?</summary>

Removes ordinary spaces from both ends by default in SQLite.

</details>

<details>
<summary>8. Does TRIM remove internal spaces?</summary>

No.

</details>

<details>
<summary>9. What does LTRIM do?</summary>

Removes specified characters from the left.

</details>

<details>
<summary>10. What does RTRIM do?</summary>

Removes specified characters from the right.

</details>

<details>
<summary>11. Does SQLite TRIM remove tabs by default?</summary>

No; specify characters explicitly if needed.

</details>

<details>
<summary>12. Why use TRIM in WHERE?</summary>

To compare cleaned values despite unwanted surrounding spaces.

</details>

<details>
<summary>13. What does UPPER do?</summary>

Converts ASCII lowercase letters to uppercase in default SQLite.

</details>

<details>
<summary>14. What does LOWER do?</summary>

Converts ASCII uppercase letters to lowercase in default SQLite.

</details>

<details>
<summary>15. How do you standardise surrounding spaces and case together?</summary>

LOWER(TRIM(column)).

</details>

<details>
<summary>16. Does default SQLite LOWER provide full Unicode case conversion?</summary>

No.

</details>

<details>
<summary>17. What is an alias?</summary>

A temporary query name for a column, expression or table.

</details>

<details>
<summary>18. Is AS mandatory for a simple column alias?</summary>

No, but it improves readability.

</details>

<details>
<summary>19. Does a SELECT alias rename the original column?</summary>

No.

</details>

<details>
<summary>20. What does FLOOR return?</summary>

The greatest integer value less than or equal to the input.

</details>

<details>
<summary>21. What is FLOOR(105.99)?</summary>

105.

</details>

<details>
<summary>22. What is FLOOR(-105.99)?</summary>

-106.

</details>

<details>
<summary>23. What is the difference between FLOOR and CAST AS INTEGER?</summary>

FLOOR rounds downward; CAST truncates toward zero.

</details>

<details>
<summary>24. Does every SQLite build include FLOOR?</summary>

No, math-function support may be required.

</details>

<details>
<summary>25. What does SQL Server RAND() return?</summary>

A pseudo-random real number from 0 inclusive to 1 exclusive.

</details>

<details>
<summary>26. What does SQLite RANDOM() return?</summary>

A signed pseudo-random integer.

</details>

<details>
<summary>27. How do you generate 0 or 1 in SQLite?</summary>

ABS(RANDOM()) % 2.

</details>

<details>
<summary>28. How do you generate an integer from 1 to 10?</summary>

ABS(RANDOM()) % 10 + 1.

</details>

<details>
<summary>29. How do you select one random row?</summary>

ORDER BY RANDOM() LIMIT 1.

</details>

<details>
<summary>30. What does CAST do?</summary>

Explicitly converts an expression to a specified type.

</details>

<details>
<summary>31. What is CAST syntax?</summary>

CAST(expression AS data_type).

</details>

<details>
<summary>32. How do you inspect an SQLite storage class?</summary>

TYPEOF(expression).

</details>

<details>
<summary>33. What is TYPEOF('123')?</summary>

text.

</details>

<details>
<summary>34. What is TYPEOF(123)?</summary>

integer.

</details>

<details>
<summary>35. What is CAST(149.456 AS INTEGER)?</summary>

149.

</details>

<details>
<summary>36. What is CAST(-149.456 AS INTEGER)?</summary>

-149.

</details>

<details>
<summary>37. What is CAST('Abhishek' AS INTEGER) in SQLite?</summary>

0, unlike SQL Server's usual conversion error.

</details>

<details>
<summary>38. What is CAST('123abc' AS INTEGER) in SQLite?</summary>

123.

</details>

<details>
<summary>39. Why validate before casting?</summary>

SQLite may silently convert invalid or partial numeric strings.

</details>

<details>
<summary>40. Does CAST in SELECT change stored column types?</summary>

No.

</details>

<details>
<summary>41. What does COALESCE do?</summary>

Returns the first non-NULL argument.

</details>

<details>
<summary>42. What if all COALESCE arguments are NULL?</summary>

Returns NULL.

</details>

<details>
<summary>43. Does COALESCE skip zero?</summary>

No.

</details>

<details>
<summary>44. Does COALESCE skip empty strings?</summary>

No.

</details>

<details>
<summary>45. Does COALESCE automatically combine duplicate rows?</summary>

No; it evaluates arguments within a row.

</details>

<details>
<summary>46. What is the SQLite replacement for SQL Server ISNULL(a,b)?</summary>

IFNULL(a,b).

</details>

<details>
<summary>47. How many arguments does IFNULL accept?</summary>

Exactly two.

</details>

<details>
<summary>48. How many arguments does SQLite COALESCE accept?</summary>

At least two.

</details>

<details>
<summary>49. What is the difference between IS NULL and IFNULL?</summary>

IS NULL tests missingness; IFNULL supplies a fallback.

</details>

<details>
<summary>50. What does NULLIF(a,b) return if a equals b?</summary>

NULL.

</details>

<details>
<summary>51. How can blank space-only text be replaced with Unknown?</summary>

COALESCE(NULLIF(TRIM(column), ''), 'Unknown').

</details>

<details>
<summary>52. What does modulo (%) return?</summary>

The remainder of integer division.

</details>

<details>
<summary>53. What is 7 % 2?</summary>

1.

</details>

<details>
<summary>54. What is 30 % 4?</summary>

2.

</details>

<details>
<summary>55. How do you test whether an ID is even?</summary>

id % 2 = 0.

</details>

<details>
<summary>56. How do you find names containing aa and even IDs?</summary>

WHERE name LIKE '%aa%' AND id % 2 = 0.

</details>

<details>
<summary>57. What does SUBSTR do?</summary>

Extracts part of a string.

</details>

<details>
<summary>58. What are the three SUBSTR arguments?</summary>

Source string, start position, length.

</details>

<details>
<summary>59. Are positive SQLite SUBSTR positions zero-based?</summary>

No, they are one-based.

</details>

<details>
<summary>60. What does SUBSTR('Mulik Shrikant Dattatray123',1,24) return?</summary>

Mulik Shrikant Dattatray.

</details>

<details>
<summary>61. What does SUBSTR('Mulik Shrikant Dattatray123',25,1) return?</summary>

The text character '1'.

</details>

<details>
<summary>62. How do you extract the last character in SQLite?</summary>

SUBSTR(column,-1,1).

</details>

<details>
<summary>63. What does PATINDEX do in SQL Server?</summary>

Returns the first matching pattern position, or zero if absent.

</details>

<details>
<summary>64. What does PATINDEX('%[0-9]%', 'Mulik Shrikant Dattatray123') return?</summary>

25.

</details>

<details>
<summary>65. Does SQLite have built-in PATINDEX?</summary>

No.

</details>

<details>
<summary>66. What is the SQLite equivalent of CHARINDEX?</summary>

INSTR(source,search).

</details>

<details>
<summary>67. What is the order difference between CHARINDEX and INSTR?</summary>

CHARINDEX(search,source); INSTR(source,search).

</details>

<details>
<summary>68. What does INSTR return if the substring is absent?</summary>

0.

</details>

<details>
<summary>69. Does INSTR interpret [0-9] as a pattern?</summary>

No; it searches literally.

</details>

<details>
<summary>70. How do you extract the first matched digit given its position p?</summary>

SUBSTR(name,p,1).

</details>

<details>
<summary>71. Why subtract one from the first digit position when extracting a name?</summary>

To exclude the digit itself from the prefix.

</details>

<details>
<summary>72. How can SQLite remove trailing digits without a recursive scan?</summary>

RTRIM(TRIM(name),'0123456789'), followed by TRIM if needed.

</details>

<details>
<summary>73. Does RTRIM's second argument represent an exact suffix?</summary>

No; it is a set of removable characters.

</details>

<details>
<summary>74. Does suffix trimming remove internal digits?</summary>

No.

</details>

<details>
<summary>75. When is a first-digit scan more appropriate?</summary>

When the requirement is to discard everything from the first digit onward.

</details>

<details>
<summary>76. How do you filter cleaned names ending with a vowel?</summary>

LOWER(SUBSTR(clean_name,-1,1)) IN ('a','e','i','o','u').

</details>

<details>
<summary>77. Why should vowel filtering occur after cleaning?</summary>

Raw names ending in numeric suffixes would otherwise fail the vowel condition.

</details>

<details>
<summary>78. What happens to a name without digits during cleaning?</summary>

Keep the name, rather than treating its missing digit position as a negative length.

</details>

<details>
<summary>79. What edge cases should you test when cleaning names?</summary>

No digits, all digits, empty text, NULL, internal digits, and surrounding spaces.

</details>

<details>
<summary>80. Does SELECT TRIM or SELECT CAST permanently update the table?</summary>

No; these transform query results.

</details>

[Interactive flashcards](Flashcards.html) · [Notes](Notes.md) · [Index](../README.md)


## Lecture 14 additions

<details>
<summary>81. How do you concatenate 1 and 2 then return an integer in SQLite?</summary>

CAST(CAST(1 AS TEXT)||CAST(2 AS TEXT) AS INTEGER), yielding 12.

</details>

<details>
<summary>82. Does SQLite have a standard built-in REVERSE?</summary>

No; use an extension, application function or recursive CTE.

</details>

<details>
<summary>83. What is REVERSE('Mulik Shrikant Dattatray') in SQL Server?</summary>

yartattaD tnakirhS kiluM.

</details>


## Advanced NULL handling supplement

<details>
<summary>84. What does UNKNOWN represent in SQLite predicates?</summary>

NULL.

</details>

<details>
<summary>85. TRUE AND UNKNOWN?</summary>

UNKNOWN.

</details>

<details>
<summary>86. FALSE AND UNKNOWN?</summary>

FALSE.

</details>

<details>
<summary>87. TRUE OR UNKNOWN?</summary>

TRUE.

</details>

<details>
<summary>88. FALSE OR UNKNOWN?</summary>

UNKNOWN.

</details>

<details>
<summary>89. NOT UNKNOWN?</summary>

UNKNOWN.

</details>

<details>
<summary>90. Which predicate results survive WHERE or HAVING?</summary>

Only TRUE.

</details>

<details>
<summary>91. Does CHECK(x>0) alone reject NULL in SQLite?</summary>

No; add NOT NULL if required.

</details>

<details>
<summary>92. How do you test missingness?</summary>

IS NULL or IS NOT NULL.

</details>

<details>
<summary>93. What is NULL=NULL?</summary>

UNKNOWN.

</details>

<details>
<summary>94. What is NULL IS NULL?</summary>

TRUE.

</details>

<details>
<summary>95. How do you compare nullable attributes for changes in SQLite?</summary>

old_value IS NOT new_value.

</details>

<details>
<summary>96. Standard NULL-safe equality operator?</summary>

IS NOT DISTINCT FROM.

</details>

<details>
<summary>97. What is 10+NULL?</summary>

NULL.

</details>

<details>
<summary>98. What is 'a'||NULL?</summary>

NULL.

</details>

<details>
<summary>99. Scalar MAX(10,NULL) versus aggregate MAX?</summary>

Scalar returns NULL; aggregate ignores NULL.

</details>

<details>
<summary>100. Does CASE x WHEN NULL match missing x?</summary>

No; use CASE WHEN x IS NULL.

</details>

<details>
<summary>101. What is 2 IN (1,NULL)?</summary>

UNKNOWN.

</details>

<details>
<summary>102. What is 1 IN (1,NULL)?</summary>

TRUE.

</details>

<details>
<summary>103. What is 2 NOT IN (1,NULL)?</summary>

UNKNOWN.

</details>

<details>
<summary>104. Why use NOT EXISTS for nullable anti-join inputs?</summary>

Unmatched NULL right keys do not poison the predicate.

</details>

<details>
<summary>105. Does NOT EXISTS with equality automatically exclude NULL left keys?</summary>

No; filter them explicitly if invalid.

</details>

<details>
<summary>106. What does EXISTS(SELECT NULL) return?</summary>

TRUE; EXISTS tests row presence.

</details>

<details>
<summary>107. What is NULL NOT IN () in SQLite?</summary>

TRUE; empty list has no matches.

</details>

<details>
<summary>108. Do ordinary equality joins match NULL keys?</summary>

No.

</details>

<details>
<summary>109. Risk of null-safe joins with multiple NULL keys?</summary>

Many-to-many matches between unknown entities.

</details>

<details>
<summary>110. Which right column should a LEFT JOIN anti-join test?</summary>

A guaranteed non-NULL matched-side identifier.

</details>

<details>
<summary>111. Does GROUP BY group NULL values together?</summary>

Yes.

</details>

<details>
<summary>112. Does DISTINCT eliminate repeated NULL values?</summary>

Yes.

</details>

<details>
<summary>113. Does SQLite UNIQUE ordinarily allow multiple NULLs?</summary>

Yes.

</details>

<details>
<summary>114. Default SQLite NULL order ASC?</summary>

First; DESC puts NULL last.

</details>

<details>
<summary>115. How count missing values?</summary>

COUNT(*)-COUNT(value).

</details>

<details>
<summary>116. AVG(value) versus AVG(COALESCE(value,0))?</summary>

First excludes NULL; second imputes zero and includes those rows.

</details>

<details>
<summary>117. SUM(COALESCE(x,0)) on empty input?</summary>

NULL.

</details>

<details>
<summary>118. COALESCE(SUM(x),0) on empty input?</summary>

0.

</details>

<details>
<summary>119. Why can SUM(a+b) differ from SUM(a)+SUM(b)?</summary>

The first skips rows with either missing component; the second aggregates known components independently.

</details>

<details>
<summary>120. How calculate missing-value percentage?</summary>

100.0*(COUNT(*)-COUNT(x))/NULLIF(COUNT(*),0).

</details>

<details>
<summary>121. How avoid divide-by-zero in ratios?</summary>

Use NULLIF(denominator,0).

</details>

<details>
<summary>122. How choose first nonblank contact?</summary>

COALESCE(NULLIF(TRIM(email),''),NULLIF(TRIM(phone),''),fallback).

</details>

<details>
<summary>123. Why not MAX(value) for forward fill?</summary>

Largest value is not necessarily latest; track chronological sequence key.

</details>