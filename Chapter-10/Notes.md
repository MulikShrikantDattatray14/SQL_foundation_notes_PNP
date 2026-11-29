# SQL Mastery — Chapter 10: CASE WHEN and Conditional Aggregation

**Level:** Beginner to interview-ready fundamentals  
**Dialect:** SQLite  
**Source:** PNP Lecture 10 transcript  
**Objective:** Categorise records, create conditional flags, count and sum conditionally, and transform rows into columns.

The instructor teaches categorisation and aggregation with CASE; ORDER BY with CASE is deferred to the next lecture. Sample datasets are reconstructed because the original screen and tables are not supplied. Classroom claims and supplementary SQLite corrections are distinguished.

## 1. Conditional logic
The instructor compares CASE to everyday food/eating decisions and Python if/else. CASE is a SQL expression returning a value, not a procedural control-flow statement.
```sql
SELECT CASE WHEN 2>3 THEN 'True' ELSE 'False' END AS result;
```

## 2. CASE syntax
```sql
CASE WHEN condition1 THEN value1
     WHEN condition2 THEN value2
     ELSE fallback
END
```
WHEN specifies conditions, THEN output, ELSE fallback, END closes the expression. In SELECT this produces a calculated output column, not a permanent schema change. First true WHEN wins. ELSE is optional (defaults to NULL); END is required. AS names an output column.

## 3. Condition ordering (supplementary)
```sql
SELECT CASE WHEN 75>=75 THEN 'Distinction'
 WHEN 75>=40 THEN 'Pass' ELSE 'Fail' END AS grade;
```
Test more specific or higher thresholds first when conditions overlap.

# PART B — CATEGORISATION

## 4. Customer vowel flag
The classroom asks for all customer columns plus V when first_name starts with a vowel, C otherwise. SQL Server uses LIKE '[AEIOU]%'; SQLite LIKE does not support bracket character classes.
```sql
SELECT *,CASE WHEN UPPER(SUBSTR(first_name,1,1))
 IN ('A','E','I','O','U') THEN 'V' ELSE 'C' END AS flag
FROM customers;
```
Alternative: five LIKE conditions joined with OR, or UPPER(first_name) GLOB '[AEIOU]*'. GLOB is case-sensitive and uses * rather than %.

## 5. Flag edge cases (supplementary)
The classroom ELSE assumes valid English names. NULL, blanks and nonletters otherwise fall into C. For data quality:
```sql
SELECT first_name,CASE
 WHEN first_name IS NULL OR TRIM(first_name)='' THEN 'Unknown'
 WHEN UPPER(SUBSTR(TRIM(first_name),1,1)) IN ('A','E','I','O','U') THEN 'V'
 WHEN UPPER(SUBSTR(TRIM(first_name),1,1)) GLOB '[A-Z]' THEN 'C'
 ELSE 'Unknown' END AS flag FROM customers;
```
This is an ASCII English alphabet classification, not a universal linguistic rule.

## 6. Email length categories
Final classroom requirement: >10 long, <10 short, =10 medium. SQL Server LEN becomes SQLite LENGTH (trailing-space handling differs).
```sql
SELECT email,CASE WHEN LENGTH(email)>10 THEN 'Long email'
 WHEN LENGTH(email)<10 THEN 'Short email'
 ELSE 'Medium email' END AS email_flag FROM customers;
```
For non-NULL values the remaining case is exactly 10. NULL falls through to ELSE, so add WHEN email IS NULL THEN 'Unknown' for robust logic. Instructor reports all displayed classroom emails were long; illustrative data includes all boundaries.

## 7. Multiple CASE columns
```sql
SELECT *,
 CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN 'V' ELSE 'C' END AS name_flag,
 CASE WHEN LENGTH(email)>10 THEN 'Long email' WHEN LENGTH(email)<10 THEN 'Short email' ELSE 'Medium email' END AS email_flag
FROM customers;
```
Each CASE independently produces a calculated column.

## 8. Multiple conditions in WHEN
```sql
SELECT first_name,last_name,CASE
 WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U')
 AND UPPER(SUBSTR(last_name,1,1)) IN ('A','E','I','O','U')
 THEN 'V' ELSE 'C' END AS flag FROM customers;
```
AND requires both conditions true; OR requires at least one true. Multiple WHEN branches are different from multiple predicates within a WHEN.

> **Quick revision:** CASE categorises rows without changing the underlying table. Use explicit aliases and handle missing values when the business requires it.

# PART C — CONDITIONAL AGGREGATION

## 9. Count customers by flag using a derived table
```sql
SELECT flag,COUNT(customer_id) AS customer_count
FROM (
 SELECT customer_id,CASE WHEN UPPER(SUBSTR(first_name,1,1))
 IN ('A','E','I','O','U') THEN 'V' ELSE 'C' END AS flag
 FROM customers
) T GROUP BY flag;
```
First create the flag, then group and count. The instructor reports 429 consonant and 97 vowel customers (526 total); these are classroom figures, not independently reproducible without original records. The practice data yields C=3, V=5.

## 10. Conditional COUNT
```sql
SELECT
 COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U')
 THEN customer_id ELSE NULL END) AS vowel_customers,
 COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) NOT IN ('A','E','I','O','U')
 THEN customer_id ELSE NULL END) AS consonant_customers
FROM customers;
```
The intended classroom syntax is COUNT(CASE ... END), not CASE containing COUNT. Each row contributes its ID or NULL; COUNT ignores NULL. For valid non-NULL names this matches the derived-table counts, displayed as columns rather than rows. NOT IN on NULL produces unknown; a NULL name is excluded here but falls into ELSE C in the original categorisation. To reproduce that ELSE exactly, use COUNT(CASE WHEN vowel_condition THEN NULL ELSE customer_id END). For robust business classification use an explicit unknown category.

## 11. COUNT and NULL versus zero
COUNT(*) counts rows; COUNT(expression) counts non-NULL values. COUNT(0) counts zero as a non-NULL value. COUNT(CASE WHEN condition THEN 1 ELSE 0 END) counts every row, not just matches. Use COUNT(CASE WHEN condition THEN 1 END) or SUM(CASE WHEN condition THEN 1 ELSE 0 END). COUNT(customer_id) counts non-NULL IDs; if the table has repeated customer IDs and the requirement is unique people, use COUNT(DISTINCT CASE WHEN condition THEN customer_id END).

## 12. Row output versus column output
Derived table + GROUP BY flag produces one row per observed flag; conditional COUNT without GROUP BY produces one aggregate row with separate columns. Both may express the same counts for valid inputs. Different shapes and missing-category handling matter: conditional COUNT returns zero for no matches, while grouping may omit absent categories. SUM on empty input returns NULL unless COALESCE is applied.

## 13. Monthly conditional aggregation
The instructor adds MONTH(date_entered) and GROUP BY. SQLite:
```sql
SELECT STRFTIME('%m',date_entered) AS month,
 COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN customer_id END) AS vowel_customers,
 COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) NOT IN ('A','E','I','O','U') THEN customer_id END) AS consonant_customers
FROM customers GROUP BY STRFTIME('%m',date_entered)
ORDER BY month;
```
Month-only groups merge years. Prefer STRFTIME('%Y-%m',date_entered) for chronological reports. NULL date produces a NULL month group unless filtered; classroom mentions a NULL group after adding a test record. SQL Server does not generally allow SELECT aliases in GROUP BY, while SQLite permits many such references; repeat the expression for portability and avoid name collisions. Simplified logical order: FROM, WHERE, GROUP BY, HAVING, SELECT, ORDER BY.

# PART D — INTERVIEW PROBLEMS

## 14. Merchant payment data: problem
Instructor attributes the question to Amazon and Uber; this provenance is not independently verified. Input columns: transaction_date, merchant, amount, payment_mode. Output: one row per merchant with cash and online totals. Merchant 1 has cash 150 and 100, online 500, so cash=250 and online=500. Other rows are synthetic examples.

## 15. Merchant payment totals using SUM(CASE)
```sql
SELECT merchant,
 SUM(CASE WHEN payment_mode='Online' THEN amount ELSE 0 END) AS online,
 SUM(CASE WHEN payment_mode='Cash' THEN amount ELSE 0 END) AS cash
FROM payment_data GROUP BY merchant ORDER BY merchant;
```
Each CASE produces the contribution for one payment mode. SUM adds it within merchant groups. ELSE 0 gives zero contributions for nonmatching rows; ELSE NULL can yield NULL when no matching non-NULL values exist. SUM ignores NULL and sums zeros; it does not count zeros. If matching amounts are NULL, choose the appropriate data-quality policy rather than automatically treating missing amounts as zero. Grouping by merchant and payment_mode alone produces row-level categories, not separate cash and online columns.

## 16. Pivot concept and DECODE doubt
Conditional aggregation converts category rows into columns. Instructor mentions SQL Server PIVOT and UNPIVOT but defers teaching them. SQLite has no native PIVOT clause; CASE-based aggregation is appropriate for known categories. A student asks about DECODE; instructor says he has not used it and recommends CASE. Oracle DECODE is dialect-specific; SQLite does not have that Oracle function built in.

## 17. Performance comparison
The instructor discusses derived-table grouping versus direct conditional counts and suggests ungrouped conditional counts may be faster for large inputs. They have different output shapes; no universal performance ranking is established. Compare equivalent requirements with EXPLAIN QUERY PLAN and representative benchmarks. Repeated execution does not guarantee a subquery cache. When adding month, both approaches need grouping at monthly grain.

## 18. Student marks: problem
Input is student_id, subject, marks; output is one row per student with English, Math and Science columns. Instructor mentions student 1001 and Math 85; remaining sample marks are illustrative. Assumption: at most one mark per student and subject. No semester/repeated assessment dimension in the classroom task.

## 19. Why AVG with ELSE 0 fails
```sql
SELECT student_id,AVG(CASE WHEN subject='Math' THEN marks ELSE 0 END) AS math
FROM students GROUP BY student_id;
```
For marks 85 in Math plus English and Science rows, AVG computes (85+0+0)/3, not 85. The instructor demonstrates this incorrect approach before correcting it. AVG with ELSE NULL would ignore unrelated subject rows, but duplicates would change the meaning to an average.

## 20. Correct marks pivot using SUM
```sql
SELECT student_id,
 SUM(CASE WHEN subject='English' THEN marks ELSE 0 END) AS english,
 SUM(CASE WHEN subject='Math' THEN marks ELSE 0 END) AS math,
 SUM(CASE WHEN subject='Science' THEN marks ELSE 0 END) AS science
FROM students GROUP BY student_id ORDER BY student_id;
```
Under the one-mark-per-subject assumption, a matching mark plus zeros equals that mark. For a missing subject the zero can be misleading; use ELSE NULL if missing must remain unknown.

## 21. MAX alternative and repeated marks
```sql
SELECT student_id,
 MAX(CASE WHEN subject='English' THEN marks END) AS english,
 MAX(CASE WHEN subject='Math' THEN marks END) AS math,
 MAX(CASE WHEN subject='Science' THEN marks END) AS science
FROM students GROUP BY student_id ORDER BY student_id;
```
A student asks about MAX; instructor confirms it works for a single value. MAX without ELSE 0 preserves missing subject as NULL and works for negative marks too. If several marks exist per student/subject, SUM totals them, MAX selects highest, AVG averages them: choose based on revised business requirement. Check duplicate grain:
```sql
SELECT student_id,subject,COUNT(*) AS n FROM students
GROUP BY student_id,subject HAVING COUNT(*)>1;
```
Do not arbitrarily aggregate repeated assessments when the intended grain is unclear.

# PART E — MASTERY

## 22. Thinking framework
```mermaid
flowchart TD
 A[Identify desired output grain] --> B[Identify categories and conditions]
 B --> C[Choose CASE outputs]
 C --> D[Choose COUNT or SUM or MAX]
 D --> E[Choose NULL or zero semantics]
 E --> F[GROUP BY required keys]
 F --> G[Verify boundaries and duplicate grain]
```
For classification use CASE alone. For counts use COUNT with NULL or SUM of 1/0. For totals use SUM of amounts. For a single existing value use MAX or SUM only under the correct uniqueness assumption.

## 23. Practice and next lecture
Run [Practice.sql](Practice.sql) in a fresh SQLite database. Practice vowel flags, email boundaries, multi-condition CASE, flag grouping, conditional counts, monthly counts, merchant payments and student marks. ORDER BY with CASE, PIVOT/UNPIVOT details and additional sample questions were announced, not taught in this transcript.

## 24. Active recall and mastery
[Flashcards](Flashcards.md) · [Interactive learning](Flashcards.html) · [Mastery checklist](Mastery-Checklist.md)

## Final revision sheet
| Requirement | Pattern |
|---|---|
| Categorise | CASE WHEN condition THEN value ELSE fallback END |
| Count matches | COUNT(CASE WHEN condition THEN 1 END) |
| Count unique entities | COUNT(DISTINCT CASE WHEN condition THEN id END) |
| Sum matches | SUM(CASE WHEN condition THEN amount ELSE 0 END) |
| Single existing subject mark | MAX(CASE WHEN subject='Math' THEN marks END) |
| Monthly grain | GROUP BY STRFTIME('%Y-%m',date_entered) |
| Preserve missing category as unknown | ELSE NULL |
| Convert categories into columns | Conditional aggregation |

[Back to master index](../README.md)
