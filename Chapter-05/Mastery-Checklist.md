# Chapter 5 — Mastery checklist

Mark concepts only after explaining and practising independently.

## Data import

- [ ] Seven CSVs in one database
- [ ] SQL Server import workflow
- [ ] SQLite shell and DB Browser import
- [ ] Header handling
- [ ] Type inference, keys and nullable fields
- [ ] Verify imported schema and counts

## String cleaning

- [ ] TRIM boundaries
- [ ] Internal spaces and LTRIM/RTRIM
- [ ] TRIM in filtering
- [ ] UPPER and LOWER
- [ ] ASCII case behaviour
- [ ] Nested functions
- [ ] Aliases with and without AS

## Numerical functions and conversion

- [ ] FLOOR positive and negative
- [ ] FLOOR versus ROUND and CAST
- [ ] RAND versus RANDOM
- [ ] Random integer ranges
- [ ] CAST syntax and TYPEOF
- [ ] Numeric-to-text conversion
- [ ] Decimal truncation
- [ ] Invalid SQLite conversion
- [ ] Validate numeric strings
- [ ] Query transformations versus stored data

## NULL handling

- [ ] COALESCE first non-NULL
- [ ] All NULL arguments
- [ ] Zero and empty strings
- [ ] COALESCE per-row behaviour
- [ ] IFNULL vs SQL Server ISNULL
- [ ] IS NULL vs IFNULL
- [ ] NULLIF and empty-text standardisation

## Modulo and extraction

- [ ] Modulo remainder
- [ ] Even and odd IDs
- [ ] Substring plus even-ID exercise
- [ ] SUBSTR arguments and indexing
- [ ] Negative SUBSTR positions
- [ ] PATINDEX first pattern position
- [ ] Extract first digit character
- [ ] CHARINDEX and INSTR
- [ ] Literal search versus pattern search
- [ ] Subtract one to exclude first digit

## Interview practice

- [ ] Clean names before vowel filtering
- [ ] Trailing-digit removal with RTRIM
- [ ] Character-set argument semantics
- [ ] General first-digit scan
- [ ] Handle names without digits and NULL
- [ ] Internal digit business rule
- [ ] Compare synthetic expected results
- [ ] Explain and solve both exercises independently

[Interactive checklist](Flashcards.html#mastery) · [Notes](Notes.md) · [Index](../README.md)


## Lecture 14 additions

- [ ] How do you concatenate 1 and 2 then return an integer in SQLite?
- [ ] Does SQLite have a standard built-in REVERSE?
- [ ] What is REVERSE('Mulik Shrikant Dattatray') in SQL Server?


## Advanced NULL handling supplement

- [ ] What does UNKNOWN represent in SQLite predicates?
- [ ] TRUE AND UNKNOWN?
- [ ] FALSE AND UNKNOWN?
- [ ] TRUE OR UNKNOWN?
- [ ] FALSE OR UNKNOWN?
- [ ] NOT UNKNOWN?
- [ ] Which predicate results survive WHERE or HAVING?
- [ ] Does CHECK(x>0) alone reject NULL in SQLite?
- [ ] How do you test missingness?
- [ ] What is NULL=NULL?
- [ ] What is NULL IS NULL?
- [ ] How do you compare nullable attributes for changes in SQLite?
- [ ] Standard NULL-safe equality operator?
- [ ] What is 10+NULL?
- [ ] What is 'a'||NULL?
- [ ] Scalar MAX(10,NULL) versus aggregate MAX?
- [ ] Does CASE x WHEN NULL match missing x?
- [ ] What is 2 IN (1,NULL)?
- [ ] What is 1 IN (1,NULL)?
- [ ] What is 2 NOT IN (1,NULL)?
- [ ] Why use NOT EXISTS for nullable anti-join inputs?
- [ ] Does NOT EXISTS with equality automatically exclude NULL left keys?
- [ ] What does EXISTS(SELECT NULL) return?
- [ ] What is NULL NOT IN () in SQLite?
- [ ] Do ordinary equality joins match NULL keys?
- [ ] Risk of null-safe joins with multiple NULL keys?
- [ ] Which right column should a LEFT JOIN anti-join test?
- [ ] Does GROUP BY group NULL values together?
- [ ] Does DISTINCT eliminate repeated NULL values?
- [ ] Does SQLite UNIQUE ordinarily allow multiple NULLs?
- [ ] Default SQLite NULL order ASC?
- [ ] How count missing values?
- [ ] AVG(value) versus AVG(COALESCE(value,0))?
- [ ] SUM(COALESCE(x,0)) on empty input?
- [ ] COALESCE(SUM(x),0) on empty input?
- [ ] Why can SUM(a+b) differ from SUM(a)+SUM(b)?
- [ ] How calculate missing-value percentage?
- [ ] How avoid divide-by-zero in ratios?
- [ ] How choose first nonblank contact?
- [ ] Why not MAX(value) for forward fill?
