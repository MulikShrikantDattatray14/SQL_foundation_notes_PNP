# Chapter 02 audit — 2026-11-30
Status: transcript reviewed; corrections and runtime tests pending.
Source: user library Pasted text(1).txt, 437 lines, lecture ending 59:15. All five Chapter-02 resources reopened. Major topics covered in sections 1–22: CHAR/VARCHAR, integers, decimal values, dates/timestamps, NULL, NOT NULL, UNIQUE, DEFAULT, CHECK, primary and foreign keys. Preserve SQLite adaptations, event versus ingestion time distinction, precision and Lecture 14 supplements. 27 numbered sections, six Mermaid diagrams, 90 flashcards, 80 checklist items. HTML arrays match Markdown apart from escaped comparison operators. Practice script statically inspected; execution and browser tests pending.

## Required corrections
- Replace illustrative Durgesh/Durgesh Yadav variants across Notes.md (13 occurrences), Practice.sql (3), Flashcards.html (2). Recalculate length (full approved name is 24 characters), padding, declared limits and substring examples; retain trailing-space learning objective and roll-number analogy. Do not falsify attribution.
- Verify classroom-specific CHAR/VARCHAR seating analogy and examples against transcript during corrections; maintain explicit distinction between classroom simplifications and technical corrections.
- Test strict schema, valid inserts, expected constraint failures, numerical supplements, diagram and interactive rendering. No source files modified or learner credits granted. Original visual lecture material not independently verified.

## Phase 5C correction record
Applied illustrative name changes to Notes.md, Practice.sql and Flashcards.html; exact post-write contents verified. Name length 24, CHAR(30) padding 6, SUBSTR(name,7,9) returns Shrikant plus space (SQLite length 9, SQL Server LEN 8). Restored lecture cinema analogy 20 seats/13 attendees/7 unused. Kept original 20-character teaching context separately. Interactive capacity 30, variable-length display shows occupied cells only. Four roll-number records retained. Flashcard/checklist arrays and original main branch unchanged. Runtime and browser tests pending. Commits: e85cc93362b5886c138b698873d511e760957793, f2feec96b98c17d111386a0f73095ecd1d44f0b9, 288618b936ad90a8c25301d380d390bf9cbacba4

Final arithmetic correction: Dattatray has 9 characters; full name 24, padding 6. JavaScript length and substring checked.
