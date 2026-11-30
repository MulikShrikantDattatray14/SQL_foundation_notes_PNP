# Chapter 01 audit — 2026-11-30
Status: classroom transcript reviewed; corrections and runtime tests pending.
Source: user library Pasted text.txt (2026-11-29, lecture 00:00–46:32), 336 lines. Compared with Chapter-01 Notes.md, Practice.sql, Flashcards.md, Flashcards.html, Mastery-Checklist.md on website-development.
## Coverage
- 00:00–13:30: Swiggy data, 50% decline and five investigative factors, database, relational tables, redundancy: sections 1–6.
- 13:30–17:17: SQL communication and structured syntax: section 7.
- 17:17–22:18: retrieval, filtering, grouping, aggregation, sorting, calculations: section 8.
- 22:18–29:52: Data City, server/client distinction, classroom analogy: sections 9–11.
- 29:52–44:06: create/select database, duplicate names, identifiers, semicolons: sections 11–12.
- 44:06–46:32: create table, introduction to types and constraints, dot in identifiers: sections 12–13.
All six transcript sections represented. 17 numbered note sections, 10 Mermaid blocks; all 26 Markdown flashcard pairs and 24 Markdown checklist topics exactly match HTML arrays. Interactive WHERE/ORDER BY demonstration explicitly simulated. Practice script and displayed arithmetic reviewed statically, not executed.
## Findings
1. Restore lecture's 1000-row name filter returning five matching rows (20:03–20:45), using approved illustrative full name Mulik Shrikant Dattatray; label hypothetical count, do not alter five-row practice dataset to pretend it is original.
2. Restore SSMS New Query, selected statement Execute and refresh database list workflow (34:30–36:57, 43:14–43:32); label SQL Server only. SQLite adaptations already present.
3. Preserve classroom database identifier examples data_city_people, unquoted spaces and quoted spaced/dotted names in SQL Server context, alongside existing SQLite table examples.
4. Clarify section 5 uses dept while section 8 practical uses department, or consistently name the column in the illustration.
5. Browser rendering, diagram rendering, interactive HTML and SQLite execution tests outstanding. Original video/screenshots and full original rich chat rendering not independently verified. No claim of zero-loss migration.
Preserve existing useful corrections on relational terminology, file analysis, licensing, duplicate-name deletion and dialect differences. No historical mastery or solve credits. No original learning source changed in this audit.

## Phase 5C correction record
Findings 1–4 applied to Notes.md on website-development; exact post-write content verified. All 17 numbered sections and 10 Mermaid blocks retained. Practice fixture, flashcards and checklist unchanged; hypothetical filtering example clearly separated, SQL Server workflow and identifier syntax labelled, department header aligned. Runtime/browser tests and original visual verification remain open. Notes commit: f3e29e626f97233a889d1f2d730a6a859b929ec5

## Phase 5D — runtime verification
Executed all 15 statements transcribed from the fetched Practice.sql in fresh Python sqlite3 in-memory SQLite 3.46.1, preserving SQL statements (whitespace condensed, comments omitted). 15/15 completed without errors. Employee count 5, total 30000, average 6000, min 4000, max 8000; department totals HR 11000, IT 15000, Sales 4000; counts 2,2,1 and averages 5500,7500,4000. IT IDs 102,103; salary >5000 IDs 102,103,104; ascending IDs 105,101,104,102,103; descending reverse; annual salary 60000,84000,96000,72000,48000. Schema and table introspection passed.
Browser investigation: all ten Mermaid sources contain labels; shared portal/chapter.js renders Mermaid with default HTML labels, then sanitizes generated SVG with foreignObject explicitly forbidden. This is a likely cause of blank labels shown by user (not reproduced in a controlled browser). Potential safe fix: initialize flowchart with htmlLabels:false, retain SVG sanitization, verify actual visible text across all diagrams and light/dark modes; do not remove sanitization. Container Chromium available but CDN DNS resolution failed; no live browser verification claimed. Practice tab still displays SQL rather than executing it. Keep diagram defect and full responsive UI overhaul on agreed final re-audit roadmap. Chapter 01 SQL execution passed; browser acceptance remains open. No learning content or mastery changed.
