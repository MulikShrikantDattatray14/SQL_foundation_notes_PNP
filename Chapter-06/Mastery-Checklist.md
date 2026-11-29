# Chapter 6 — Mastery checklist

Mark mastery only after explaining and practising independently.

## Built-in functions

- [ ] Functions and arguments
- [ ] CONCAT with separators
- [ ] SQLite concatenation operator
- [ ] CONCAT version and NULL handling
- [ ] SQL comments
- [ ] SUBSTR three arguments
- [ ] LIKE versus SUBSTR
- [ ] INSTR first occurrence
- [ ] CHARINDEX argument order

## Email extraction

- [ ] Create emails table
- [ ] Dynamic @ position
- [ ] Username extraction
- [ ] Minus one reasoning
- [ ] Domain extraction
- [ ] Plus one reasoning
- [ ] Optional SUBSTR length
- [ ] Extract both fields
- [ ] Basic malformed email checks

## Grouping fundamentals

- [ ] Why GROUP BY
- [ ] Customer purchase groups
- [ ] Result grain
- [ ] SUM with versus without grouping
- [ ] Customer-wise totals
- [ ] Product-wise totals
- [ ] Choose grouping keys
- [ ] Choose aggregate functions
- [ ] GROUP BY without aggregate

## Payment and monthly grouping

- [ ] COUNT(*) versus COUNT(order_id)
- [ ] Count distinct customers
- [ ] Payment-wise counts
- [ ] STRFTIME month extraction
- [ ] Year-month grouping
- [ ] Composite grouping keys
- [ ] ORDER BY aliases

## GROUP BY rules and practice

- [ ] Selected non-aggregate expressions
- [ ] SQLite bare-column behaviour
- [ ] Changing grouping grain
- [ ] Grouping keys absent from SELECT
- [ ] Grouping expression order
- [ ] Explicit result sorting
- [ ] Solve both email questions independently
- [ ] Solve grouping questions independently

[Interactive checklist](Flashcards.html#mastery) · [Notes](Notes.md) · [Index](../README.md)


## Lecture 14 additions

- [ ] What does CONCAT_WS mean?
- [ ] What is the first CONCAT_WS argument?
- [ ] What is CONCAT_WS('@','A','B','C')?
- [ ] How does SQLite CONCAT_WS handle NULL values after the separator?
- [ ] What SQLite version introduced CONCAT_WS?


## Advanced string manipulation supplement

- [ ] What does REPLACE do?
- [ ] Does REPLACE use regex?
- [ ] What if REPLACE search string is empty?
- [ ] Why keep phone numbers as TEXT?
- [ ] How count nonoverlapping substring occurrences?
- [ ] How many overlapping ana matches in banana?
- [ ] How count overlapping matches?
- [ ] What does LENGTH(TEXT) count?
- [ ] What does LENGTH(BLOB) count?
- [ ] Does default SQLite LOWER handle full Unicode case folding?
- [ ] What does GROUP_CONCAT do?
- [ ] Default GROUP_CONCAT separator?
- [ ] Does GROUP_CONCAT retain duplicates?
- [ ] Does GROUP_CONCAT skip empty strings?
- [ ] GROUP_CONCAT of all NULLs?
- [ ] Does outer ORDER BY order concatenated elements?
- [ ] SQLite ordered aggregate argument support version?
- [ ] SQLite STRING_AGG equivalent?
- [ ] How combine DISTINCT and custom separator?
- [ ] Why not replace commas after GROUP_CONCAT DISTINCT?
- [ ] How guarantee order on earlier window-capable SQLite?
- [ ] Does SQLite have core STRING_SPLIT?
- [ ] Why append sentinel delimiter?
- [ ] How preserve token order?
- [ ] How extract nth token?
- [ ] How extract last token?
- [ ] Does recursive delimiter splitting parse quoted CSV?
- [ ] How handle multi-character delimiter?
- [ ] How test ASCII digit character?
- [ ] How test contains digit?
- [ ] How validate unsigned digit string?
- [ ] LIKE literal percent pattern?
- [ ] Does core SQLite provide regex engine?
- [ ] How extract all digits while preserving zeros?
- [ ] How check palindrome without REVERSE?
- [ ] How check anagrams reliably?
- [ ] Why not compare DISTINCT characters for anagrams?
- [ ] How count users after tag explosion?
- [ ] How preserve original row if nth token absent?
- [ ] What does PRINTF('%05d',42) return?
- [ ] Is masking encryption?
- [ ] Is basic email separator validation complete validation?
- [ ] What must be defined before splitting?
- [ ] When use JSON_EACH?


## Supplement — JSON and semi-structured data

- [ ] Explain JSON storage and versions and edge cases.
- [ ] Write the JSON storage and versions practice query.
- [ ] Predict JSON storage and versions fixture output.
- [ ] Explain Paths and scalar extraction and edge cases.
- [ ] Write the Paths and scalar extraction practice query.
- [ ] Predict Paths and scalar extraction fixture output.
- [ ] Explain JSON operators and types and edge cases.
- [ ] Write the JSON operators and types practice query.
- [ ] Predict JSON operators and types fixture output.
- [ ] Explain Validation and safe extraction and edge cases.
- [ ] Write the Validation and safe extraction practice query.
- [ ] Predict Validation and safe extraction fixture output.
- [ ] Explain Numeric types and missingness and edge cases.
- [ ] Write the Numeric types and missingness practice query.
- [ ] Predict Numeric types and missingness fixture output.
- [ ] Explain Array lengths and membership and edge cases.
- [ ] Write the Array lengths and membership practice query.
- [ ] Predict Array lengths and membership fixture output.
- [ ] Explain JSON_EACH flattening and edge cases.
- [ ] Write the JSON_EACH flattening practice query.
- [ ] Predict JSON_EACH flattening fixture output.
- [ ] Explain Preserve parents with empty arrays and edge cases.
- [ ] Write the Preserve parents with empty arrays practice query.
- [ ] Predict Preserve parents with empty arrays fixture output.
- [ ] Explain Nested arrays and fanout and edge cases.
- [ ] Write the Nested arrays and fanout practice query.
- [ ] Predict Nested arrays and fanout fixture output.
- [ ] Explain JSON_TREE recursive traversal and edge cases.
- [ ] Write the JSON_TREE recursive traversal practice query.
- [ ] Predict JSON_TREE recursive traversal fixture output.
- [ ] Explain JSON construction and quoting and edge cases.
- [ ] Write the JSON construction and quoting practice query.
- [ ] Predict JSON construction and quoting fixture output.
- [ ] Explain JSON aggregation and round trip and edge cases.
- [ ] Write the JSON aggregation and round trip practice query.
- [ ] Predict JSON aggregation and round trip fixture output.
- [ ] Explain JSON modification and merge patch and edge cases.
- [ ] Write the JSON modification and merge patch practice query.
- [ ] Predict JSON modification and merge patch fixture output.
- [ ] Explain Practical event transformation and edge cases.
- [ ] Write the Practical event transformation practice query.
- [ ] Predict Practical event transformation fixture output.
- [ ] Explain Dialect portability and indexing and edge cases.
- [ ] Write the Dialect portability and indexing practice query.
- [ ] Predict Dialect portability and indexing fixture output.
