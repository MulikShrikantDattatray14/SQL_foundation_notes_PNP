# Chapter 2 — Mastery checklist

Mark mastery only when you can explain concepts, write SQLite syntax independently and handle edge cases.

## Data type fundamentals

- [ ] Purpose of data types
- [ ] Character vs string
- [ ] String literals and LENGTH()

## String data types

- [ ] CHAR fixed-length behaviour
- [ ] VARCHAR variable-length behaviour
- [ ] CHAR vs VARCHAR interview differences
- [ ] Database-specific length and performance differences
- [ ] CHAR and VARCHAR behaviour in SQLite
- [ ] Enforcing string length using CHECK

## Numerical data types

- [ ] INTEGER, INT and BIGINT
- [ ] Integer ranges and SQLite integer storage
- [ ] Numerical quantities vs textual identifiers
- [ ] FLOAT and REAL
- [ ] Precision and scale
- [ ] Floating-point precision and integer monetary storage

## Date and time

- [ ] DATE and date formatting
- [ ] DATETIME and fractional seconds
- [ ] TIMESTAMP
- [ ] DATETIME vs TIMESTAMP
- [ ] Year 2038 limitation
- [ ] SQLite date and time representations
- [ ] Date and time functions
- [ ] CURRENT_TIMESTAMP and UTC
- [ ] Event time vs ingestion time

## SQLite typing

- [ ] Five storage classes
- [ ] Five type affinities
- [ ] Dynamic typing and TYPEOF()
- [ ] STRICT tables

## Constraint fundamentals

- [ ] Purpose of constraints
- [ ] NULL vs zero vs empty string
- [ ] IS NULL and IS NOT NULL
- [ ] NOT NULL constraint
- [ ] UNIQUE constraint
- [ ] Multiple NULL values in UNIQUE
- [ ] DEFAULT constraint
- [ ] Omitted values vs explicit NULL
- [ ] CHECK constraint
- [ ] CHECK boundary conditions
- [ ] CHECK and NULL behaviour

## Keys and relationships

- [ ] Primary key fundamentals
- [ ] Duplicate primary-key handling
- [ ] SQLite primary-key exceptions
- [ ] Composite primary keys
- [ ] PRIMARY KEY vs UNIQUE
- [ ] Foreign key fundamentals
- [ ] Parent and child tables
- [ ] Referential integrity
- [ ] Duplicate and NULL foreign keys
- [ ] Enabling SQLite foreign key enforcement
- [ ] PRIMARY KEY vs FOREIGN KEY

## Practical implementation

- [ ] Creating tables with multiple constraints
- [ ] Column-level vs table-level constraints
- [ ] Testing valid and invalid insertions
- [ ] Building related tables
- [ ] Inspecting schema and foreign keys

[Interactive checklist](Flashcards.html#mastery) · [Notes](Notes.md) · [Index](../README.md)


## Lecture 14 additions

- [ ] How do SQLite LENGTH and SQL Server LEN differ for trailing spaces?
- [ ] Does LENGTH count table rows?
- [ ] What is SQLite's equivalent of DATEADD(day,-8,'2023-01-01')?
- [ ] How do you convert an ISO date to datetime in SQLite?
- [ ] How do you extract the UTC date from CURRENT_TIMESTAMP?
