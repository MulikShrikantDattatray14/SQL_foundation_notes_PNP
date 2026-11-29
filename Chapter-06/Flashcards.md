# Chapter 6 — Interview revision flashcards

Recall before revealing each answer.

<details>
<summary>1. What is a function?</summary>

A reusable operation that accepts inputs and produces a result.

</details>

<details>
<summary>2. What is a built-in function?</summary>

A predefined function provided by the database engine.

</details>

<details>
<summary>3. What is an argument?</summary>

A value supplied to a function.

</details>

<details>
<summary>4. What does CONCAT do?</summary>

Combines strings.

</details>

<details>
<summary>5. Does CONCAT automatically add spaces?</summary>

No; supply a separator explicitly.

</details>

<details>
<summary>6. What SQLite operator concatenates strings?</summary>

||.

</details>

<details>
<summary>7. Which SQLite version introduced CONCAT?</summary>

3.44.0.

</details>

<details>
<summary>8. What is '10' || '20'?</summary>

Text 1020.

</details>

<details>
<summary>9. What happens when concatenating text and NULL using ||?</summary>

The result is NULL.

</details>

<details>
<summary>10. How does newer SQLite CONCAT handle NULL?</summary>

It ignores NULL arguments.

</details>

<details>
<summary>11. How do you write a single-line SQL comment?</summary>

Use --.

</details>

<details>
<summary>12. How do you write a block comment?</summary>

Use /* ... */.

</details>

<details>
<summary>13. What is the SSMS comment shortcut?</summary>

Ctrl+K followed by Ctrl+C.

</details>

<details>
<summary>14. What is a substring?</summary>

A contiguous portion of a string.

</details>

<details>
<summary>15. What are the SUBSTR arguments?</summary>

Source, starting position, length.

</details>

<details>
<summary>16. What does SUBSTR('Bangalore',1,4) return?</summary>

Bang.

</details>

<details>
<summary>17. What does SUBSTR('Bangalore',2,4) return?</summary>

anga.

</details>

<details>
<summary>18. Does the third SUBSTR argument represent an end index?</summary>

No; it represents the number of characters.

</details>

<details>
<summary>19. What is the difference between LIKE and SUBSTR?</summary>

LIKE tests a pattern; SUBSTR extracts text.

</details>

<details>
<summary>20. What does CHARINDEX do in SQL Server?</summary>

Finds the first occurrence position of a literal substring.

</details>

<details>
<summary>21. What is its SQLite equivalent?</summary>

INSTR(source,search).

</details>

<details>
<summary>22. How do CHARINDEX and INSTR argument orders differ?</summary>

CHARINDEX(search,source); INSTR(source,search).

</details>

<details>
<summary>23. What is INSTR('Bangalore','a')?</summary>

2, the first occurrence.

</details>

<details>
<summary>24. What does INSTR return for no match?</summary>

0.

</details>

<details>
<summary>25. What does INSTR return for a NULL argument?</summary>

NULL.

</details>

<details>
<summary>26. Is SQLite INSTR case-sensitive?</summary>

Yes, for ordinary text.

</details>

<details>
<summary>27. Why avoid hardcoding email username length?</summary>

Different usernames contain different numbers of characters.

</details>

<details>
<summary>28. How do you locate the @ separator?</summary>

INSTR(email_id,'@').

</details>

<details>
<summary>29. How do you extract username?</summary>

SUBSTR(email_id,1,INSTR(email_id,'@')-1).

</details>

<details>
<summary>30. Why subtract one for username?</summary>

To exclude @ from the extracted prefix.

</details>

<details>
<summary>31. How do you extract domain?</summary>

SUBSTR(email_id,INSTR(email_id,'@')+1).

</details>

<details>
<summary>32. Why add one for domain?</summary>

To start immediately after @.

</details>

<details>
<summary>33. Can you omit SUBSTR length in SQLite?</summary>

Yes; it extracts through the end.

</details>

<details>
<summary>34. What does the original domain solution use as length?</summary>

The complete email length, which is sufficient.

</details>

<details>
<summary>35. What are basic email extraction edge cases?</summary>

Missing @, multiple @, empty local part/domain, NULL.

</details>

<details>
<summary>36. Are basic separator checks complete email validation?</summary>

No.

</details>

<details>
<summary>37. What does GROUP BY do?</summary>

Forms groups of records sharing grouping-key values.

</details>

<details>
<summary>38. Why use GROUP BY with SUM?</summary>

To calculate a separate total per group.

</details>

<details>
<summary>39. What is a grouping key?</summary>

A column or expression defining which records belong together.

</details>

<details>
<summary>40. What is result grain?</summary>

What one output row represents.

</details>

<details>
<summary>41. What is the grain of GROUP BY customer_id?</summary>

One row per customer group.

</details>

<details>
<summary>42. How many customer groups are in the lecture shop example?</summary>

Four.

</details>

<details>
<summary>43. What is total sales for customer 1?</summary>

150000.

</details>

<details>
<summary>44. What is total sales for customer 2?</summary>

250050, using the original purchase amounts.

</details>

<details>
<summary>45. What is total sales for customer 3?</summary>

40000.

</details>

<details>
<summary>46. What is total sales for customer 4?</summary>

50040.

</details>

<details>
<summary>47. What is the total of all seven purchases?</summary>

490090.

</details>

<details>
<summary>48. How do you calculate customer-wise sales?</summary>

SELECT customer_id,SUM(amount) FROM orders GROUP BY customer_id.

</details>

<details>
<summary>49. How do you calculate product-wise sales?</summary>

Group by product_name and SUM(amount).

</details>

<details>
<summary>50. Can GROUP BY be used without aggregation?</summary>

Yes; DISTINCT may be clearer for unique values.

</details>

<details>
<summary>51. How do you choose a grouping key?</summary>

Identify the entity or dimension requested by 'each' or 'per'.

</details>

<details>
<summary>52. How do you choose an aggregate?</summary>

Identify whether the question asks for total, count, average, min or max.

</details>

<details>
<summary>53. What does COUNT(*) count?</summary>

Rows.

</details>

<details>
<summary>54. What does COUNT(order_id) count?</summary>

Non-NULL order_id occurrences.

</details>

<details>
<summary>55. When do COUNT(*) and COUNT(order_id) agree?</summary>

When order_id is never NULL, as with our primary key.

</details>

<details>
<summary>56. Does COUNT(customer_id) count unique customers?</summary>

No; it counts non-NULL occurrences.

</details>

<details>
<summary>57. How do you count distinct people?</summary>

COUNT(DISTINCT customer_id).

</details>

<details>
<summary>58. How do you group by payment ID?</summary>

GROUP BY payment_id.

</details>

<details>
<summary>59. What is the SQLite equivalent of MONTH(order_date)?</summary>

STRFTIME('%m',order_date).

</details>

<details>
<summary>60. Why use year-month for multi-year data?</summary>

To avoid merging the same month across different years.

</details>

<details>
<summary>61. How do you group by month and payment ID?</summary>

GROUP BY STRFTIME('%m',order_date),payment_id.

</details>

<details>
<summary>62. Do two grouping columns create two separate independent groups?</summary>

No; each group represents a unique combination.

</details>

<details>
<summary>63. What is the portable GROUP BY rule?</summary>

Selected non-aggregate expressions should be grouped or otherwise have a well-defined group value.

</details>

<details>
<summary>64. Does SQLite always reject an ungrouped selected column?</summary>

No; it permits bare columns, whose value can be unspecified.

</details>

<details>
<summary>65. Should you add columns to GROUP BY just to silence errors?</summary>

No; that changes the result grain.

</details>

<details>
<summary>66. Can a grouping column be absent from SELECT?</summary>

Yes, but the result may be difficult to interpret.

</details>

<details>
<summary>67. Does reversing the order of the same grouping expressions change the groups?</summary>

No, for ordinary GROUP BY.

</details>

<details>
<summary>68. Does GROUP BY guarantee sorted output?</summary>

No; use ORDER BY.

</details>

<details>
<summary>69. Can ORDER BY refer to a SELECT alias?</summary>

Yes.

</details>

<details>
<summary>70. What is the recommended query-writing approach?</summary>

Identify grain, keys, measure, aggregate, then write and verify.

</details>

<details>
<summary>71. Was HAVING explained in detail in Lecture 6?</summary>

No; it was announced for the next class.

</details>

<details>
<summary>72. Was logical query execution order taught in Lecture 6?</summary>

No; it was announced for the next class.

</details>

[Interactive version](Flashcards.html) · [Notes](Notes.md) · [Index](../README.md)


## Lecture 14 additions

<details>
<summary>73. What does CONCAT_WS mean?</summary>

Concatenate with separator.

</details>

<details>
<summary>74. What is the first CONCAT_WS argument?</summary>

The separator.

</details>

<details>
<summary>75. What is CONCAT_WS('@','A','B','C')?</summary>

A@B@C.

</details>

<details>
<summary>76. How does SQLite CONCAT_WS handle NULL values after the separator?</summary>

It skips them; empty strings are not skipped.

</details>

<details>
<summary>77. What SQLite version introduced CONCAT_WS?</summary>

3.44.0.

</details>


## Advanced string manipulation supplement

<details>
<summary>78. What does REPLACE do?</summary>

Replaces all nonoverlapping literal matches.

</details>

<details>
<summary>79. Does REPLACE use regex?</summary>

No; case-sensitive literal matching.

</details>

<details>
<summary>80. What if REPLACE search string is empty?</summary>

Original string is returned.

</details>

<details>
<summary>81. Why keep phone numbers as TEXT?</summary>

Preserve leading zeros and identifier semantics.

</details>

<details>
<summary>82. How count nonoverlapping substring occurrences?</summary>

(LENGTH(s)-LENGTH(REPLACE(s,t,'')))/NULLIF(LENGTH(t),0).

</details>

<details>
<summary>83. How many overlapping ana matches in banana?</summary>

2; nonoverlapping count is 1.

</details>

<details>
<summary>84. How count overlapping matches?</summary>

Scan each character start position and compare SUBSTR to target.

</details>

<details>
<summary>85. What does LENGTH(TEXT) count?</summary>

Unicode code points before embedded NUL, not grapheme clusters.

</details>

<details>
<summary>86. What does LENGTH(BLOB) count?</summary>

Bytes.

</details>

<details>
<summary>87. Does default SQLite LOWER handle full Unicode case folding?</summary>

No; ASCII-oriented.

</details>

<details>
<summary>88. What does GROUP_CONCAT do?</summary>

Aggregates non-NULL strings per group.

</details>

<details>
<summary>89. Default GROUP_CONCAT separator?</summary>

Comma.

</details>

<details>
<summary>90. Does GROUP_CONCAT retain duplicates?</summary>

Yes, unless explicitly deduplicated.

</details>

<details>
<summary>91. Does GROUP_CONCAT skip empty strings?</summary>

No; skips NULL only.

</details>

<details>
<summary>92. GROUP_CONCAT of all NULLs?</summary>

NULL.

</details>

<details>
<summary>93. Does outer ORDER BY order concatenated elements?</summary>

No.

</details>

<details>
<summary>94. SQLite ordered aggregate argument support version?</summary>

3.44.0+.

</details>

<details>
<summary>95. SQLite STRING_AGG equivalent?</summary>

Alias of GROUP_CONCAT with separator, since 3.44.0.

</details>

<details>
<summary>96. How combine DISTINCT and custom separator?</summary>

Deduplicate in CTE/subquery before aggregation.

</details>

<details>
<summary>97. Why not replace commas after GROUP_CONCAT DISTINCT?</summary>

Values may contain commas.

</details>

<details>
<summary>98. How guarantee order on earlier window-capable SQLite?</summary>

Ordered GROUP_CONCAT window with explicit full frame and select one row per group.

</details>

<details>
<summary>99. Does SQLite have core STRING_SPLIT?</summary>

No; recursive CTE or JSON_EACH for actual JSON arrays.

</details>

<details>
<summary>100. Why append sentinel delimiter?</summary>

Ensures every token, including final and empty tokens, is processed.

</details>

<details>
<summary>101. How preserve token order?</summary>

Carry position counter and final ORDER BY.

</details>

<details>
<summary>102. How extract nth token?</summary>

Split into rows then filter pos=n.

</details>

<details>
<summary>103. How extract last token?</summary>

Rank token positions descending and select first.

</details>

<details>
<summary>104. Does recursive delimiter splitting parse quoted CSV?</summary>

No.

</details>

<details>
<summary>105. How handle multi-character delimiter?</summary>

Advance by LENGTH(delimiter), not one.

</details>

<details>
<summary>106. How test ASCII digit character?</summary>

ch GLOB '[0-9]'.

</details>

<details>
<summary>107. How test contains digit?</summary>

s GLOB '*[0-9]*'.

</details>

<details>
<summary>108. How validate unsigned digit string?</summary>

Nonempty and NOT GLOB '*[^0-9]*'; check range separately.

</details>

<details>
<summary>109. LIKE literal percent pattern?</summary>

LIKE '%!%%' ESCAPE '!'.

</details>

<details>
<summary>110. Does core SQLite provide regex engine?</summary>

No; REGEXP requires registered function.

</details>

<details>
<summary>111. How extract all digits while preserving zeros?</summary>

Scan or recursively accumulate digit characters as text.

</details>

<details>
<summary>112. How check palindrome without REVERSE?</summary>

Compare symmetric character positions after defined normalization.

</details>

<details>
<summary>113. How check anagrams reliably?</summary>

Compare character frequencies in both directions.

</details>

<details>
<summary>114. Why not compare DISTINCT characters for anagrams?</summary>

Character multiplicities matter.

</details>

<details>
<summary>115. How count users after tag explosion?</summary>

COUNT(DISTINCT user_id) at required grain.

</details>

<details>
<summary>116. How preserve original row if nth token absent?</summary>

LEFT JOIN token result to source.

</details>

<details>
<summary>117. What does PRINTF('%05d',42) return?</summary>

Text '00042'.

</details>

<details>
<summary>118. Is masking encryption?</summary>

No.

</details>

<details>
<summary>119. Is basic email separator validation complete validation?</summary>

No.

</details>

<details>
<summary>120. What must be defined before splitting?</summary>

Delimiter, empty token, NULL, escape and ordering policies.

</details>

<details>
<summary>121. When use JSON_EACH?</summary>

When source is a valid JSON array and JSON support is available.

</details>