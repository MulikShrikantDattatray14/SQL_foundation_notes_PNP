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

## Supplement — JSON and semi-structured data

<details>
<summary>122. Explain JSON storage and versions and edge cases.</summary>

SQLite JSON text uses TEXT; JSON functions default built-in since 3.38, JSONB BLOB since 3.45, unlike PostgreSQL JSONB. JSON5 input since 3.42; one-argument JSON_VALID tests strict JSON. Check installed features.

</details>

<details>
<summary>123. Write the JSON storage and versions practice query.</summary>

SELECT sqlite_version(),json_valid('{"a":1}');

</details>

<details>
<summary>124. Predict JSON storage and versions fixture output.</summary>

Version varies; validity 1.

</details>

<details>
<summary>125. Explain Paths and scalar extraction and edge cases.</summary>

Paths start $, object keys via dot, arrays zero-based, [#-1] last element. Single JSON_EXTRACT scalar yields SQL value, containers yield JSON text; multiple paths yield JSON array. Missing path yields SQL NULL.

</details>

<details>
<summary>126. Write the Paths and scalar extraction practice query.</summary>

SELECT json_extract('{"a":[10,20],"b":"Pune"}','$.a[#-1]'),json_extract('{"a":1,"b":2}','$.a','$.b');

</details>

<details>
<summary>127. Predict Paths and scalar extraction fixture output.</summary>

20; [1,2].

</details>

<details>
<summary>128. Explain JSON operators and types and edge cases.</summary>

-> yields JSON representation as text; ->> yields SQL scalar or text representation for container. JSON_TYPE distinguishes JSON null ('null') from absent path (SQL NULL), and booleans from integers. TYPEOF reports SQL storage class. Operators introduced 3.38.

</details>

<details>
<summary>129. Write the JSON operators and types practice query.</summary>

SELECT '{"a":null}'->'$.a', '{"a":null}'->>'$.a',json_type('{"a":null}','$.a'),json_type('{}','$.a'),typeof(json_extract('{"a":true}','$.a'));

</details>

<details>
<summary>130. Predict JSON operators and types fixture output.</summary>

Text null; SQL NULL; text null; SQL NULL; integer.

</details>

<details>
<summary>131. Explain Validation and safe extraction and edge cases.</summary>

JSON_VALID returns 1 for well-formed strict JSON, 0 for invalid non-NULL input, NULL for SQL NULL. Valid JSON may be scalar or wrong shape. Use lazy CASE guard before parsing malformed payload; validate required types, fields and domain rules. CHECK with NULL may pass unless NOT NULL enforced.

</details>

<details>
<summary>132. Write the Validation and safe extraction practice query.</summary>

WITH t(id,j) AS (VALUES(1,'{"a":10}'),(2,'bad'),(3,NULL),(4,'[]')) SELECT id,CASE WHEN json_valid(j) THEN json_type(j) END AS shape,CASE WHEN json_valid(j) THEN json_extract(j,'$.a') END AS a FROM t ORDER BY id;

</details>

<details>
<summary>133. Predict Validation and safe extraction fixture output.</summary>

1 object 10; 2 NULL NULL; 3 NULL NULL; 4 array NULL.

</details>

<details>
<summary>134. Explain Numeric types and missingness and edge cases.</summary>

Do not blindly CAST arbitrary strings: SQLite may convert invalid text to zero. Validate JSON_TYPE integer/real before accepting numeric fields; define policy for numeric strings, booleans, missing and null. Avoid conflating absent amount and zero.

</details>

<details>
<summary>135. Write the Numeric types and missingness practice query.</summary>

WITH t(j) AS (VALUES('{"a":10}'),('{"a":"bad"}'),('{"a":true}'),('{"a":null}'),('{}')) SELECT json_type(j,'$.a'),CASE WHEN json_type(j,'$.a') IN ('integer','real') THEN json_extract(j,'$.a') END FROM t;

</details>

<details>
<summary>136. Predict Numeric types and missingness fixture output.</summary>

integer 10; text NULL; true NULL; null NULL; NULL NULL.

</details>

<details>
<summary>137. Explain Array lengths and membership and edge cases.</summary>

JSON_ARRAY_LENGTH returns array size, 0 for existing nonarray, NULL for absent path. JSON_EACH expands immediate children or a primitive itself. Require array shape when intended. EXISTS avoids multiplication when checking membership.

</details>

<details>
<summary>138. Write the Array lengths and membership practice query.</summary>

WITH t(id,j) AS (VALUES(1,'["SQL","SQL","Python"]'),(2,'[]'),(3,'["Spark"]')) SELECT id,json_array_length(j) FROM t WHERE EXISTS(SELECT 1 FROM json_each(t.j) e WHERE e.type='text' AND e.value='SQL');

</details>

<details>
<summary>139. Predict Array lengths and membership fixture output.</summary>

1,3.

</details>

<details>
<summary>140. Explain JSON_EACH flattening and edge cases.</summary>

Table-valued JSON_EACH emits immediate object fields or array elements. key is array index or object key, value is element, type reports JSON type, atom is SQL primitive or NULL for containers. Use correlated CROSS JOIN or JOIN; array order by integer key.

</details>

<details>
<summary>141. Write the JSON_EACH flattening practice query.</summary>

WITH t(id,j) AS (VALUES(101,'{"orders":[{"p":"Laptop","a":50000},{"p":"Mouse","a":1000}]}')) SELECT t.id,e.key,json_extract(e.value,'$.p'),json_extract(e.value,'$.a') FROM t CROSS JOIN json_each(t.j,'$.orders') e ORDER BY t.id,e.key;

</details>

<details>
<summary>142. Predict JSON_EACH flattening fixture output.</summary>

101,0,Laptop,50000; 101,1,Mouse,1000.

</details>

<details>
<summary>143. Explain Preserve parents with empty arrays and edge cases.</summary>

CROSS JOIN removes parents with no children. LEFT JOIN JSON_EACH ON true preserves them; count e.key for array members, not COUNT(*) or COUNT(value) (JSON null array element still exists). Guard invalid/wrong-shaped documents and child types.

</details>

<details>
<summary>144. Write the Preserve parents with empty arrays practice query.</summary>

WITH t(id,j) AS (VALUES(1,'[null,10]'),(2,'[]'),(3,'bad')) SELECT t.id,COUNT(e.key) FROM t LEFT JOIN json_each(CASE WHEN json_valid(j) THEN CASE WHEN json_type(j)='array' THEN j ELSE '[]' END ELSE '[]' END) e ON 1=1 GROUP BY t.id ORDER BY t.id;

</details>

<details>
<summary>145. Predict Preserve parents with empty arrays fixture output.</summary>

1:2; 2:0; 3:0. Invalid record should separately be flagged.

</details>

<details>
<summary>146. Explain Nested arrays and fanout and edge cases.</summary>

Chain expansion for parent-child arrays, keeping parent ID and both indexes. For heterogeneous elements guard JSON extraction using CASE and element type. Independent sibling arrays create Cartesian fanout; aggregate separately unless combinations intended.

</details>

<details>
<summary>147. Write the Nested arrays and fanout practice query.</summary>

WITH t(j) AS (VALUES('{"orders":[{"id":1,"items":[{"p":"A","q":2},{"p":"B","q":1}]},{"id":2,"items":[{"p":"C","q":3}]}]}')) SELECT json_extract(o.value,'$.id'),i.key,json_extract(i.value,'$.p'),json_extract(i.value,'$.q') FROM t CROSS JOIN json_each(t.j,'$.orders') o CROSS JOIN json_each(o.value,'$.items') i ORDER BY o.key,i.key;

</details>

<details>
<summary>148. Predict Nested arrays and fanout fixture output.</summary>

1,0,A,2; 1,1,B,1; 2,0,C,3.

</details>

<details>
<summary>149. Explain JSON_TREE recursive traversal and edge cases.</summary>

JSON_TREE traverses full nested structure including root. fullkey gives location, path parent location, id/parent traversal bookkeeping not durable identifiers. Filter type NOT IN ('object','array') to retain leaves including explicit null; atom IS NOT NULL drops nulls.

</details>

<details>
<summary>150. Write the JSON_TREE recursive traversal practice query.</summary>

SELECT fullkey,type,atom FROM json_tree('{"a":[1,null],"b":{"c":"x"}}') WHERE type NOT IN ('object','array') ORDER BY fullkey;

</details>

<details>
<summary>151. Predict JSON_TREE recursive traversal fixture output.</summary>

$.a[0] integer 1; $.a[1] null NULL; $.b.c text x.

</details>

<details>
<summary>152. Explain JSON construction and quoting and edge cases.</summary>

JSON_OBJECT and JSON_ARRAY construct JSON; JSON_QUOTE encodes SQL value; JSON() parses/normalizes valid JSON. SQL text that looks like JSON is normally quoted as a string in value arguments unless explicitly marked JSON (or directly produced by JSON function / ->). Reapply JSON() across query boundaries as necessary.

</details>

<details>
<summary>153. Write the JSON construction and quoting practice query.</summary>

SELECT json_object('a','[1,2]'),json_object('a',json('[1,2]')),json_array(1,NULL,'x');

</details>

<details>
<summary>154. Predict JSON construction and quoting fixture output.</summary>

{"a":"[1,2]"}; {"a":[1,2]}; [1,null,"x"].

</details>

<details>
<summary>155. Explain JSON aggregation and round trip and edge cases.</summary>

JSON_GROUP_ARRAY and JSON_GROUP_OBJECT aggregate rows. Explicit ordering required for stable array order; aggregate ORDER BY syntax since 3.44, use modern build (3.45+ recommended for ordered JSON object aggregation). Filter placeholder rows after LEFT JOIN using child ID; empty JSON array result. Validate object keys unique and non-NULL.

</details>

<details>
<summary>156. Write the JSON aggregation and round trip practice query.</summary>

WITH c(id) AS (VALUES(1),(2)),o(id,cid,p) AS (VALUES(10,1,'A'),(11,1,'B')) SELECT c.id,json_group_array(json_object('id',o.id,'p',o.p)) FILTER(WHERE o.id IS NOT NULL) FROM c LEFT JOIN o ON c.id=o.cid GROUP BY c.id ORDER BY c.id;

</details>

<details>
<summary>157. Predict JSON aggregation and round trip fixture output.</summary>

1 array of two objects (order unspecified); 2 [].

</details>

<details>
<summary>158. Explain JSON modification and merge patch and edge cases.</summary>

JSON_SET creates or replaces, JSON_INSERT creates only, JSON_REPLACE replaces only, JSON_REMOVE removes paths, JSON_PATCH applies merge patch (arrays replaced as units, object null removes key). Array removals apply left-to-right; deleting indexes changes subsequent positions. Functions return modified value; UPDATE persists it.

</details>

<details>
<summary>159. Write the JSON modification and merge patch practice query.</summary>

SELECT json_set('{"a":1}','$.a',2,'$.b',3),json_insert('{"a":1}','$.a',2),json_replace('{}','$.a',2),json_remove('[10,20,30]','$[1]'),json_patch('{"a":1,"b":2}','{"a":null}');

</details>

<details>
<summary>160. Predict JSON modification and merge patch fixture output.</summary>

{"a":2,"b":3}; {"a":1}; {}; [10,30]; {"b":2}.

</details>

<details>
<summary>161. Explain Practical event transformation and edge cases.</summary>

Validate before parse, enforce object/array shape, preserve raw event ID and ordinal, check child schema and calculate at item grain. Reject/quarantine invalid data rather than silently treating it as zero. For money use integer minor units and enforce sensible ranges.

</details>

<details>
<summary>162. Write the Practical event transformation practice query.</summary>

WITH raw(id,j) AS (VALUES(1,'{"items":[{"sku":"A","qty":2,"price":100},{"sku":"B","qty":1,"price":50}]}'),(2,'invalid')),safe AS (SELECT id,CASE WHEN json_valid(j) THEN j ELSE '{}' END AS j FROM raw),items AS (SELECT safe.id,e.key,CASE WHEN e.type='object' THEN e.value ELSE '{}' END AS item FROM safe CROSS JOIN json_each(CASE WHEN json_type(j,'$.items')='array' THEN json_extract(j,'$.items') ELSE '[]' END) e) SELECT id,SUM(json_extract(item,'$.qty')*json_extract(item,'$.price')) FROM items WHERE json_type(item,'$.qty')='integer' AND json_type(item,'$.price')='integer' GROUP BY id;

</details>

<details>
<summary>163. Predict Practical event transformation fixture output.</summary>

1,250; invalid event 2 requires separate quarantine.

</details>

<details>
<summary>164. Explain Dialect portability and indexing and edge cases.</summary>

SQLite JSON_EACH/TREE; PostgreSQL jsonb_array_elements; BigQuery UNNEST and JSON_VALUE; Snowflake FLATTEN and path expressions; SQL Server OPENJSON. These are conceptual mappings, not interchangeable syntax. Frequently queried paths can use expression indexes or generated columns with validated JSON and matching predicates. Chapter 08 covers plans.

</details>

<details>
<summary>165. Write the Dialect portability and indexing practice query.</summary>

CREATE TEMP TABLE json06_index_demo(id INTEGER PRIMARY KEY,j TEXT NOT NULL CHECK(json_valid(j))); CREATE INDEX json06_customer_idx ON json06_index_demo(json_extract(j,'$.customer_id')); EXPLAIN QUERY PLAN SELECT id FROM json06_index_demo WHERE json_extract(j,'$.customer_id')=101; DROP TABLE json06_index_demo;

</details>

<details>
<summary>166. Predict Dialect portability and indexing fixture output.</summary>

Plan depends on environment; inspect index usage.

</details>