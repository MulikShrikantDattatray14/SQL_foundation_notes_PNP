# Chapter 08 audit — 2026-11-30
Status: transcript reviewed; corrections and runtime checks pending.
Source: user library Pasted text(9).txt, full untimed Lecture 8 transcript. All five repository resources reopened. Sections 1–25 cover implicit/explicit joins, aliases, unique-key and duplicate-key joins, outer-to-inner filters, UNION distinction, three-table query and anti-join. Exact S/T inputs match transcript; counts 13,15,15,17 and cross 80 verified by frequency arithmetic, not SQL execution. Unique-key counts 5,6,8,9 also consistent with final spoken example. 25 sections, two Mermaid diagrams, 147 flashcards, 112 checklist items. HTML versus Markdown card differences after entity normalization: 0; checklist differences: 0.

## Findings and release checks
- Replace two illustrative old-name occurrences in Practice.sql, preserving keys and name-field split. Verify outputs and interactive fixtures.
- Preserve corrections of initial classroom count 12 to 13, one-to-one assumption in 12/5/3 full join example, JOIN performance caveat, duplicate-preserving UNION ALL and actual output grain. Classroom anti-join count 78 differs from lecture 7's two; original dataset and screens unavailable, so neither independently reproducible.
- Test SQLite 3.39+ native RIGHT/FULL versus emulation, duplicate and NULL cases, supplementary fanout and query-plan examples, and browser playground. Query plans vary by engine/version. No original resources or learner credits modified.

## Phase 5C correction record
Replaced both illustrative old-name occurrences in Practice.sql. Student ID 2 full name Mulik Shrikant Dattatray; customer ID 2 first_name Mulik Shrikant, last_name Dattatray. Keys, subjects, orders and all other fixture values retained. Exact post-write content verified. Duplicate-key cardinalities recomputed by JS equality matching: 13, 15, 15, 17, 80 (inner, left, right, full, cross). Not actual SQLite execution. Other four learning resources unchanged. Original classroom anti-join dataset and browser/runtime tests remain pending. Practice commit: 436f4de742daa8a09e3dd0e5811e3a98f3eae7a9
