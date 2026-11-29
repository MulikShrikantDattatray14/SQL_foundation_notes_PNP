# Chapter 4 — Mastery checklist

Mark each concept only when you can explain it and solve the related SQLite questions independently.

## Importing data

- [ ] CSV and Excel formats
- [ ] Original SQL Server import workflow
- [ ] SQLite DB Browser import
- [ ] SQLite shell .import
- [ ] Header handling and destination table
- [ ] Reviewing inferred types
- [ ] Primary key selection
- [ ] Blank values vs NULL
- [ ] Staging and import verification

## Retrieval and filtering

- [ ] SELECT *
- [ ] Selecting specific columns
- [ ] Projection vs filtering
- [ ] WHERE and comparison operators
- [ ] AND semantics
- [ ] OR semantics
- [ ] Choosing logical operators by requirement
- [ ] Operator precedence and parentheses
- [ ] IN with text and numbers
- [ ] NOT IN exclusion
- [ ] NOT IN and NULL

## Pattern matching

- [ ] LIKE and wildcards
- [ ] Starts and ends patterns
- [ ] Specific character positions
- [ ] Second-last and third-last positions
- [ ] Exact length with underscores
- [ ] Substring matching
- [ ] ASCII case sensitivity
- [ ] NOT LIKE
- [ ] SQL Server bracket patterns vs SQLite
- [ ] GLOB wildcards
- [ ] Character sets and negated sets
- [ ] LOWER and GLOB
- [ ] First/last character with SUBSTR
- [ ] Vowel endpoint matching
- [ ] Grouped OR solution
- [ ] Consonant endpoint matching
- [ ] Negation and non-letter edge cases
- [ ] ESCAPE literal wildcards

## Functions and aggregates

- [ ] Function arguments and results
- [ ] Built-in vs user-defined functions
- [ ] Aggregation meaning
- [ ] SUM
- [ ] COUNT(*) vs COUNT(column)
- [ ] AVG
- [ ] MIN
- [ ] MAX
- [ ] NULL and empty-input handling
- [ ] WHERE before aggregation
- [ ] Multiple aggregates and aliases

## Practical mastery

- [ ] Import synthetic CSV or run practice SQL
- [ ] Predict query outputs
- [ ] Validate row filters and edge cases
- [ ] Explain dialect-specific corrections
- [ ] Write queries independently

[Interactive checklist](Flashcards.html#mastery) · [Notes](Notes.md) · [Index](../README.md)


## Lecture 14 additions

- [ ] What is data granularity?
- [ ] One order has three item rows. What does COUNT(order_id) return?
- [ ] How do you count unique orders in an item-level table?
- [ ] Does COUNT(DISTINCT id) count NULL?
- [ ] Should DISTINCT always be used when counting?
- [ ] Can MIN and MAX operate on text?
- [ ] When do ISO date strings sort chronologically?
- [ ] Are SUM and AVG restricted to integers?
