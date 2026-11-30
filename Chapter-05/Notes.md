# SQL Mastery — Chapter 5: SQL Functions, Data Cleaning and String Manipulation

**Level:** Beginner to strong fundamentals  
**Dialect:** SQLite  
**Source:** PNP Lecture 5 transcript  
**Objective:** Clean text, convert types, handle missing values, and solve string extraction and filtering problems.

## 1. Dataset import revision

The instructor asks students to download the customers ZIP from the course drive (datasets folder), extract all seven CSV files and import them as separate tables in one e-commerce database. The drive also contains a pet dataset. The demonstration uses hackers.csv. SQL Server workflow: create database, refresh, right-click database → Tasks → Import Flat File → Next → Browse → choose table name → preview → review inferred types (e.g. TINYINT to INT), primary key and nullable columns → Next → Finish → SELECT * FROM hackers. The instructor repeats this workflow and demonstrates that import can create the table without manual CREATE TABLE.

SQLite equivalent:
```bash
sqlite3 ecom_database.db
```
```text
.mode csv
.import hackers.csv hackers
```
For an existing table with a header-bearing CSV use .import --skip 1 hackers.csv hackers in CSV mode. These are shell commands. DB Browser: File → Import → Table from CSV file. Review schema and count:
```sql
PRAGMA table_info(hackers);
SELECT COUNT(*) FROM hackers;
SELECT * FROM hackers;
```
Allowing every column to be nullable is not a guarantee against missing rows; constraints, malformed records and duplicate IDs can still cause failures. Blank fields may be empty strings. Review staging data and enforce business rules.

## 2. Sample hackers dataset

The transcript identifies id, rank, name, score, time, currency and country. The original files were not supplied; [hackers.csv](hackers.csv) is synthetic. The seven classroom table names are not specified.

| id | rank | name | score | country |
|---:|---:|---|---:|---|
| 1 | 1 | Anita Rao1008 | 980 | India |
| 2 | 2 | Abhishek12 | 950 | India |
| 3 | 3 | Tarun Maya11 | 920 | India |
| 4 | 4 | Aasha987 | 900 | India |
| 5 | 5 | Gabriel23 | 880 | USA |
| 6 | 6 | Aaron56 | 850 | USA |
| 7 | 7 | Neha | 830 | India |
| 8 | 8 | Saara42 | 810 | UK |

> **Quick revision:** Import all related CSVs into one database, review types and constraints, and verify counts. Synthetic examples are not original lecture data.

# PART B — STRING CLEANING

## 3. TRIM

TRIM removes ordinary spaces from both ends by default in SQLite. Internal spaces stay unchanged.

```sql
SELECT TRIM('   Mulik Shrikant Dattatray    '); -- Mulik Shrikant Dattatray
SELECT TRIM('   Mulik Shrikant Dattatray   '); -- Mulik Shrikant Dattatray
SELECT '  Mulik Shrikant Dattatray  ' = 'Mulik Shrikant Dattatray'; -- 0
SELECT TRIM('  Mulik Shrikant Dattatray  ') = 'Mulik Shrikant Dattatray'; -- 1
```

For a hypothetical table containing name values, WHERE name = 'Mulik Shrikant Dattatray' does not match a value with extra surrounding spaces in ordinary SQLite comparison; WHERE TRIM(name) = 'Mulik Shrikant Dattatray' does. SQL Server comparisons can differ for trailing spaces. LTRIM and RTRIM remove characters from left and right respectively. SQLite also accepts a second argument specifying a set of characters to remove; tabs are not automatically removed by default. SELECT transformations do not permanently modify data.

## 4. UPPER and LOWER

```sql
SELECT UPPER('Abhimanyu'); -- ABHIMANYU
SELECT LOWER('Abhimanyu'); -- abhimanyu
SELECT LOWER(TRIM('   INDIA   ')); -- india
SELECT * FROM hackers WHERE LOWER(country) = 'india';
```

Useful for consistent case and filtering. Inner TRIM supplies the outer LOWER input. SQLite built-ins perform ASCII case conversion by default, not full Unicode folding.

## 5. Aliases

An alias is a temporary name for an expression, column or table in a query. AS is optional for these examples; using it improves readability.
```sql
SELECT LOWER('Abhimanyu') AS small_case;
SELECT LOWER('Abhimanyu') small_case;
SELECT name AS original_name, UPPER(name) AS capital_name,
       LOWER(name) AS small_case FROM hackers;
```
The original column is not renamed.

> **Quick revision:** TRIM cleans boundaries; UPPER/LOWER standardise case; AS labels query output. Nested functions transform values step by step.

# PART C — NUMERICAL FUNCTIONS AND CONVERSION

## 6. FLOOR

FLOOR returns the greatest integer value less than or equal to input. The lecture's description of removing the decimal part is valid only for positive numbers.
```sql
SELECT FLOOR(105.87), FLOOR(105.99); -- 105, 105
SELECT FLOOR(-105.87); -- -106
SELECT FLOOR(-10.87), CAST(-10.87 AS INTEGER), ROUND(-10.87); -- -11, -10, -11
```
| Input | FLOOR | CAST AS INTEGER | ROUND |
|---:|---:|---:|---:|
| 10.87 | 10 | 10 | 11 |
| 10.21 | 10 | 10 | 10 |
| -10.87 | -11 | -10 | -11 |
| -10.21 | -11 | -10 | -10 |
FLOOR may require SQLite math-function build support.

## 7. Random numbers

SQL Server RAND() returns a pseudo-random real in [0,1). SQLite RANDOM() returns a signed pseudo-random integer.
```sql
SELECT RANDOM();
SELECT ABS(RANDOM()) % 2 AS random_bit;
SELECT ABS(RANDOM()) % 10 + 1 AS random_1_to_10;
SELECT * FROM hackers ORDER BY RANDOM() LIMIT 1;
```
Modulo constrains the range. These are basic simulation examples, not secure or perfectly uniform sampling. Random sorting can be costly on large tables. The precise RAND expression shown in the lecture is not available in the spoken transcript.

## 8. CAST

CAST(expression AS type) explicitly converts an expression. The lecture contrasts numeric 123 with text '123', and two tables with class IDs represented as numbers and strings. Standardising types may help comparisons and joins; SQLite can also apply automatic affinity conversions.
```sql
SELECT TYPEOF(123), TYPEOF('123'); -- integer, text
SELECT CAST('123' AS INTEGER); -- 123
SELECT CAST(149.456 AS INTEGER) AS casted_integer; -- 149
SELECT CAST(149 AS REAL); -- 149.0
SELECT CAST(149.456 AS TEXT); -- '149.456'
SELECT TYPEOF(CAST(149.456 AS TEXT)); -- text
```
CAST in SELECT does not permanently change a column type. SQL Server VARCHAR conversion corresponds to TEXT in SQLite.

## 9. Invalid CAST conversions

SQL Server normally rejects CAST('Abhishek' AS INT), whereas SQLite produces zero. Validate before converting.
| Expression | SQLite result |
|---|---|
| CAST('123' AS INTEGER) | 123 |
| CAST('123abc' AS INTEGER) | 123 |
| CAST('abc123' AS INTEGER) | 0 |
| CAST('Abhishek' AS INTEGER) | 0 |
| CAST('149.456' AS INTEGER) | 149 |
| CAST(-149.456 AS INTEGER) | -149 |
| CAST(NULL AS INTEGER) | NULL |

For hypothetical class_two, validate nonempty ASCII digits before casting (check range separately):
```sql
SELECT CAST(TRIM(class_id) AS INTEGER)
FROM class_two
WHERE TRIM(class_id) <> ''
  AND TRIM(class_id) NOT GLOB '*[^0-9]*';
```

> **Quick revision:** FLOOR rounds down, CAST truncates toward zero, RANDOM differs from RAND. SQLite invalid casts may silently yield zero.

# PART D — NULL HANDLING

## 10. COALESCE

Returns first non-NULL argument, left to right (at least two arguments in SQLite).
```sql
SELECT COALESCE('Abhishek', NULL, 123); -- Abhishek
SELECT COALESCE(NULL, 123, 'Abhishek'); -- 123
SELECT COALESCE(NULL, NULL, 'Unknown'); -- Unknown
SELECT COALESCE(NULL, NULL, NULL); -- NULL
SELECT COALESCE(NULL, 0, 100); -- 0
SELECT COALESCE(NULL, '', 'Unknown'); -- empty string
```
```mermaid
flowchart LR
 A[NULL] --> B[NULL] --> C["Rahul: return first non-NULL"] 
 C -. "later arguments not needed" .-> D[Amit]
```
Real-world contact fallback:
```sql
SELECT customer_id,
 COALESCE(primary_phone, alternate_phone, 'Not Available') AS contact_number
FROM customer_contacts;
```
COALESCE operates within a row, not across duplicate ID rows; deduplication needs separate logic. Zero and empty string are not NULL.

## 11. ISNULL vs IFNULL

SQL Server: ISNULL(name, 'Promise'). SQLite equivalent:
```sql
SELECT IFNULL(name, 'Promise') FROM hackers;
SELECT IFNULL(NULL, 'Unknown'); -- Unknown
SELECT IFNULL('Rahul', 'Unknown'); -- Rahul
```
| Feature | COALESCE | IFNULL |
|---|---|---|
| Argument count | 2 or more | Exactly 2 |
| Purpose | First non-NULL | Fallback if NULL |
| Portability | Standard SQL | Dialect dependent |

SQLite ISNULL is a postfix test, not the SQL Server two-argument function. IS NULL tests missingness; IFNULL supplies a value. Additional cleaning technique:
```sql
SELECT COALESCE(NULLIF(TRIM('   '), ''), 'Unknown'); -- Unknown
```
NULLIF returns NULL when two expressions compare equal.

> **Quick revision:** COALESCE/IFNULL handle NULL; neither skips zero or empty text automatically. NULLIF can convert empty strings to NULL.

# PART E — STRING EXTRACTION AND INTERVIEW PROBLEMS

## 12. Modulo operator

Modulo (%) returns the remainder of integer division in SQLite.
```sql
SELECT 7 % 2; -- 1
SELECT 30 % 4; -- 2 (correcting spoken example)
SELECT 8 % 2; -- 0
```
For positive integer IDs, id % 2 = 0 identifies even IDs. Negative odd integers may have remainder -1; checking zero is still correct for evenness.

## 13. Lecture exercise — substring and even ID

Retrieve hackers whose names contain the substring aa and whose IDs are divisible by two.
```sql
SELECT * FROM hackers
WHERE name LIKE '%aa%' AND id % 2 = 0;
```
Sample matches IDs 4, 6 and 8 (Aasha987, Aaron56, Saara42). The transcript renders the substring as “a a”; this is interpreted as aa. Default ASCII-insensitive LIKE matches uppercase A too. Both conditions must hold in the same row.

## 14. SUBSTRING / SUBSTR

SQL Server SUBSTRING(string,start,length) extracts a portion of a string. SQLite SUBSTR is equivalent for the positive positions demonstrated, and SUBSTRING is an alias in SQLite 3.34+.
```sql
SELECT SUBSTR('Mulik Shrikant Dattatray123',1,24); -- Mulik Shrikant Dattatray
SELECT SUBSTR('Mulik Shrikant Dattatray123',25,1); -- 1
SELECT SUBSTR('Mulik Shrikant Dattatray123',-3); -- 123
```
SQLite uses one-based positive positions; negative starts count from the end. Omitted length extracts to the end. Three arguments are used in the lecture.

## 15. PATINDEX — SQL Server pattern search

PATINDEX returns the one-based position of the first occurrence of a pattern (zero if no match). SQL Server example:
```sql
SELECT name, PATINDEX('%[0-9]%', COALESCE(name,'')) AS first_digit_position
FROM hackers;
```
[0-9] is a character range, matching any single ASCII digit. For Mulik Shrikant Dattatray123, the first digit occurs at position 25. This is a position, not the digit itself, count or string length.
```sql
-- SQL Server
SELECT SUBSTRING(name, PATINDEX('%[0-9]%', COALESCE(name,'')), 1)
FROM hackers
WHERE PATINDEX('%[0-9]%', COALESCE(name,'')) > 0;
```
The substring extracts the first matched digit as a text character. COALESCE protects PATINDEX against a NULL source; NULL and no-digit values yield position zero in this guarded expression. Preserve NULL separately if distinguishing missing names from names without digits. SQLite has no built-in PATINDEX.

## 16. CHARINDEX / INSTR

SQL Server CHARINDEX(search_string, source_string) returns first occurrence position, zero if absent. SQLite INSTR reverses the argument order: INSTR(source, search).
```sql
SELECT INSTR('Mulik Shrikant Dattatray123','1'); -- 25
SELECT INSTR('Mulik Shrikant Dattatray123','9'); -- 0
SELECT INSTR('Anita Rao1008','1'); -- 10
```
CHARINDEX/INSTR searches literal substrings, not wildcard patterns. NULL arguments return NULL in SQLite. One-based position means the prefix length is position minus one.

## 17. SQLite equivalent for first digit position

GLOB can test a pattern but does not return its position. A beginner-readable approach is a recursive CTE that examines each character. This is a preview of an advanced topic, supplied as a practical SQLite substitute for PATINDEX, not a topic taught in full in this lecture.
```sql
WITH RECURSIVE positions(id, name, pos) AS (
    SELECT id, name, 1 FROM hackers WHERE LENGTH(name) > 0
    UNION ALL
    SELECT id, name, pos + 1 FROM positions
    WHERE pos < LENGTH(name)
      AND SUBSTR(name,pos,1) NOT GLOB '[0-9]'
)
SELECT id, name,
       MIN(CASE WHEN SUBSTR(name,pos,1) GLOB '[0-9]'
                THEN pos END) AS first_digit_position
FROM positions
GROUP BY id, name;
```
For Anita Rao1008 the result is 10; for Mulik Shrikant Dattatray123 it would be 25. A name with no digits yields NULL; empty or NULL names do not enter this CTE. A nonrecursive alternative is shown in section 19. The lecture's nested PATINDEX → SUBSTRING → CHARINDEX demonstration locates the digit and then finds its index, but PATINDEX already provides that position directly.

## 18. Lecture interview exercise — clean names ending in vowels

The instructor asks for all hacker details for names ending with a vowel plus a separate column containing only the name, without trailing digits. The transcript describes examples like names with 1008, 12, 11, 987 appended and mentions this as an Uber interview question (attribution unverified). We interpret the vowel condition as applying to the cleaned name, since raw names with numeric suffixes cannot end in a vowel.

Original SQL Server approach:
```sql
-- SQL Server (illustrative reconstruction, not SQLite)
WITH cleaned AS (
 SELECT *,
   CASE WHEN PATINDEX('%[0-9]%', COALESCE(name,'')) > 0
        THEN LTRIM(RTRIM(SUBSTRING(name,1,PATINDEX('%[0-9]%',COALESCE(name,''))-1)))
        ELSE LTRIM(RTRIM(name)) END AS clean_name
 FROM hackers
)
SELECT * FROM cleaned WHERE LOWER(clean_name) LIKE '%[aeiou]';
```
The lecture also extracts the first digit using SUBSTRING and passes it into CHARINDEX, subtracting one to exclude the first digit. Direct PATINDEX avoids the redundant search. Subtracting one is essential: SUBSTRING(name,1,position) includes the first digit. The instructor encounters an error described as an overflow while adjusting brackets; the exact error and on-screen query are not in the transcript.

## 19. Simple SQLite solution — RTRIM

For the stated data model where unwanted digits are trailing suffixes, use RTRIM with a character set:
```sql
WITH cleaned AS (
 SELECT *, TRIM(RTRIM(TRIM(name), '0123456789')) AS clean_name
 FROM hackers
)
SELECT * FROM cleaned
WHERE LOWER(SUBSTR(clean_name,-1,1)) IN ('a','e','i','o','u');
```
RTRIM removes trailing characters belonging to the supplied set, not the exact string '0123456789'. TRIM removes surrounding ordinary spaces, including a separator before the suffix. The CTE avoids repeating the expression. It leaves internal digits intact; use first-digit extraction (section 20) when the requirement is to discard everything from the first digit onward. For example, A1B23 becomes A1B with RTRIM but A with first-digit extraction. Neither approach can distinguish meaningful digits from unwanted suffixes without a business rule.

| id | raw name | clean_name | ends vowel |
|---:|---|---|---|
| 1 | Anita Rao1008 | Anita Rao | Yes |
| 2 | Abhishek12 | Abhishek | No |
| 3 | Tarun Maya11 | Tarun Maya | Yes |
| 4 | Aasha987 | Aasha | Yes |
| 5 | Gabriel23 | Gabriel | No |
| 6 | Aaron56 | Aaron | No |
| 7 | Neha | Neha | Yes |
| 8 | Saara42 | Saara | Yes |

Expected IDs: 1,3,4,7,8.

## 20. General SQLite solution — extract before first digit

Use the recursive scan with LEFT JOIN so names without digits, empty strings and NULL values are preserved during cleaning.
```sql
WITH RECURSIVE positions(id,name,pos) AS (
 SELECT id,name,1 FROM hackers WHERE LENGTH(name)>0
 UNION ALL
 SELECT id,name,pos+1 FROM positions
 WHERE pos<LENGTH(name) AND SUBSTR(name,pos,1) NOT GLOB '[0-9]'
), digit_positions AS (
 SELECT id, MIN(CASE WHEN SUBSTR(name,pos,1) GLOB '[0-9]'
                     THEN pos END) AS first_digit
 FROM positions GROUP BY id
), cleaned AS (
 SELECT h.*, d.first_digit,
   TRIM(CASE WHEN d.first_digit IS NULL THEN h.name
             ELSE SUBSTR(h.name,1,d.first_digit-1) END) AS clean_name
 FROM hackers h LEFT JOIN digit_positions d ON h.id=d.id
)
SELECT * FROM cleaned
WHERE LOWER(SUBSTR(clean_name,-1,1)) IN ('a','e','i','o','u');
```
This matches the original first-digit approach more closely. It assumes id is unique. If the first character is a digit the prefix is empty, so it does not pass the vowel filter. NULL stays NULL. Recursive scanning costs more than suffix trimming. Choose the simplest solution that matches the business rule.

## 21. Thinking approach

```mermaid
flowchart TD
 A[Inspect raw names] --> B{Only trailing digits?}
 B -->|Yes| C[TRIM and RTRIM digit set]
 B -->|No: discard from first digit| D[Find first digit position]
 D --> E[SUBSTR from 1 for position minus 1]
 C --> F[Extract final character of clean name]
 E --> F
 F --> G[LOWER and IN vowel list]
 G --> H[Return original columns plus clean name]
```

For substring + even ID: LIKE '%aa%' AND id % 2 = 0. For extraction: locate boundary, exclude unwanted digit, trim, then filter cleaned value. Validate no-digit, all-digit, NULL, empty and internal-digit cases.

## 22. Hands-on SQLite practice

Run [Practice.sql](Practice.sql) on a fresh database. Alternatively import [hackers.csv](hackers.csv) into the pre-created hackers table with header skipped, but do not insert the same rows twice. Includes scalar functions, type conversion examples, missing-value fallback, first digit extraction and both interview queries. FLOOR examples are commented because some SQLite builds omit math functions.

## 23. Interview flashcards

[Revealable flashcards](Flashcards.md) · [Interactive learning page](Flashcards.html) (download/open in browser).

## 24. Mastery checklist

[Mastery checklist](Mastery-Checklist.md) · [Interactive checklist](Flashcards.html#mastery).

## Final revision sheet

| Need | SQLite syntax |
|---|---|
| Remove surrounding spaces | TRIM(x) |
| Upper/lower case | UPPER(x), LOWER(x) |
| Output label | AS alias |
| Round downward | FLOOR(x) |
| Random integer | RANDOM() |
| Convert type | CAST(x AS INTEGER) |
| First available value | COALESCE(a,b,c) |
| Two-argument fallback | IFNULL(a,b) |
| Remainder | x % y |
| Extract substring | SUBSTR(x,start,length) |
| Literal position | INSTR(source,search) |
| Remove trailing digits | RTRIM(x,'0123456789') |
| Find digit position | Recursive character scan (no built-in PATINDEX) |

SQLite adaptations beyond the lecture are identified above. References: [SQLite core functions](https://www.sqlite.org/lang_corefunc.html), [expressions](https://www.sqlite.org/lang_expr.html), [math functions](https://www.sqlite.org/lang_mathfunc.html), [WITH](https://www.sqlite.org/lang_with.html), [CLI](https://www.sqlite.org/cli.html).

[Back to master index](../README.md)


## Lecture 14 supplement — Nested CAST and reversing strings

CAST transforms query values, not the stored column type (already covered). The instructor demonstrates concatenating integers as strings and casting the result back to integer:

```sql
SELECT CAST(1 AS TEXT) || CAST(2 AS TEXT); -- text '12'
SELECT CAST(CAST(1 AS TEXT) || CAST(2 AS TEXT) AS INTEGER); -- integer 12
SELECT 1+2; -- 3
```

Concatenation is not arithmetic addition. SQLite || automatically converts non-NULL numeric operands to text; explicit CAST is useful for clarity. Invalid integer conversions are already covered above.

### REVERSE

SQL Server REVERSE('Mulik Shrikant Dattatray') returns 'yartattaD tnakirhS kiluM'. SQLite has no standard built-in REVERSE; an extension or application-defined function can provide it. A recursive CTE can reverse ordinary text by code points:

```sql
WITH RECURSIVE rev(rest,result) AS (
 SELECT 'Mulik Shrikant Dattatray',''
 UNION ALL
 SELECT SUBSTR(rest,2),SUBSTR(rest,1,1)||result FROM rev WHERE LENGTH(rest)>0
)
SELECT result FROM rev WHERE rest='';
```

Result: yartattaD tnakirhS kiluM. This is a SQLite workaround, not the instructor's original syntax. It does not preserve complex Unicode grapheme clusters.

> Quick revision: Nested CAST can convert a concatenated text result back to numeric; REVERSE is dialect-specific.


## Supplement — Advanced NULL handling and three-valued logic

### Three-valued logic (3VL)
NULL is missing/unknown, not zero, empty text, or the string 'NULL'. Ordinary comparisons with NULL return UNKNOWN (SQLite NULL). WHERE, HAVING, aggregate FILTER and JOIN ON accept only TRUE; CASE WHEN chooses only TRUE. AND: FALSE dominates, TRUE AND UNKNOWN is UNKNOWN; OR: TRUE dominates, FALSE OR UNKNOWN is UNKNOWN; NOT UNKNOWN is UNKNOWN. Truth tables:
| A | B | AND | OR |
|---|---|---|---|
| T | T | T | T |
| T | F | F | T |
| T | U | U | T |
| F | T | F | T |
| F | F | F | F |
| F | U | F | U |
| U | T | U | T |
| U | F | F | U |
| U | U | U | U |
CHECK differs: SQLite rejects zero/false but permits NULL, so CHECK(amount>0) alone permits missing amounts; add NOT NULL when required (Chapter 2). Do not assume predicate evaluation order or short circuit for arbitrary AND/OR expressions.

### NULL-safe comparisons and propagation
Use IS NULL / IS NOT NULL, never = NULL or <> NULL. SQLite IS and IS NOT are NULL-safe equality/inequality for ordinary column operands. NULL IS NULL=1, NULL IS NOT NULL=0, 10 IS NULL=0. Standard IS NOT DISTINCT FROM / IS DISTINCT FROM aliases supported since SQLite 3.39.0. SQL Server/PostgreSQL dialect support varies; MySQL uses <=>. Special SQLite IS TRUE/FALSE syntax tests truthiness, not ordinary numeric equality. Arithmetic, ||, most scalar functions propagate NULL; exceptions include COALESCE, IFNULL, TYPEOF(NULL)='null', CONCAT (newer SQLite skips NULL), and logical operations above. Scalar MAX(10,NULL) is NULL whereas aggregate MAX ignores NULL. NULLIF(a,b) returns NULL if equal else a; NULLIF(0,0) protects ratios. CASE x WHEN NULL never matches; CASE WHEN x IS NULL does.

### IN, NOT IN, EXISTS
Chapter 4 covers basic membership. IN is equivalent to OR of equalities for nonempty scalar lists; NOT IN negates that result. 2 IN (1,NULL) is UNKNOWN; 1 IN (1,NULL) is TRUE; 2 NOT IN (1,NULL) is UNKNOWN. Thus a nullable right-side subquery can suppress all unmatched rows. NOT EXISTS correlated on matching key is generally preferred for anti-join; explicitly decide whether NULL left keys should qualify. Filtering NULL from NOT IN right side still leaves NULL left keys UNKNOWN for nonempty right side. SQLite accepts empty list IN () and NOT IN (), returning FALSE and TRUE respectively even for NULL left operand; portable empty subquery works too. EXISTS tests presence of rows, not projected values; EXISTS(SELECT NULL) is TRUE. NOT EXISTS with equality does not match NULL to NULL; use IS for null-safe key matching only if intended.

### JOIN, grouping, sorting and set semantics
Ordinary equality joins do not match NULL keys. Null-safe joins can multiply rows when multiple missing keys exist; do not equate unknown entities casually. LEFT JOIN anti-join should test a guaranteed non-NULL matched-side identifier, not a nullable attribute. Keep right-side match restrictions in ON if preserving unmatched left rows; WHERE may remove them. COUNT(*) after LEFT JOIN counts unmatched placeholders; COUNT(right.id) counts matches. GROUP BY groups NULL keys together; DISTINCT and set operators treat NULLs as duplicates for row comparison; UNIQUE constraints in SQLite ordinarily allow multiple NULLs. ASC sorts NULL first, DESC last by default; explicit NULLS FIRST/LAST since 3.30.0. Ordering of tied rows needs stable tie-breaker.

### Missingness and aggregation
COUNT(*)-COUNT(value) counts missing observations. COUNT(DISTINCT value) excludes NULL. AVG(value) excludes NULL; AVG(COALESCE(value,0)) imputes zero and includes those rows. SUM(a+b) excludes rows with either operand NULL; SUM(a)+SUM(b) separately aggregates known components but is NULL if either component has no known observations. SUM(COALESCE(a,0)+COALESCE(b,0)) imputes zeros explicitly. SUM over no rows is NULL; COALESCE(SUM(value),0) produces zero even for empty input, whereas SUM(COALESCE(value,0)) remains NULL on empty input. Conditional AVG without ELSE excludes nonqualifiers. Missing percentage = 100.0*(COUNT(*)-COUNT(value))/NULLIF(COUNT(*),0). Preserve unknown versus zero unless business policy authorizes imputation.

### Interview applications
1. Customers with no completed orders: NOT EXISTS with correlated customer key and status='Completed'. NULL source identifiers excluded explicitly if invalid; NULL order customer keys do not poison NOT EXISTS.
2. Detect changed attributes: old.value IS NOT new.value catches known-to-NULL and NULL-to-known transitions, unlike <>. Match on stable non-NULL business key first. 
3. Reconcile optional attributes: join on stable key and compare nullable attributes with IS / IS NOT; distinguish absent rows from present NULL attributes using row identifier.
4. Last known value and forward fill: Chapter 14 provides previous non-NULL sequence-key window technique; include current row for forward fill. Do not use MAX(value) to represent latest value. Partition by entity and use unique chronological ordering.
5. Fallback contact: COALESCE(NULLIF(TRIM(email),''),NULLIF(TRIM(phone),''),'Unavailable'); returns first nonblank known contact, not necessarily valid email/phone. Basic COALESCE/IFNULL/NULLIF already in sections 10–11.

> Revision: Establish NULL policy before filtering, joining, grouping or imputing. Test missing left keys, nullable right keys, empty sets, all-NULL groups and zero denominators.
