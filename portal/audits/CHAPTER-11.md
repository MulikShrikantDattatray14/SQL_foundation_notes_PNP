# Chapter 11 audit — 2026-11-30
Status: transcript reviewed; corrections and runtime verification pending.
Source: user library Pasted text(20261129-181441).txt, untimed Lecture 11. All five resources reopened. Sections 1–26 cover purpose, positional alignment, types, output names, CAST, four set operators, duplicates, pet/owner examples, grouping, chained operations, empty intersections and shipped-not-delivered question. 26 numbered sections, one Mermaid diagram, 97 Markdown cards and 97 checklist entries. HTML cards 97, topics 97; normalized differences 0, 0. Static inspection only.

## Findings and release checks
- Replace illustrative old-name occurrences in Notes.md (5), Practice.sql (5), Flashcards.md (1), Flashcards.html (5), Mastery-Checklist.md (1); preserve identical versus differing tuples, duplicates and classification behavior, attribution unchanged.
- Preserve explicit reconstruction of inconsistent shipment history: shipped IDs 1,2,5; delivered IDs 1,2,3,4; result 5. Original initial five-row story alone would return 1,2,5. Preserve both source ambiguity and reconstruction label. Interview attribution unverified.
- Preserve correction of EXCEPT example A={1,2,3}, B={1,3} to result 2 rather than spoken 4; clarify B% versus %B, mixed SQLite storage types, SQL Server conversion caveats, whole-tuple comparison and operator precedence. Classroom 54 versus 110 counts are reported only; synthetic names distinct count 5 and appended count 9 verified by inspection.
- Original pets/owners datasets, screens and interview source unavailable. Test NULL/type comparisons, duplicates, compound ordering, EXCEPT vs anti-join equivalence with non-NULL IDs, and browser playground. No original resources or learner credits changed.
