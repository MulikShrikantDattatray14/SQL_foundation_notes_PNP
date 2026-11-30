# Chapter 03 audit — 2026-11-30
Status: transcript reviewed; corrections and runtime tests pending.
Source: user library Pasted text(3).txt, full untimed Lecture 3 transcript. All five Chapter-03 resources reopened. Sections 1–3 cover database setup, unconstrained table, SELECT and statement separation; 4–9 cover both INSERT methods, column ordering, repeated inserts, NULL and multi-row insertion; 10–16 cover employee constraints, arity errors, SQL Server VARCHAR truncation and DEFAULT; 17–19 cover parent/child foreign keys and invalid employee ID 106. Sections 20–23 consolidate practice and revision. Advanced DML/DDL/transactions supplement is separate from classroom scope.
23 numbered sections, 3 Mermaid blocks, 95 flashcard pairs and 84 checklist items. Parsed HTML cards and grouped topics match Markdown exactly after HTML entity decoding. Practice.sql statically reviewed, not executed.

## Corrections and release checks
- Replace illustrative Durgesh name consistently in notes (9 occurrences), SQL (2), and HTML (2); update diagram, outputs and simulation. Full approved name is 23 characters, exceeding original SQL Server VARCHAR(20); explicitly distinguish original declaration from revised example (e.g. VARCHAR(30) or SQLite TEXT). Preserve original teaching point.
- Explain classroom sequence of three repeated rows plus other inserts versus consolidated script's two duplicates and three additional rows; independent examples are not one continuous script. Keep expected counts tied to execution sequence.
- Preserve correction that omitted SQL Server VARCHAR declaration length is generally 1, not zero; SQLite does not enforce declared VARCHAR length. Preserve explicit-column insertion guidance, dynamic typing caveat and DEFAULT/NULL distinction.
- Test main script and advanced supplements, expected failure statements independently, diagrams and interactive mapping/duplicate simulation. Original classroom visuals and exact onscreen SQL unavailable from transcript; no zero-loss claim.
No source material or learner progress changed. Only this audit report added.
