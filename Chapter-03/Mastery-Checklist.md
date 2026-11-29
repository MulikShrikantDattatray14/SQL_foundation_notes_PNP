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
