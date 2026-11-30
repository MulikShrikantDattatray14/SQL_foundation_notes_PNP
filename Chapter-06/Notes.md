# SQL Mastery — Chapter 6: Built-in Functions, String Extraction and GROUP BY

**Level:** Beginner to strong fundamentals  
**Dialect:** SQLite  
**Source:** PNP Lecture 6 transcript  
**Objective:** Combine string functions dynamically and perform group-level aggregation.

# PART A — BUILT-IN FUNCTIONS

## 1. Functions and arguments

A function is a reusable operation: supply inputs, apply logic, obtain output. The instructor illustrates an addition function accepting a and b and returning a+b, and a microwave accepting raw ingredients and producing cooked food. Built-in functions already exist in the database engine; we use them without implementing their internals. Parameters describe inputs; arguments are supplied values.

## 2. CONCAT

Concatenation joins strings, not numerical quantities. Separators are explicit.

```sql
-- SQLite 3.44+:
SELECT CONCAT('Mulik','Shrikant','Dattatray'); -- MulikShrikantDattatray
SELECT CONCAT('Mulik',' ','Shrikant',' ','Dattatray'); -- Mulik Shrikant Dattatray
-- Compatible SQLite alternative:
SELECT 'Mulik' || ' ' || 'Shrikant' || ' ' || 'Dattatray';
SELECT 10 + 20; -- 30
SELECT '10' || '20'; -- 1020
```

Additional SQLite edge case: CONCAT ignores NULL arguments; || propagates NULL. CONCAT is available in SQLite 3.44.0+; use || for older versions. For hypothetical customers, first_name || ' ' || last_name AS full_name combines name columns.

## 3. SQL comments

```sql
-- Single-line comment
/* Multi-line
   comment */
SELECT 1;
```

Comments are ignored as executable instructions. SSMS shortcut Ctrl+K then Ctrl+C comments selected lines; editor shortcuts vary.

## 4. SUBSTRING / SUBSTR

A substring is a contiguous part of a string. SQL Server SUBSTRING(source,start,length) becomes SQLite SUBSTR(source,start,length). Positive positions are one-based; length is a count, not an end index.

```sql
SELECT SUBSTR('Bangalore',1,4); -- Bang
SELECT SUBSTR('Bangalore',2,4); -- anga
SELECT SUBSTR('Bangalore',4,3); -- gal
```

| Position | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| Character | B | a | n | g | a | l | o | r | e |

## 5. SUBSTR vs LIKE

A student asks why LIKE cannot solve extraction. LIKE tests whether a complete value matches a pattern; SUBSTR returns a portion of the value.

```sql
SELECT 'Rahul' LIKE 'Rah%'; -- 1
SELECT SUBSTR('Rahul',1,3); -- Rah
```

## 6. CHARINDEX / INSTR

SQL Server CHARINDEX(search,source) returns first occurrence position. SQLite INSTR(source,search) reverses arguments.

```sql
SELECT INSTR('Bangalore','a'); -- 2, not 5
SELECT INSTR('Bangalore','gal'); -- 4
SELECT INSTR('Bangalore','z'); -- 0
```

INSTR returns NULL for NULL arguments. It is a literal, case-sensitive search in SQLite.

> **Quick revision:** CONCAT joins, SUBSTR extracts, INSTR locates, LIKE tests patterns. Positive positions start at 1.

# PART B — EMAIL EXTRACTION

## 7. Sample emails table

The instructor demonstrates three email addresses. Spellings are standardised because the transcript is phonetic. SQLite TEXT avoids the SQL Server VARCHAR length problem.

```sql
CREATE TABLE emails (email_id TEXT);
INSERT INTO emails VALUES
 ('abhishek@gmail.com'),('mulik.shrikant.dattatray@example.com'),('sp@rediffmail.com');
```

The adapted example.com address is a fictional learning fixture, not a real contact address.

## 8. Extract usernames — interview exercise

Return everything before @. The username (local part) varies in length, so hardcoding a length is incorrect.

```sql
SELECT email_id, INSTR(email_id,'@') AS at_position FROM emails;
SELECT SUBSTR(email_id,1,INSTR(email_id,'@')) FROM emails;
SELECT email_id, SUBSTR(email_id,1,INSTR(email_id,'@')-1) AS username FROM emails;
```

| Email | @ position | Prefix length | Username |
|---|---:|---:|---|
| abhishek@gmail.com | 9 | 8 | abhishek |
| mulik.shrikant.dattatray@example.com | 25 | 24 | mulik.shrikant.dattatray |
| sp@rediffmail.com | 3 | 2 | sp |

```mermaid
flowchart LR
 A[Email] --> B["INSTR: locate @"]
 B --> C["Subtract 1 from position"]
 C --> D["SUBSTR from 1 for that length"]
 D --> E[Username]
```

SQL Server original approach: SUBSTRING(email_id,1,CHARINDEX('@',email_id)-1). Subtract one because the separator must not be included.

## 9. Extract domains

A student asks for gmail.com or hotmail.com only in the original lecture; the adapted fictional fixture uses example.com instead of hotmail.com. Locate @, add one to start after it, extract to end. The instructor uses full email length as a sufficiently large extraction length.

```sql
SELECT email_id,
 SUBSTR(email_id,INSTR(email_id,'@')+1,LENGTH(email_id)) AS domain
FROM emails;
-- SQLite shortcut: omit length to extract through end
SELECT email_id, SUBSTR(email_id,INSTR(email_id,'@')+1) AS domain FROM emails;
```

| Username extraction | Domain extraction |
|---|---|
| Start = 1 | Start = @ position + 1 |
| Length = @ position - 1 | Length = remaining characters |

## 10. Both outputs and data quality

```sql
SELECT email_id,
 SUBSTR(email_id,1,INSTR(email_id,'@')-1) AS username,
 SUBSTR(email_id,INSTR(email_id,'@')+1) AS domain
FROM emails;
```

Additional SQLite data engineering safeguards: reject missing @, missing local part/domain, multiple @ and NULL before extraction.

```sql
SELECT email_id,
 SUBSTR(email_id,1,INSTR(email_id,'@')-1) AS username,
 SUBSTR(email_id,INSTR(email_id,'@')+1) AS domain
FROM emails
WHERE INSTR(email_id,'@') > 1
 AND INSTR(email_id,'@') < LENGTH(email_id)
 AND LENGTH(email_id)-LENGTH(REPLACE(email_id,'@',''))=1;
```

These checks are not full email validation. See [interactive extraction](Flashcards.html#email).

> **Quick revision:** Locate a dynamic boundary. Exclude separator by subtracting one from prefix length or adding one to suffix start.

# PART C — GROUP BY

## 11. Why GROUP BY?

The instructor uses a shop with four customers and seven purchases. We standardise amounts to the initial story (later spoken totals are inconsistent).

| customer_id | product_name | amount (INR) |
|---:|---|---:|
| 1 | iPhone | 100000 |
| 2 | MacBook | 250000 |
| 1 | Tablet | 50000 |
| 3 | Camera | 40000 |
| 2 | Pen | 50 |
| 4 | Lamp | 40 |
| 4 | iPad | 50000 |

Question: total sales by each customer. Identify grouping key = customer_id; measure = amount; operation = SUM.

```mermaid
flowchart TD
 A[Seven orders] --> B["Customer 1: 100000, 50000"]
 A --> C["Customer 2: 250000, 50"]
 A --> D["Customer 3: 40000"]
 A --> E["Customer 4: 40, 50000"]
 B --> F[150000]
 C --> G[250050]
 D --> H[40000]
 E --> I[50040]
```

Conceptually records sharing a customer_id form a group. Aggregate each group independently. The engine need not literally create distinct IDs first or follow a specific physical algorithm.

## 12. Customer-wise total sales

```sql
SELECT customer_id, SUM(amount) AS total_sales
FROM orders
GROUP BY customer_id;
```

| customer_id | total_sales |
|---:|---:|
| 1 | 150000 |
| 2 | 250050 |
| 3 | 40000 |
| 4 | 50040 |

There are four distinct customer IDs and four result rows. GROUP BY changes the result grain from one row per order to one row per customer. SUM without GROUP BY would return 490090 for the whole dataset. Output order is not guaranteed unless ORDER BY is used.

## 13. Product-wise total sales

```sql
SELECT product_name, SUM(amount) AS total_sales
FROM orders
GROUP BY product_name;
```

The grouping key changes to product_name. Each product occurs once in the sample story; repeated products would be summed within their own group.

## 14. Choosing grouping keys and aggregate functions

| Requirement | Grouping key | Aggregate |
|---|---|---|
| Customer-wise sales | customer_id | SUM(amount) |
| Product-wise sales | product_name | SUM(amount) |
| Orders per payment method | payment_id | COUNT(*) |
| Average purchase per customer | customer_id | AVG(amount) |

The lecture describes GROUP BY as used for aggregation. It is commonly used with aggregates, but can also form groups without an aggregate, e.g. SELECT customer_id FROM orders GROUP BY customer_id. DISTINCT is often clearer when only unique values are desired.

## 15. Payment-wise counts

The instructor asks for a count of people per payment ID but demonstrates COUNT(order_id). That counts orders, not necessarily people. The real classroom orders table is unavailable; we extend the seven-order story with synthetic dates and payment IDs. The lecture reports example counts of 1000, 649 and 50 for payment IDs 3, 6 and 1 respectively; these cannot be reproduced without that dataset.

```sql
SELECT payment_id, COUNT(order_id) AS total_count
FROM orders
GROUP BY payment_id;
```

COUNT(*) counts rows; COUNT(order_id) counts non-NULL order IDs. Since order_id is the primary key, these are equal in our sample.

```sql
SELECT payment_id, COUNT(DISTINCT customer_id) AS unique_customers
FROM orders
GROUP BY payment_id;
```

Use COUNT(DISTINCT customer_id) for distinct people. COUNT(customer_id) counts non-NULL customer ID occurrences, not unique customers. Choose the correct measure based on business meaning.

## 16. Grouping by month and payment ID

The instructor adds MONTH(order_date) to analyse count per month and payment method. SQLite equivalent is STRFTIME('%m',order_date), assuming supported date strings.

```sql
SELECT STRFTIME('%m',order_date) AS month,
       payment_id, COUNT(order_id) AS total_count
FROM orders
GROUP BY STRFTIME('%m',order_date), payment_id
ORDER BY month, payment_id;
```

Each group is a unique combination of month and payment ID, not two separate independent groups. For cross-year data use year-month instead to avoid merging January of different years:

```sql
SELECT STRFTIME('%Y-%m',order_date) AS year_month,
       payment_id, COUNT(*) AS total_count
FROM orders
GROUP BY STRFTIME('%Y-%m',order_date), payment_id
ORDER BY year_month, payment_id;
```

## 17. GROUP BY golden rule

For portable, deterministic aggregate queries, every selected non-aggregate column/expression should be grouped or otherwise have a well-defined value for the group.

```sql
-- Correct:
SELECT customer_id, SUM(amount) FROM orders GROUP BY customer_id;
-- Wrong or ambiguous:
SELECT customer_id, product_name, SUM(amount) FROM orders GROUP BY customer_id;
```

SQL Server rejects the second query because product_name is neither grouped nor aggregated. SQLite permits bare columns and can choose a value from an unspecified input row in the group. Special MIN/MAX behaviour does not make this general pattern reliable.

Correct if the intended grain is customer AND product:
```sql
SELECT customer_id, product_name, SUM(amount)
FROM orders GROUP BY customer_id, product_name;
```

Adding a grouping column changes grain; do not add it merely to silence errors. Alternatively remove the unnecessary column or aggregate appropriately.

## 18. Can GROUP BY contain columns absent from SELECT?

Yes.

```sql
SELECT COUNT(*) FROM orders GROUP BY payment_id;
```

This returns counts but hides which payment ID each count describes. Similarly SELECT month and count while grouping by month and payment ID creates multiple counts for a month without identifying the payment method. Include useful group keys in SELECT for interpretable output.

## 19. Does column order in GROUP BY matter?

For ordinary grouping by the same expressions, GROUP BY month,payment_id and GROUP BY payment_id,month form the same groups. The instructor recommends matching SELECT order for readability. GROUP BY does not guarantee output sorting. ORDER BY explicitly sorts and may use output aliases.

```sql
SELECT STRFTIME('%m',order_date) AS month,
 payment_id, COUNT(*) AS total_count
FROM orders
GROUP BY STRFTIME('%m',order_date), payment_id
ORDER BY month, payment_id;
```

## 20. Thinking approach

```mermaid
flowchart TD
 A[Read business question] --> B[Determine output grain]
 B --> C[Identify grouping keys]
 C --> D[Choose measure and aggregation]
 D --> E[SELECT grouping keys and aggregate]
 E --> F[GROUP BY keys]
 F --> G[ORDER BY if required]
```

"Each customer" → group by customer_id. "Total" → SUM. "Each month and payment method" → two grouping keys. "Number of people" → count distinct customer IDs rather than orders. Validate NULL and date formats. See [interactive grouping](Flashcards.html#groups).

## 21. Practice and next lecture boundary

Run [Practice.sql](Practice.sql) on a fresh database. The lecture ends by announcing HAVING, more GROUP BY questions and logical query execution order for the next class; it does not teach those topics in detail. The instructor also asks students to watch recording five and this recording. Additional functions in the referenced video are not included in this transcript and are not claimed as covered here.

## 22. Active recall

[Flashcards](Flashcards.md) · [Interactive learning](Flashcards.html) (download and open locally).

## 23. Mastery checklist

[Mastery checklist](Mastery-Checklist.md) · [Interactive checklist](Flashcards.html#mastery).

## Final revision sheet

| Requirement | SQLite syntax |
|---|---|
| Combine strings | a || b |
| Extract substring | SUBSTR(x,start,length) |
| Find first literal position | INSTR(source,search) |
| Email username | SUBSTR(email_id,1,INSTR(email_id,'@')-1) |
| Email domain | SUBSTR(email_id,INSTR(email_id,'@')+1) |
| Total by customer | GROUP BY customer_id with SUM(amount) |
| Order count | COUNT(*) |
| Unique people | COUNT(DISTINCT customer_id) |
| Month | STRFTIME('%m',order_date) |
| Year-month | STRFTIME('%Y-%m',order_date) |
| Explicit sorting | ORDER BY |

References for SQLite-specific adaptations: [Core functions](https://www.sqlite.org/lang_corefunc.html), [SELECT](https://www.sqlite.org/lang_select.html), [date functions](https://www.sqlite.org/lang_datefunc.html), [aggregate functions](https://www.sqlite.org/lang_aggfunc.html).

[Back to master index](../README.md)


## Lecture 14 supplement — CONCAT_WS and function categories

The instructor categorises built-in functions into aggregate, string, date/time, conversion and mathematical functions, with window functions and CASE taught separately. CASE is an expression rather than a function in SQL syntax. Existing chapters cover the categories.

CONCAT_WS means concatenate with separator. The first argument specifies a separator inserted between subsequent non-NULL arguments.

```sql
-- SQLite 3.44.0+ and SQL Server:
SELECT CONCAT_WS('@','A','B','C'); -- A@B@C
SELECT CONCAT_WS(', ','Mumbai','Maharashtra','India');
SELECT CONCAT_WS('-', 'A', NULL, 'B'); -- A-B
```

SQLite CONCAT_WS returns NULL for a NULL separator and skips NULL values after it; empty strings are not skipped. On older SQLite versions, use || for known non-NULL values, e.g. 'A'||'@'||'B'||'@'||'C'. For nullable arguments, explicitly handle separators rather than assuming || behaves like CONCAT_WS. CONCAT joins values without automatically adding separators. The nested CAST example is in [Chapter 5](../Chapter-05/Notes.md); date arithmetic in [Chapter 2](../Chapter-02/Notes.md); grain and counting in [Chapter 4](../Chapter-04/Notes.md).

SUBSTR/INSTR and both email extraction tasks are already covered in sections 4–10; no duplicated examples are needed.


## Supplement — Advanced string manipulation for coding rounds

### Replacement and occurrence counting
REPLACE(s,old,new) replaces all nonoverlapping literal occurrences, case-sensitive; empty old leaves s unchanged, NULL argument yields NULL. Nested REPLACE removes known formatting characters; keep phone numbers and identifiers as TEXT. LENGTH(s)-LENGTH(REPLACE(s,t,'')) divided by NULLIF(LENGTH(t),0) counts nonoverlapping occurrences. banana/ana gives 1, overlapping scanning gives 2. TRIM's second argument is a character set, not a literal prefix/suffix. SQLite LENGTH(TEXT) counts Unicode code points before embedded NUL, LENGTH(BLOB) counts bytes, not grapheme clusters. Default LOWER/UPPER and LIKE case folding are ASCII-oriented; full Unicode normalization requires suitable application/extension.

### String aggregation
GROUP_CONCAT(value,separator) combines non-NULL values within a group. Default separator comma; empty strings are retained; no non-NULL inputs returns NULL. Duplicates retained unless DISTINCT. SQLite 3.44+ supports GROUP_CONCAT(value, ' | ' ORDER BY value, id) and STRING_AGG(value,separator ORDER BY ...), an alias. Earlier builds may use an ordered aggregate window with explicit full frame and select one row per group, or an ordered subquery (avoid assuming arbitrary outer ORDER BY controls aggregate inputs). GROUP_CONCAT(DISTINCT value) works with default separator; DISTINCT with custom separator requires deduplicating first. Do not REPLACE commas in concatenated output because values themselves can contain commas. For machine-readable arrays prefer JSON_GROUP_ARRAY when JSON support is available; JSON nulls and escaping differ from GROUP_CONCAT. Example products A: Pen, Pen, Book; B: Laptop,NULL; unique sorted lists A Book | Pen, B Laptop. Aggregate at correct grain; outer ORDER BY sorts result groups, not elements.

### Splitting delimited strings into rows
SQLite has no core STRING_SPLIT or SPLIT_PART. Recursive CTE with a sentinel delimiter:
```sql
WITH RECURSIVE input(id,s) AS (VALUES(1,'red,blue,,green,'),(2,''),(3,NULL)),
split(id,pos,token,rest) AS (
 SELECT id,0,NULL,s||',' FROM input WHERE s IS NOT NULL
 UNION ALL
 SELECT id,pos+1,SUBSTR(rest,1,INSTR(rest,',')-1),
 SUBSTR(rest,INSTR(rest,',')+1) FROM split WHERE rest<>''
)
SELECT id,pos,token FROM split WHERE pos>0 ORDER BY id,pos;
```
Preserves empty tokens, trailing delimiter and order; empty input string yields one empty token, NULL yields no rows by defined policy. Fixed nonempty delimiter required; for multi-character delimiter advance LENGTH(delimiter) instead of 1. Not a CSV parser: quoted or escaped delimiters require proper parser. JSON_EACH on actual JSON arrays is another option when available; do not fabricate JSON by naïvely replacing delimiters with quotes.

### Dynamic extraction and nth occurrence
For first delimiter use INSTR and SUBSTR with explicit missing-delimiter guard (already in Chapter 6 email extraction). To retrieve nth token, use split CTE and filter pos=n. To find last token, rank positions descending or select token at maximum pos. Last delimiter position = LENGTH(s)-LENGTH(last_token), when delimiter exists and single character; for multi-character delimiter subtract delimiter length minus one. For suffix extraction preserve trailing empty token if required. For file extension define whether dotfiles and trailing dots count; strip directory path before extension. SQLite SUBSTR negative start counts from right; zero/negative lengths have SQLite-specific semantics, avoid portability assumptions.

### Advanced character scanning and pattern matching
Recursive positions: anchor 1 only for nonempty non-NULL text; increment until LENGTH(s). SUBSTR(s,pos,1) retrieves character. GLOB '[0-9]' checks ASCII digit; GLOB '*[0-9]*' means contains a digit; GLOB '*[^0-9]*' means contains a nondigit. LIKE supports % and _, GLOB supports *, ?, bracket sets and is case sensitive. LIKE literal wildcard escape: LIKE '%!%%' ESCAPE '!' finds literal percent. REGEXP operator requires registered regexp function; no universal built-in regex engine in core SQLite. For overlapping matches scan each start position and compare SUBSTR(s,pos,LENGTH(t))=t, guarding empty/null t. For extracting digits, scan chars then ordered GROUP_CONCAT(ch,'') or accumulate recursively. Validation of unsigned digit strings: nonempty AND NOT GLOB '*[^0-9]*'; range validation separate. SQLite ASCII default case conversion is not full Unicode case folding.

### Interview patterns
1. Product list per customer: deduplicate customer-product values before ordered GROUP_CONCAT.
2. Explode tags into one row per token; trim, exclude blanks and deduplicate only when required. Count distinct entities after explosion; do not inflate counts.
3. Extract nth/last token using positions from split CTE. Missing nth token is absent; LEFT JOIN to input if a NULL result per original row is required.
4. Extract all digits while preserving order and leading zeros using recursive accumulation (Practice.sql). NULL input returns NULL if projected explicitly; empty or no-digit input returns empty text.
5. Count overlapping substrings using position scan; banana/ana gives 2. Empty search term is undefined by chosen policy.
6. Palindrome: normalize case and remove agreed punctuation, compare characters at symmetric positions; empty string is palindrome under common convention, NULL unknown. SQLite lacks built-in REVERSE (Chapter 5).
7. Anagrams: normalize using defined character policy, count frequency per character and compare both multisets (not just DISTINCT characters or length). Repeated characters matter.
8. Email domain grouping: basic exactly-one-@ and nonempty parts guard; LOWER(domain) for ASCII case, aggregate COUNT(DISTINCT customer_id). Not full email validation; see Chapter 6 original extraction.
9. Mask identifiers using SUBSTR and fixed mask, guard short values and NULLs; masking is not anonymization or encryption.
10. Format with PRINTF('%05d',42) -> '00042'; formatting creates text, not numerical rounding policy or validation. HEX/UNICODE/CHAR useful for inspecting characters; Unicode grapheme handling may need application support.

### Dialect guide
SQLite GROUP_CONCAT/STRING_AGG (3.44+ alias), PostgreSQL STRING_AGG, SQL Server STRING_AGG (WITHIN GROUP for ordering), MySQL GROUP_CONCAT. PostgreSQL SPLIT_PART / STRING_TO_ARRAY, SQL Server STRING_SPLIT (ordinal support version-dependent), BigQuery SPLIT + UNNEST. Regex function names and semantics vary. SQLite recursive CTE examples work without regex extension. Consult version documentation for production dialect.

> Quick revision: define delimiter, ordering, empty-token policy, case sensitivity, character encoding, NULL policy and output grain. See Practice.sql for self-contained synthetic examples.


## Supplement — JSON and semi-structured data

Synthetic interview examples; SQLite 3.38+ recommended. Official reference: https://sqlite.org/json1.html. Original notes preserved.

### JSON storage and versions
SQLite JSON text uses TEXT; JSON functions default built-in since 3.38, JSONB BLOB since 3.45, unlike PostgreSQL JSONB. JSON5 input since 3.42; one-argument JSON_VALID tests strict JSON. Check installed features.

```sql
SELECT sqlite_version(),json_valid('{"a":1}');
```
Expected: Version varies; validity 1.

### Paths and scalar extraction
Paths start $, object keys via dot, arrays zero-based, [#-1] last element. Single JSON_EXTRACT scalar yields SQL value, containers yield JSON text; multiple paths yield JSON array. Missing path yields SQL NULL.

```sql
SELECT json_extract('{"a":[10,20],"b":"Pune"}','$.a[#-1]'),json_extract('{"a":1,"b":2}','$.a','$.b');
```
Expected: 20; [1,2].

### JSON operators and types
-> yields JSON representation as text; ->> yields SQL scalar or text representation for container. JSON_TYPE distinguishes JSON null ('null') from absent path (SQL NULL), and booleans from integers. TYPEOF reports SQL storage class. Operators introduced 3.38.

```sql
SELECT '{"a":null}'->'$.a', '{"a":null}'->>'$.a',json_type('{"a":null}','$.a'),json_type('{}','$.a'),typeof(json_extract('{"a":true}','$.a'));
```
Expected: Text null; SQL NULL; text null; SQL NULL; integer.

### Validation and safe extraction
JSON_VALID returns 1 for well-formed strict JSON, 0 for invalid non-NULL input, NULL for SQL NULL. Valid JSON may be scalar or wrong shape. Use lazy CASE guard before parsing malformed payload; validate required types, fields and domain rules. CHECK with NULL may pass unless NOT NULL enforced.

```sql
WITH t(id,j) AS (VALUES(1,'{"a":10}'),(2,'bad'),(3,NULL),(4,'[]')) SELECT id,CASE WHEN json_valid(j) THEN json_type(j) END AS shape,CASE WHEN json_valid(j) THEN json_extract(j,'$.a') END AS a FROM t ORDER BY id;
```
Expected: 1 object 10; 2 NULL NULL; 3 NULL NULL; 4 array NULL.

### Numeric types and missingness
Do not blindly CAST arbitrary strings: SQLite may convert invalid text to zero. Validate JSON_TYPE integer/real before accepting numeric fields; define policy for numeric strings, booleans, missing and null. Avoid conflating absent amount and zero.

```sql
WITH t(j) AS (VALUES('{"a":10}'),('{"a":"bad"}'),('{"a":true}'),('{"a":null}'),('{}')) SELECT json_type(j,'$.a'),CASE WHEN json_type(j,'$.a') IN ('integer','real') THEN json_extract(j,'$.a') END FROM t;
```
Expected: integer 10; text NULL; true NULL; null NULL; NULL NULL.

### Array lengths and membership
JSON_ARRAY_LENGTH returns array size, 0 for existing nonarray, NULL for absent path. JSON_EACH expands immediate children or a primitive itself. Require array shape when intended. EXISTS avoids multiplication when checking membership.

```sql
WITH t(id,j) AS (VALUES(1,'["SQL","SQL","Python"]'),(2,'[]'),(3,'["Spark"]')) SELECT id,json_array_length(j) FROM t WHERE EXISTS(SELECT 1 FROM json_each(t.j) e WHERE e.type='text' AND e.value='SQL');
```
Expected: 1,3.

### JSON_EACH flattening
Table-valued JSON_EACH emits immediate object fields or array elements. key is array index or object key, value is element, type reports JSON type, atom is SQL primitive or NULL for containers. Use correlated CROSS JOIN or JOIN; array order by integer key.

```sql
WITH t(id,j) AS (VALUES(101,'{"orders":[{"p":"Laptop","a":50000},{"p":"Mouse","a":1000}]}')) SELECT t.id,e.key,json_extract(e.value,'$.p'),json_extract(e.value,'$.a') FROM t CROSS JOIN json_each(t.j,'$.orders') e ORDER BY t.id,e.key;
```
Expected: 101,0,Laptop,50000; 101,1,Mouse,1000.

### Preserve parents with empty arrays
CROSS JOIN removes parents with no children. LEFT JOIN JSON_EACH ON true preserves them; count e.key for array members, not COUNT(*) or COUNT(value) (JSON null array element still exists). Guard invalid/wrong-shaped documents and child types.

```sql
WITH t(id,j) AS (VALUES(1,'[null,10]'),(2,'[]'),(3,'bad')) SELECT t.id,COUNT(e.key) FROM t LEFT JOIN json_each(CASE WHEN json_valid(j) THEN CASE WHEN json_type(j)='array' THEN j ELSE '[]' END ELSE '[]' END) e ON 1=1 GROUP BY t.id ORDER BY t.id;
```
Expected: 1:2; 2:0; 3:0. Invalid record should separately be flagged.

### Nested arrays and fanout
Chain expansion for parent-child arrays, keeping parent ID and both indexes. For heterogeneous elements guard JSON extraction using CASE and element type. Independent sibling arrays create Cartesian fanout; aggregate separately unless combinations intended.

```sql
WITH t(j) AS (VALUES('{"orders":[{"id":1,"items":[{"p":"A","q":2},{"p":"B","q":1}]},{"id":2,"items":[{"p":"C","q":3}]}]}')) SELECT json_extract(o.value,'$.id'),i.key,json_extract(i.value,'$.p'),json_extract(i.value,'$.q') FROM t CROSS JOIN json_each(t.j,'$.orders') o CROSS JOIN json_each(o.value,'$.items') i ORDER BY o.key,i.key;
```
Expected: 1,0,A,2; 1,1,B,1; 2,0,C,3.

### JSON_TREE recursive traversal
JSON_TREE traverses full nested structure including root. fullkey gives location, path parent location, id/parent traversal bookkeeping not durable identifiers. Filter type NOT IN ('object','array') to retain leaves including explicit null; atom IS NOT NULL drops nulls.

```sql
SELECT fullkey,type,atom FROM json_tree('{"a":[1,null],"b":{"c":"x"}}') WHERE type NOT IN ('object','array') ORDER BY fullkey;
```
Expected: $.a[0] integer 1; $.a[1] null NULL; $.b.c text x.

### JSON construction and quoting
JSON_OBJECT and JSON_ARRAY construct JSON; JSON_QUOTE encodes SQL value; JSON() parses/normalizes valid JSON. SQL text that looks like JSON is normally quoted as a string in value arguments unless explicitly marked JSON (or directly produced by JSON function / ->). Reapply JSON() across query boundaries as necessary.

```sql
SELECT json_object('a','[1,2]'),json_object('a',json('[1,2]')),json_array(1,NULL,'x');
```
Expected: {"a":"[1,2]"}; {"a":[1,2]}; [1,null,"x"].

### JSON aggregation and round trip
JSON_GROUP_ARRAY and JSON_GROUP_OBJECT aggregate rows. Explicit ordering required for stable array order; aggregate ORDER BY syntax since 3.44, use modern build (3.45+ recommended for ordered JSON object aggregation). Filter placeholder rows after LEFT JOIN using child ID; empty JSON array result. Validate object keys unique and non-NULL.

```sql
WITH c(id) AS (VALUES(1),(2)),o(id,cid,p) AS (VALUES(10,1,'A'),(11,1,'B')) SELECT c.id,json_group_array(json_object('id',o.id,'p',o.p)) FILTER(WHERE o.id IS NOT NULL) FROM c LEFT JOIN o ON c.id=o.cid GROUP BY c.id ORDER BY c.id;
```
Expected: 1 array of two objects (order unspecified); 2 [].

### JSON modification and merge patch
JSON_SET creates or replaces, JSON_INSERT creates only, JSON_REPLACE replaces only, JSON_REMOVE removes paths, JSON_PATCH applies merge patch (arrays replaced as units, object null removes key). Array removals apply left-to-right; deleting indexes changes subsequent positions. Functions return modified value; UPDATE persists it.

```sql
SELECT json_set('{"a":1}','$.a',2,'$.b',3),json_insert('{"a":1}','$.a',2),json_replace('{}','$.a',2),json_remove('[10,20,30]','$[1]'),json_patch('{"a":1,"b":2}','{"a":null}');
```
Expected: {"a":2,"b":3}; {"a":1}; {}; [10,30]; {"b":2}.

### Practical event transformation
Validate before parse, enforce object/array shape, preserve raw event ID and ordinal, check child schema and calculate at item grain. Reject/quarantine invalid data rather than silently treating it as zero. For money use integer minor units and enforce sensible ranges.

```sql
WITH raw(id,j) AS (VALUES(1,'{"items":[{"sku":"A","qty":2,"price":100},{"sku":"B","qty":1,"price":50}]}'),(2,'invalid')),safe AS (SELECT id,CASE WHEN json_valid(j) THEN j ELSE '{}' END AS j FROM raw),items AS (SELECT safe.id,e.key,CASE WHEN e.type='object' THEN e.value ELSE '{}' END AS item FROM safe CROSS JOIN json_each(CASE WHEN json_type(j,'$.items')='array' THEN json_extract(j,'$.items') ELSE '[]' END) e) SELECT id,SUM(json_extract(item,'$.qty')*json_extract(item,'$.price')) FROM items WHERE json_type(item,'$.qty')='integer' AND json_type(item,'$.price')='integer' GROUP BY id;
```
Expected: 1,250; invalid event 2 requires separate quarantine.

### Dialect portability and indexing
SQLite JSON_EACH/TREE; PostgreSQL jsonb_array_elements; BigQuery UNNEST and JSON_VALUE; Snowflake FLATTEN and path expressions; SQL Server OPENJSON. These are conceptual mappings, not interchangeable syntax. Frequently queried paths can use expression indexes or generated columns with validated JSON and matching predicates. Chapter 08 covers plans.

```sql
CREATE TEMP TABLE json06_index_demo(id INTEGER PRIMARY KEY,j TEXT NOT NULL CHECK(json_valid(j))); CREATE INDEX json06_customer_idx ON json06_index_demo(json_extract(j,'$.customer_id')); EXPLAIN QUERY PLAN SELECT id FROM json06_index_demo WHERE json_extract(j,'$.customer_id')=101; DROP TABLE json06_index_demo;
```
Expected: Plan depends on environment; inspect index usage.
