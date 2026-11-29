# Chapter 3 — Interview revision flashcards

Recall each answer before revealing it.

<details>
<summary>1. What does CREATE TABLE do?</summary>

Defines a table's structure; it does not insert records.

</details>

<details>
<summary>2. How do you create or open a SQLite database?</summary>

Open a database file, e.g. sqlite3 sql_class_3.db.

</details>

<details>
<summary>3. Does SQLite support CREATE DATABASE and USE?</summary>

No. Open the database through a tool, shell or API.

</details>

<details>
<summary>4. What happens if a table already exists?</summary>

CREATE TABLE normally fails; IF NOT EXISTS leaves it unchanged.

</details>

<details>
<summary>5. What separates column definitions?</summary>

Commas.

</details>

<details>
<summary>6. Does INTEGER require a length?</summary>

No.

</details>

<details>
<summary>7. Why store alphanumeric student IDs as TEXT?</summary>

To preserve letters, leading zeros and formatting.

</details>

<details>
<summary>8. What does SELECT * retrieve?</summary>

All columns; all rows if no filtering condition is applied.

</details>

<details>
<summary>9. What does SELECT * return for an empty table?</summary>

Column headings and zero records.

</details>

<details>
<summary>10. What is the purpose of a semicolon?</summary>

It terminates an SQL statement.

</details>

<details>
<summary>11. Why are some SQL words displayed in colour?</summary>

The editor uses syntax highlighting.

</details>

<details>
<summary>12. What does INSERT INTO do?</summary>

Adds new rows to a table.

</details>

<details>
<summary>13. What are the two basic INSERT methods?</summary>

With an explicit column list or without one.

</details>

<details>
<summary>14. How are text literals written?</summary>

Inside single quotes, e.g. 'Rahul'.

</details>

<details>
<summary>15. Must integer literals be quoted?</summary>

No.

</details>

<details>
<summary>16. What controls value order in explicit INSERT?</summary>

The column list specified in the INSERT statement.

</details>

<details>
<summary>17. Can an explicit INSERT column order differ from CREATE TABLE?</summary>

Yes, as long as values match the specified order.

</details>

<details>
<summary>18. What controls value order without a column list?</summary>

The table's defined column order.

</details>

<details>
<summary>19. What if four columns receive only three positional values?</summary>

SQLite rejects the statement due to a value-count mismatch.

</details>

<details>
<summary>20. Can NULL be explicitly inserted?</summary>

Yes, if the corresponding column and constraints permit it.

</details>

<details>
<summary>21. Is NULL the same as omitting a column?</summary>

No. NULL is an explicitly supplied missing value.

</details>

<details>
<summary>22. Can wrong column-value mapping succeed in ordinary SQLite?</summary>

Yes, because of dynamic typing; STRICT can reject incompatible types.

</details>

<details>
<summary>23. Can the same INSERT be run repeatedly?</summary>

Yes, unless a constraint or other rule prevents it.

</details>

<details>
<summary>24. Does INSERT automatically update an existing row?</summary>

No. A normal INSERT attempts to add a new record.

</details>

<details>
<summary>25. How can unwanted duplicate IDs be prevented?</summary>

Apply a PRIMARY KEY or UNIQUE constraint as appropriate.

</details>

<details>
<summary>26. How do you insert multiple rows in one statement?</summary>

Use comma-separated parenthesised value groups.

</details>

<details>
<summary>27. Can explicit column lists support multi-row INSERT?</summary>

Yes.

</details>

<details>
<summary>28. What does CHANGES() return?</summary>

The number of directly affected rows in the latest INSERT, UPDATE or DELETE.

</details>

<details>
<summary>29. Which INSERT method is usually recommended?</summary>

Explicit column names, for clarity and flexibility.

</details>

<details>
<summary>30. What is the column definition pattern?</summary>

Column name, declared data type, then relevant constraints.

</details>

<details>
<summary>31. Must every column have a constraint?</summary>

No. Choose constraints based on requirements.

</details>

<details>
<summary>32. Can a column have multiple constraints?</summary>

Yes, when the constraints are compatible and appropriate.

</details>

<details>
<summary>33. Is UNIQUE plus NOT NULL literally a PRIMARY KEY?</summary>

No. It enforces unique non-null values but does not declare a primary key.

</details>

<details>
<summary>34. What happens if a primary key is duplicated?</summary>

The insertion is rejected.

</details>

<details>
<summary>35. What happens if a UNIQUE non-NULL name is duplicated?</summary>

The insertion is rejected.

</details>

<details>
<summary>36. Does SQLite enforce VARCHAR(20) length?</summary>

No. Use a CHECK constraint with LENGTH() if required.

</details>

<details>
<summary>37. What is the usual default VARCHAR length in SQL Server declarations?</summary>

One character when the length is omitted; this is dialect-specific.

</details>

<details>
<summary>38. Does CHECK(employee_age &gt; 24) accept age 24?</summary>

No. It requires a value strictly greater than 24.

</details>

<details>
<summary>39. Does CHECK(employee_age &gt; 24) accept age 25?</summary>

Yes.

</details>

<details>
<summary>40. Can CHECK alone accept NULL?</summary>

Yes, if the expression evaluates to NULL.

</details>

<details>
<summary>41. Does a REAL salary column accept an integer literal?</summary>

Yes, SQLite can convert it to REAL.

</details>

<details>
<summary>42. What does NOT NULL prevent?</summary>

Storing NULL in the constrained column.

</details>

<details>
<summary>43. How do you activate DEFAULT 'Bangalore' for city?</summary>

Omit city from the explicit INSERT column list.

</details>

<details>
<summary>44. Will a positional INSERT with a missing value automatically use DEFAULT?</summary>

No. SQLite rejects the value-count mismatch.

</details>

<details>
<summary>45. Does explicitly inserting NULL activate a column default?</summary>

No, under ordinary INSERT behaviour.

</details>

<details>
<summary>46. Does SQLite allow DEFAULT inside individual VALUES positions?</summary>

No. Omit the column instead.

</details>

<details>
<summary>47. What does INSERT INTO table_name DEFAULT VALUES do?</summary>

Inserts a row using defaults and automatically generated values.

</details>

<details>
<summary>48. What is the parent table in the lecture example?</summary>

employee, containing the referenced employee_id.

</details>

<details>
<summary>49. What is the child table in the lecture example?</summary>

department, containing the foreign key employee_id.

</details>

<details>
<summary>50. What does REFERENCES specify?</summary>

The parent table and referenced key.

</details>

<details>
<summary>51. How do we enable foreign key enforcement?</summary>

PRAGMA foreign_keys = ON; before starting a transaction.

</details>

<details>
<summary>52. Can employee 106 be referenced if only 101 and 102 exist?</summary>

No, with foreign key enforcement enabled.

</details>

<details>
<summary>53. Can two department rows reference employee 101?</summary>

Yes. A foreign key does not itself enforce uniqueness.

</details>

<details>
<summary>54. Can a foreign key be NULL?</summary>

Yes, unless NOT NULL or another rule prohibits it.

</details>

<details>
<summary>55. What does PRAGMA foreign_key_check return if there are no violations?</summary>

No rows.

</details>

<details>
<summary>56. What should you check first when INSERT fails?</summary>

Table existence, value count, column mapping, types and constraints.

</details>

[Interactive version](Flashcards.html) (download and open in browser) · [Notes](Notes.md) · [Index](../README.md)


## Supplement — Advanced DML, DDL and transactions

<details>
<summary>57. Explain SQL command categories and its edge cases.</summary>

DDL defines structures; DML modifies records; SELECT retrieves; TCL manages transaction boundaries. DQL/DML classification varies. SQLite has no native TRUNCATE, MERGE, GRANT or REVOKE.

</details>

<details>
<summary>58. Write the SQL command categories practice query.</summary>

SELECT sqlite_version();

</details>

<details>
<summary>59. Predict SQL command categories fixture output.</summary>

Version depends on environment.

</details>

<details>
<summary>60. Explain INSERT SELECT and CTAS and its edge cases.</summary>

INSERT INTO SELECT loads an existing schema by positional mapping and enforces destination constraints. CTAS creates a table with inferred declared types but no inherited constraints, indexes or triggers. TEMP tables persist within connection, unlike statement-scoped CTEs.

</details>

<details>
<summary>61. Write the INSERT SELECT and CTAS practice query.</summary>

CREATE TEMP TABLE dml03_source(id INTEGER PRIMARY KEY,k TEXT,a INTEGER,s TEXT); INSERT INTO dml03_source VALUES(101,'A',1500,'Completed'),(102,'B',800,'Failed'),(103,'A',2500,'Completed'); CREATE TEMP TABLE dml03_target(id INTEGER PRIMARY KEY,k TEXT,a INTEGER); INSERT INTO dml03_target SELECT id,k,a FROM dml03_source WHERE s='Completed'; CREATE TEMP TABLE dml03_snapshot AS SELECT * FROM dml03_target; SELECT COUNT(*) FROM dml03_snapshot;

</details>

<details>
<summary>62. Predict INSERT SELECT and CTAS fixture output.</summary>

2 rows.

</details>

<details>
<summary>63. Explain UPDATE and conditional updates and its edge cases.</summary>

UPDATE changes existing records; omitted WHERE targets all rows. Preview exact predicate with SELECT. CASE supports different assignments. Expressions normally read original row values; use explicit NULL policy.

</details>

<details>
<summary>64. Write the UPDATE and conditional updates practice query.</summary>

UPDATE dml03_target SET a=CASE WHEN a>=2000 THEN a+100 ELSE a END WHERE k='A'; SELECT id,a FROM dml03_target ORDER BY id;

</details>

<details>
<summary>65. Predict UPDATE and conditional updates fixture output.</summary>

101:1500; 103:2600.

</details>

<details>
<summary>66. Explain Correlated UPDATE and UPDATE FROM and its edge cases.</summary>

Use correlated scalar lookup plus EXISTS guard for unmatched rows. SQLite UPDATE FROM since 3.33; if multiple source rows match one target, chosen source is arbitrary. Preaggregate or deduplicate source deterministically.

</details>

<details>
<summary>67. Write the Correlated UPDATE and UPDATE FROM practice query.</summary>

CREATE TEMP TABLE dml03_adjust(id INTEGER PRIMARY KEY,delta INTEGER); INSERT INTO dml03_adjust VALUES(101,50); UPDATE dml03_target AS t SET a=a+(SELECT delta FROM dml03_adjust AS s WHERE s.id=t.id) WHERE EXISTS(SELECT 1 FROM dml03_adjust AS s WHERE s.id=t.id); SELECT id,a FROM dml03_target ORDER BY id;

</details>

<details>
<summary>68. Predict Correlated UPDATE and UPDATE FROM fixture output.</summary>

101:1550; 103:2600.

</details>

<details>
<summary>69. Explain DELETE and referential integrity and its edge cases.</summary>

DELETE removes rows, WHERE optional; preview first. Foreign keys can restrict, cascade or set NULL depending on definitions and enforcement. DELETE without WHERE preserves structure, not necessarily identity sequence. TRUNCATE is not SQLite syntax; dialect semantics differ.

</details>

<details>
<summary>70. Write the DELETE and referential integrity practice query.</summary>

SAVEPOINT dml03_delete; DELETE FROM dml03_target WHERE id=101; SELECT COUNT(*) FROM dml03_target; ROLLBACK TO dml03_delete; RELEASE dml03_delete;

</details>

<details>
<summary>71. Predict DELETE and referential integrity fixture output.</summary>

1 before rollback; 2 after.

</details>

<details>
<summary>72. Explain ALTER TABLE and DROP and its edge cases.</summary>

SQLite supports rename table/column, add column, drop column (3.35+); restrictions apply for constraints and dependencies. Complex changes may require table rebuild; preserve constraints/indexes/triggers, validate foreign keys. DROP TABLE removes structure and rows. IF EXISTS does not make destructive commands safe.

</details>

<details>
<summary>73. Write the ALTER TABLE and DROP practice query.</summary>

ALTER TABLE dml03_snapshot ADD COLUMN batch_id TEXT DEFAULT 'b1'; ALTER TABLE dml03_snapshot RENAME COLUMN batch_id TO load_batch; SELECT load_batch,COUNT(*) FROM dml03_snapshot GROUP BY load_batch;

</details>

<details>
<summary>74. Predict ALTER TABLE and DROP fixture output.</summary>

b1,2.

</details>

<details>
<summary>75. Explain Transactions and ACID and its edge cases.</summary>

Atomicity all-or-nothing transaction; consistency preserves defined constraints/invariants when application logic is correct; isolation controls concurrent visibility; durability committed changes survive under appropriate storage/settings. SQLite autocommit outside explicit transaction, single writer; BEGIN DEFERRED default, IMMEDIATE reserves write transaction; COMMIT persists, ROLLBACK undoes. Failed statement does not always roll back entire transaction.

</details>

<details>
<summary>76. Write the Transactions and ACID practice query.</summary>

SAVEPOINT dml03_transfer; UPDATE dml03_target SET a=a-100 WHERE id=101; UPDATE dml03_target SET a=a+100 WHERE id=103; SELECT SUM(a) FROM dml03_target; ROLLBACK TO dml03_transfer; RELEASE dml03_transfer;

</details>

<details>
<summary>77. Predict Transactions and ACID fixture output.</summary>

4150 unchanged by transfer; rollback restores original values.

</details>

<details>
<summary>78. Explain SAVEPOINT and error handling and its edge cases.</summary>

SAVEPOINT names nested recovery points. ROLLBACK TO undoes later changes but keeps savepoint active; RELEASE removes savepoint, outermost release commits if no enclosing transaction. Use application error handling; check affected rows and business invariants, rollback on failure.

</details>

<details>
<summary>79. Write the SAVEPOINT and error handling practice query.</summary>

SAVEPOINT dml03_outer; UPDATE dml03_target SET a=a+10 WHERE id=101; SAVEPOINT dml03_inner; UPDATE dml03_target SET a=a+99 WHERE id=103; ROLLBACK TO dml03_inner; RELEASE dml03_inner; SELECT id,a FROM dml03_target ORDER BY id; ROLLBACK TO dml03_outer; RELEASE dml03_outer;

</details>

<details>
<summary>80. Predict SAVEPOINT and error handling fixture output.</summary>

1560,2600 inside outer; restored 1550,2600.

</details>

<details>
<summary>81. Explain Conflict handling and UPSERT and its edge cases.</summary>

SQLite UPSERT 3.24+ uses ON CONFLICT(unique key) DO NOTHING or DO UPDATE. excluded refers to proposed input. INSERT OR IGNORE may suppress other applicable constraint violations; REPLACE can delete existing rows and insert new ones, with FK/trigger consequences. Prefer targeted conflict policy.

</details>

<details>
<summary>82. Write the Conflict handling and UPSERT practice query.</summary>

INSERT INTO dml03_target VALUES(101,'A',9999) ON CONFLICT(id) DO NOTHING; INSERT INTO dml03_target VALUES(101,'A',1600) ON CONFLICT(id) DO UPDATE SET a=excluded.a; SELECT id,a FROM dml03_target WHERE id=101;

</details>

<details>
<summary>83. Predict Conflict handling and UPSERT fixture output.</summary>

101,1600.

</details>

<details>
<summary>84. Explain Version-aware incremental load and its edge cases.</summary>

Deduplicate staging keys by version and stable tie-breaker, then UPSERT only newer versions. Equal version conflicts need explicit policy. INSERT SELECT with ON CONFLICT should include WHERE true or real predicate to avoid SQLite parser ambiguity. Unique NOT NULL business key required for idempotency.

</details>

<details>
<summary>85. Write the Version-aware incremental load practice query.</summary>

CREATE TEMP TABLE dml03_current(k TEXT NOT NULL PRIMARY KEY,v INTEGER NOT NULL,a INTEGER); INSERT INTO dml03_current VALUES('A',2,200); WITH stage(id,k,v,a) AS (VALUES(1,'A',1,100),(2,'A',3,300),(3,'B',1,50)),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY v DESC,id DESC) AS rn FROM stage) INSERT INTO dml03_current(k,v,a) SELECT k,v,a FROM r WHERE rn=1 ON CONFLICT(k) DO UPDATE SET v=excluded.v,a=excluded.a WHERE excluded.v>dml03_current.v; SELECT * FROM dml03_current ORDER BY k;

</details>

<details>
<summary>86. Predict Version-aware incremental load fixture output.</summary>

A,3,300; B,1,50.

</details>

<details>
<summary>87. Explain MERGE and source-target synchronization and its edge cases.</summary>

MERGE in other dialects may handle matched updates and unmatched inserts/deletes; exact syntax varies. SQLite uses targeted UPSERT plus separate DELETE when full authoritative snapshot requires removal. Never delete absent keys from partial incremental batch. Wrap related statements in transaction.

</details>

<details>
<summary>88. Write the MERGE and source-target synchronization practice query.</summary>

SAVEPOINT dml03_sync; DELETE FROM dml03_current WHERE NOT EXISTS(SELECT 1 FROM (SELECT 'A' AS k) AS src WHERE src.k=dml03_current.k); SELECT * FROM dml03_current; ROLLBACK TO dml03_sync; RELEASE dml03_sync;

</details>

<details>
<summary>89. Predict MERGE and source-target synchronization fixture output.</summary>

A only before rollback; B restored.

</details>

<details>
<summary>90. Explain RETURNING and affected rows and its edge cases.</summary>

SQLite RETURNING since 3.35 returns modified rows for top-level INSERT/UPDATE/DELETE; output order not guaranteed, not usable as a CTE result in SQLite, does not report auxiliary trigger/FK changes. changes() reports direct changes from most recent DML; not equivalent to full business validation.

</details>

<details>
<summary>91. Write the RETURNING and affected rows practice query.</summary>

UPDATE dml03_target SET a=a+1 WHERE id=101 RETURNING id,a; SELECT changes();

</details>

<details>
<summary>92. Predict RETURNING and affected rows fixture output.</summary>

101,1601; changes=1.

</details>

<details>
<summary>93. Explain Safe full refresh and validation and its edge cases.</summary>

Stage data, validate keys/counts and expected totals, then replace target contents transactionally. Avoid DROP/CTAS if target constraints must survive. Empty source may signal upstream failure rather than legitimate empty dataset; validate first. Use bound parameters in application SQL.

</details>

<details>
<summary>94. Write the Safe full refresh and validation practice query.</summary>

SAVEPOINT dml03_refresh; DELETE FROM dml03_target; INSERT INTO dml03_target SELECT id,k,a FROM dml03_source WHERE s='Completed'; SELECT COUNT(*),SUM(a) FROM dml03_target; ROLLBACK TO dml03_refresh; RELEASE dml03_refresh; DROP TABLE dml03_current; DROP TABLE dml03_adjust; DROP TABLE dml03_snapshot; DROP TABLE dml03_target; DROP TABLE dml03_source;

</details>

<details>
<summary>95. Predict Safe full refresh and validation fixture output.</summary>

2,4000 before rollback; temporary fixtures cleaned up.

</details>