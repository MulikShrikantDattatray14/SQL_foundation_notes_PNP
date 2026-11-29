# Chapter 3 — Mastery checklist

Mark mastery only when you can explain the concept and execute relevant SQL independently.

## Database and table creation

- [ ] Opening a SQLite database
- [ ] CREATE DATABASE and USE dialect difference
- [ ] CREATE TABLE syntax
- [ ] Column names, types and commas
- [ ] Choosing TEXT for identifiers
- [ ] Empty table structure
- [ ] SELECT * and semicolons
- [ ] Syntax highlighting

## Inserting data

- [ ] INSERT with explicit column names
- [ ] Mapping values to listed columns
- [ ] Reordering INSERT columns
- [ ] String and integer literals
- [ ] SQLite dynamic typing and wrong mapping
- [ ] Duplicate records without constraints
- [ ] Positional INSERT
- [ ] Positional column order
- [ ] Value-count mismatch
- [ ] Explicit NULL vs omitted column
- [ ] Multi-row INSERT with and without column list
- [ ] Rows affected and CHANGES()
- [ ] Choosing the recommended INSERT method

## Constraints in practice

- [ ] Employee table with five constraints
- [ ] Multiple constraints on one column
- [ ] PRIMARY KEY vs UNIQUE plus NOT NULL
- [ ] CHECK boundary >24
- [ ] Wrong value count vs constraint failure
- [ ] VARCHAR length dialect difference
- [ ] REAL salary and integer literals
- [ ] Duplicate primary key rejection
- [ ] Duplicate UNIQUE value rejection
- [ ] NOT NULL rejection
- [ ] DEFAULT with omitted column
- [ ] Explicit NULL vs DEFAULT
- [ ] DEFAULT VALUES
- [ ] CHECK and NULL behaviour

## Foreign keys and practical verification

- [ ] Parent and child tables
- [ ] FOREIGN KEY and REFERENCES syntax
- [ ] Enabling foreign key enforcement
- [ ] Valid parent reference
- [ ] Invalid parent reference
- [ ] Repeated foreign keys
- [ ] Nullable foreign keys
- [ ] PRAGMA foreign_key_list and foreign_key_check
- [ ] Running complete practice script
- [ ] Diagnosing INSERT errors and verifying results

[Interactive checklist](Flashcards.html#mastery) · [Notes](Notes.md) · [Index](../README.md)


## Supplement — Advanced DML, DDL and transactions

- [ ] Explain SQL command categories and its edge cases.
- [ ] Write the SQL command categories practice query.
- [ ] Predict SQL command categories fixture output.
- [ ] Explain INSERT SELECT and CTAS and its edge cases.
- [ ] Write the INSERT SELECT and CTAS practice query.
- [ ] Predict INSERT SELECT and CTAS fixture output.
- [ ] Explain UPDATE and conditional updates and its edge cases.
- [ ] Write the UPDATE and conditional updates practice query.
- [ ] Predict UPDATE and conditional updates fixture output.
- [ ] Explain Correlated UPDATE and UPDATE FROM and its edge cases.
- [ ] Write the Correlated UPDATE and UPDATE FROM practice query.
- [ ] Predict Correlated UPDATE and UPDATE FROM fixture output.
- [ ] Explain DELETE and referential integrity and its edge cases.
- [ ] Write the DELETE and referential integrity practice query.
- [ ] Predict DELETE and referential integrity fixture output.
- [ ] Explain ALTER TABLE and DROP and its edge cases.
- [ ] Write the ALTER TABLE and DROP practice query.
- [ ] Predict ALTER TABLE and DROP fixture output.
- [ ] Explain Transactions and ACID and its edge cases.
- [ ] Write the Transactions and ACID practice query.
- [ ] Predict Transactions and ACID fixture output.
- [ ] Explain SAVEPOINT and error handling and its edge cases.
- [ ] Write the SAVEPOINT and error handling practice query.
- [ ] Predict SAVEPOINT and error handling fixture output.
- [ ] Explain Conflict handling and UPSERT and its edge cases.
- [ ] Write the Conflict handling and UPSERT practice query.
- [ ] Predict Conflict handling and UPSERT fixture output.
- [ ] Explain Version-aware incremental load and its edge cases.
- [ ] Write the Version-aware incremental load practice query.
- [ ] Predict Version-aware incremental load fixture output.
- [ ] Explain MERGE and source-target synchronization and its edge cases.
- [ ] Write the MERGE and source-target synchronization practice query.
- [ ] Predict MERGE and source-target synchronization fixture output.
- [ ] Explain RETURNING and affected rows and its edge cases.
- [ ] Write the RETURNING and affected rows practice query.
- [ ] Predict RETURNING and affected rows fixture output.
- [ ] Explain Safe full refresh and validation and its edge cases.
- [ ] Write the Safe full refresh and validation practice query.
- [ ] Predict Safe full refresh and validation fixture output.
