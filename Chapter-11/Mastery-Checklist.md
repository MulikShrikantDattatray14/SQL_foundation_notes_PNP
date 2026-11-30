# Chapter 11 — Mastery checklist

Mark a checkpoint only after explaining the answer and demonstrating the concept independently.

## Foundations

- [ ] What is a set operator?
- [ ] Why use set operators?
- [ ] How do JOINs differ from set operators?
- [ ] Can JOINs operate on query results?
- [ ] Do set operators require ON?
- [ ] Which four operators are taught?
- [ ] What is MINUS?
- [ ] Does SQLite use MINUS?

## Schema and data types

- [ ] Must SELECT branches have equal column counts?
- [ ] Must column names match?
- [ ] How are columns aligned?
- [ ] Which SELECT determines output names?
- [ ] Can first SELECT aliases rename output columns?
- [ ] Can NULL placeholders align missing columns?
- [ ] Are identical storage types mandatory in SQLite compounds?
- [ ] What does SQL Server require?
- [ ] Why can incompatible SQL Server values cause errors?
- [ ] Is an empty branch a universal type-check exemption?
- [ ] What matters besides compatible types?
- [ ] Why avoid SELECT * across changing schemas?
- [ ] What does CAST do?
- [ ] How to convert integer to text in SQLite?
- [ ] How to convert text to integer?
- [ ] How to inspect storage type?
- [ ] What does CAST('ABC' AS INTEGER) return in SQLite?
- [ ] Does CAST align different entity identities?

## Operators and duplicate behavior

- [ ] What does UNION return?
- [ ] What does UNION ALL return?
- [ ] What does INTERSECT return?
- [ ] What does EXCEPT return?
- [ ] Five plus four rows with exactly one duplicate: UNION count?
- [ ] Five plus four rows: UNION ALL count?
- [ ] Does UNION eliminate duplicates within a branch too?
- [ ] Does UNION delete original records?
- [ ] Does UNION compare only the first column?
- [ ] Two Mulik Shrikant Dattatray rows with different ages: UNION on name and age?
- [ ] Does projecting name alone change duplicate behavior?
- [ ] Does UNION enforce a composite primary key?
- [ ] Is UNION a universal business deduplication method?
- [ ] A=1,2,3,4 and B=2,3,4,5: INTERSECT?
- [ ] A=1,2,3 and B=1,2: EXCEPT?
- [ ] A=1,2,3 and B=1,3: EXCEPT?
- [ ] Is EXCEPT commutative?
- [ ] Does EXCEPT keep duplicate unmatched left rows?
- [ ] Does INTERSECT preserve duplicate multiplicity?
- [ ] Does SQLite support INTERSECT ALL or EXCEPT ALL?
- [ ] How do SQLite compounds compare NULLs for duplicate removal?
- [ ] Are integer 1 and text '1' equal for SQLite UNION?
- [ ] Are integer 1 and real 1.0 equal for SQLite UNION?
- [ ] Does UNION guarantee sorted output?
- [ ] Why is UNION ALL often cheaper?
- [ ] Should UNION ALL replace UNION for speed regardless of requirements?

## Classroom demonstrations

- [ ] Which two practice tables are used?
- [ ] What filters the classroom pet ID branch?
- [ ] What does LIKE 'B%' mean?
- [ ] What does LIKE '%B' mean?
- [ ] Which city filters owners?
- [ ] What if the first UNION ALL input is empty?
- [ ] What was the reported UNION name count?
- [ ] What was the reported UNION ALL name count?
- [ ] How many duplicate occurrences were eliminated?
- [ ] Can branches have different WHERE clauses?
- [ ] Can a branch use GROUP BY and HAVING?
- [ ] What does HAVING COUNT(name)>2 select?
- [ ] Why did SQL Server reject selecting kind and age while grouping only name?
- [ ] Why is SQLite bare-column grouping risky?
- [ ] What happens when zip_code aligns with age?
- [ ] Does renaming age to zip_code fix semantic mismatch?
- [ ] Why can repeated names survive three-column UNION?
- [ ] What if one INTERSECT branch is empty?
- [ ] Why might intersecting pet and owner tuples return nothing?
- [ ] How to debug an unexpectedly empty compound?

## Chaining and JOIN comparisons

- [ ] Can more than two SELECT queries be combined?
- [ ] How does SQLite group compound operators?
- [ ] What is SELECT 1 UNION SELECT 2 INTERSECT SELECT 2 in SQLite?
- [ ] How to make intended operator grouping explicit?
- [ ] Do all SQL dialects have identical compound precedence?
- [ ] Where to place global ORDER BY?
- [ ] How to limit one branch independently?
- [ ] Is UNION ALL equivalent to FULL OUTER JOIN?
- [ ] Is INTERSECT equivalent to INNER JOIN?
- [ ] Three matching rows on left, two on right: INNER JOIN count?
- [ ] Same duplicate inputs: INTERSECT on key count?

## Interview problem

- [ ] What is the final classroom question?
- [ ] What is the source grain?
- [ ] Which IDs are in the intended shipped set?
- [ ] Which shipped IDs also have delivered events?
- [ ] Which ID is the intended result?
- [ ] What is the simplest set-operator solution?
- [ ] Why project order_id rather than order_id,status?
- [ ] Do repeated shipped events duplicate EXCEPT output?
- [ ] Does status='Shipped' AND status&lt;>'Delivered' solve history-level absence?
- [ ] What is an anti-join alternative?
- [ ] What is the NULL danger with NOT IN?
- [ ] Does ever shipped and never delivered necessarily equal current status?
- [ ] Was the original order history fully consistent in the transcript?
- [ ] What is the set-operator problem-solving framework?

[Interactive checklist](Flashcards.html#mastery) · [Notes](Notes.md) · [Index](../README.md)
