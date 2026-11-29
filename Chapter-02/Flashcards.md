# Chapter 2 — Interview revision flashcards

Try answering independently before revealing each answer.

<details>
<summary>1. What is a data type?</summary>

A definition describing the kind of value that can be represented or processed.

</details>

<details>
<summary>2. What is a character?</summary>

An individual symbol, such as A, 7 or @.

</details>

<details>
<summary>3. What is a string?</summary>

A sequence of characters.

</details>

<details>
<summary>4. What is CHAR?</summary>

A traditional fixed-length character data type.

</details>

<details>
<summary>5. What is VARCHAR?</summary>

A traditional variable-length character data type with a declared maximum length.

</details>

<details>
<summary>6. What is the main difference between CHAR and VARCHAR?</summary>

CHAR is fixed-length and generally padded; VARCHAR is variable-length and generally not padded.

</details>

<details>
<summary>7. When should CHAR be used?</summary>

When values have a known fixed length in a database that implements CHAR behaviour.

</details>

<details>
<summary>8. When should VARCHAR be used?</summary>

When values have varying lengths, such as names and emails.

</details>

<details>
<summary>9. Is CHAR always faster than VARCHAR?</summary>

No. Performance depends on the database engine, storage format and workload.

</details>

<details>
<summary>10. Does SQLite pad CHAR values?</summary>

No. CHAR receives TEXT affinity without automatic fixed-length padding.

</details>

<details>
<summary>11. Does SQLite enforce VARCHAR(20) length?</summary>

No. Use a CHECK constraint with LENGTH() to enforce it.

</details>

<details>
<summary>12. How do we enforce a maximum string length?</summary>

CHECK (LENGTH(column_name) &lt;= maximum_length).

</details>

<details>
<summary>13. What is INTEGER?</summary>

A storage class for whole numbers.

</details>

<details>
<summary>14. What is the traditional difference between INT and BIGINT?</summary>

INT is typically 32-bit; BIGINT is typically 64-bit.

</details>

<details>
<summary>15. What integer range does SQLite support?</summary>

Signed 64-bit integers, from -2^63 to 2^63 - 1.

</details>

<details>
<summary>16. Why should phone numbers be stored as TEXT?</summary>

They are identifiers, and text preserves leading zeros and formatting.

</details>

<details>
<summary>17. What is REAL in SQLite?</summary>

The storage class for floating-point numerical values.

</details>

<details>
<summary>18. What is decimal precision?</summary>

The total number of digits in a fixed-precision decimal representation.

</details>

<details>
<summary>19. What is decimal scale?</summary>

The number of digits after the decimal point.

</details>

<details>
<summary>20. Why can floating-point arithmetic be unsuitable for money?</summary>

Binary floating-point values can introduce rounding errors.

</details>

<details>
<summary>21. How can SQLite store money exactly?</summary>

Store amounts in integer minor units, such as paise.

</details>

<details>
<summary>22. What does DATE represent?</summary>

A calendar date without a time component.

</details>

<details>
<summary>23. What does DATETIME represent?</summary>

A combination of date and time.

</details>

<details>
<summary>24. What is a timestamp?</summary>

A value representing time associated with an event.

</details>

<details>
<summary>25. Does every TIMESTAMP automatically capture insertion time?</summary>

No. Automatic time assignment depends on the database and column definition.

</details>

<details>
<summary>26. What is the Year 2038 problem?</summary>

An overflow limitation in systems using signed 32-bit Unix timestamps.

</details>

<details>
<summary>27. Does SQLite have a dedicated date/time storage class?</summary>

No. Date/time values can be represented using TEXT, INTEGER or REAL.

</details>

<details>
<summary>28. How do we automatically capture creation time in SQLite?</summary>

Use DEFAULT CURRENT_TIMESTAMP.

</details>

<details>
<summary>29. Which time zone does SQLite CURRENT_TIMESTAMP use?</summary>

UTC.

</details>

<details>
<summary>30. What is event time?</summary>

The time at which the actual business event occurred.

</details>

<details>
<summary>31. What is ingestion time?</summary>

The time at which the record entered the destination system.

</details>

<details>
<summary>32. What are SQLite's five storage classes?</summary>

NULL, INTEGER, REAL, TEXT and BLOB.

</details>

<details>
<summary>33. What is type affinity?</summary>

The preferred type of a column in SQLite.

</details>

<details>
<summary>34. What does TYPEOF() return?</summary>

The actual storage class of an expression or value.

</details>

<details>
<summary>35. What is a STRICT table?</summary>

A SQLite table that enforces more restrictive typing rules.

</details>

<details>
<summary>36. What is a constraint?</summary>

A rule applied to a table or column to maintain valid data.

</details>

<details>
<summary>37. What is NULL?</summary>

A marker representing missing, absent or unknown information.

</details>

<details>
<summary>38. Is NULL the same as zero or an empty string?</summary>

No. They represent different values or states.

</details>

<details>
<summary>39. How do we check whether a value is NULL?</summary>

Use IS NULL or IS NOT NULL.

</details>

<details>
<summary>40. What is NOT NULL?</summary>

A constraint preventing a column from storing NULL.

</details>

<details>
<summary>41. Does NOT NULL prevent empty strings?</summary>

No. An empty string is not NULL.

</details>

<details>
<summary>42. What is UNIQUE?</summary>

A constraint preventing duplicate non-NULL key values.

</details>

<details>
<summary>43. Can a UNIQUE column contain multiple NULL values in SQLite?</summary>

Yes, unless another constraint prevents NULL.

</details>

<details>
<summary>44. What is DEFAULT?</summary>

A predefined value supplied when a column is omitted during insertion.

</details>

<details>
<summary>45. Does DEFAULT replace explicitly inserted NULL?</summary>

No, not under ordinary insertion behaviour.

</details>

<details>
<summary>46. What is CHECK?</summary>

A constraint that validates values against a specified condition.

</details>

<details>
<summary>47. Does CHECK(age &gt; 18) accept age 18?</summary>

No. The condition requires age to be strictly greater than 18.

</details>

<details>
<summary>48. Does CHECK automatically prevent NULL?</summary>

No. A NULL CHECK result normally passes in SQLite.

</details>

<details>
<summary>49. What is a primary key?</summary>

A chosen key that uniquely identifies each record in a table.

</details>

<details>
<summary>50. What are the fundamental primary-key properties?</summary>

Uniqueness and non-nullability.

</details>

<details>
<summary>51. How many primary key definitions can a table have?</summary>

One, which can include multiple columns.

</details>

<details>
<summary>52. What is a composite primary key?</summary>

A primary key consisting of two or more columns.

</details>

<details>
<summary>53. What is special about SQLite INTEGER PRIMARY KEY?</summary>

It aliases the row identifier and can automatically generate integer IDs.

</details>

<details>
<summary>54. What is the difference between PRIMARY KEY and UNIQUE?</summary>

PRIMARY KEY identifies records; UNIQUE prevents duplicate values in specified columns.

</details>

<details>
<summary>55. What is a foreign key?</summary>

A key that references a qualifying key in a related table.

</details>

<details>
<summary>56. What is a parent table?</summary>

The table containing the referenced key.

</details>

<details>
<summary>57. What is a child table?</summary>

The table containing the foreign key.

</details>

<details>
<summary>58. What is referential integrity?</summary>

Maintaining valid relationships between related records.

</details>

<details>
<summary>59. Can foreign key values be duplicated?</summary>

Yes. Multiple child records may reference the same parent.

</details>

<details>
<summary>60. Can foreign key values be NULL?</summary>

Yes, unless the foreign key column is also NOT NULL.

</details>

<details>
<summary>61. Can a non-NULL foreign key reference a nonexistent parent?</summary>

No, when foreign key enforcement is active.

</details>

<details>
<summary>62. How do we enable foreign key enforcement in SQLite?</summary>

PRAGMA foreign_keys = ON;

</details>

<details>
<summary>63. Can a foreign key reference a UNIQUE key?</summary>

Yes, when the parent key satisfies the database's referencing requirements.

</details>

<details>
<summary>64. What is the difference between PRIMARY KEY and FOREIGN KEY?</summary>

PRIMARY KEY identifies a record; FOREIGN KEY establishes a valid reference.

</details>

<details>
<summary>65. What is the difference between data types and constraints?</summary>

Data types describe values; constraints enforce rules on stored data.

</details>

[Interactive version](Flashcards.html) (download and open in browser) · [Notes](Notes.md) · [Index](../README.md)


## Lecture 14 additions

<details>
<summary>66. How do SQLite LENGTH and SQL Server LEN differ for trailing spaces?</summary>

SQLite LENGTH includes trailing spaces; SQL Server LEN excludes them.

</details>

<details>
<summary>67. Does LENGTH count table rows?</summary>

No; it measures a text value per row.

</details>

<details>
<summary>68. What is SQLite's equivalent of DATEADD(day,-8,'2023-01-01')?</summary>

DATE('2023-01-01','-8 days'), yielding 2022-12-24.

</details>

<details>
<summary>69. How do you convert an ISO date to datetime in SQLite?</summary>

DATETIME(date), supplying midnight, not actual event time.

</details>

<details>
<summary>70. How do you extract the UTC date from CURRENT_TIMESTAMP?</summary>

DATE(CURRENT_TIMESTAMP).

</details>


## Numerical precision supplement

<details>
<summary>71. What is 5/2 in SQLite?</summary>

2 (integer).

</details>

<details>
<summary>72. What is -5/2?</summary>

-2; integer division truncates toward zero.

</details>

<details>
<summary>73. What is 5.0/2?</summary>

2.5 (REAL).

</details>

<details>
<summary>74. Why cast before dividing?</summary>

Casting afterward cannot recover discarded fractions.

</details>

<details>
<summary>75. How do you calculate percentage safely?</summary>

100.0*n/NULLIF(d,0).

</details>

<details>
<summary>76. What does SQLite division by zero return?</summary>

NULL.

</details>

<details>
<summary>77. What does 'abc'+3 return in SQLite?</summary>

3; arithmetic coerces invalid numeric text to zero.

</details>

<details>
<summary>78. Is CAST a validation function?</summary>

No; malformed text may produce zero or a numeric prefix.

</details>

<details>
<summary>79. What is CAST('12abc' AS INTEGER)?</summary>

12.

</details>

<details>
<summary>80. What is CAST('123e+5' AS INTEGER)?</summary>

123; integer CAST reads integer prefix.

</details>

<details>
<summary>81. What is 10='10' for standalone literals?</summary>

0; integer and text storage classes differ.

</details>

<details>
<summary>82. What is '100'&lt;'20'?</summary>

True; lexical comparison.

</details>

<details>
<summary>83. Can column affinity affect comparisons?</summary>

Yes; it can convert the opposite operand.

</details>

<details>
<summary>84. Does SQLite DECIMAL(10,2) enforce scale?</summary>

No; NUMERIC affinity.

</details>

<details>
<summary>85. What happens when ordinary integer arithmetic overflows?</summary>

SQLite promotes to approximate REAL.

</details>

<details>
<summary>86. Can SUM of integers overflow?</summary>

Yes; integer overflow raises an error.

</details>

<details>
<summary>87. How do SUM and TOTAL differ on empty input?</summary>

SUM returns NULL; TOTAL returns 0.0 REAL.

</details>

<details>
<summary>88. Does ROUND enforce fixed decimal storage?</summary>

No.

</details>

<details>
<summary>89. Why avoid averaging averages?</summary>

Groups may have unequal sizes; weight by their counts.

</details>

<details>
<summary>90. How do you calculate weighted average unit price?</summary>

SUM(price*quantity)*1.0/NULLIF(SUM(quantity),0).

</details>