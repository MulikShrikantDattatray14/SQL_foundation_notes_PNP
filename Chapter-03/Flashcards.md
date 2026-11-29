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
