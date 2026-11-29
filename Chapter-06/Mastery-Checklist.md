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
