# Chapter 12 audit — 2026-11-30
Status: transcript reviewed; corrections and runtime verification pending.
Source: user library Pasted text(20261129-182420).txt, untimed Lecture 12. All five resources reopened. Sections 1–24 cover motivation, GROUP BY vs PARTITION BY, subcategory and country aggregates, monthly payment partitions, CTEs, brand sample, empty OVER, ordered peer-inclusive running totals, turnover, unique and duplicate IDs, subject ordering and partitioned accumulation. 24 numbered sections, 124 Markdown cards, 124 mastery items, 15 supplementary frame topics. HTML cards 124, topics 124; normalized differences 0, 0. No Mermaid diagrams detected. Static inspection only.

## Findings and release checks
- Replace one old illustrative name in Practice.sql and one in Flashcards.html consistently, preserving salary and department. No old-name match in remaining three resources.
- Original datasets and exact screens unavailable; distinguish reported country counts, brand counts and unclear subcategory totals from synthetic fixtures. Payment 1 January 2021 total 5930 and February 2835 reconstructed. Preserve corrections of spoken turnover 900 to 1000 and price cumulative 104/14 slips to 106/114/204 as appropriate.
- Price frequencies 3 once, 5 seventeen times, 6 three times, 8 once, 9 ten times yield peer totals 3,88,106,114,204. Marks initial total 420; duplicate addition total 515; final subject totals 85,100,275,120,95 sum 675. Verified by arithmetic, not execution.
- Preserve distinction between window order and presentation, default RANGE peer inclusion and explicit ROWS with stable tie-breaker; test GROUPS/EXCLUDE, rolling dates, NULL, filter placement and all supplemental SQL. Browser testing pending. No original learning resources or learner credits changed.

## Phase 5C correction record
Both old illustrative-name occurrences replaced in Practice.sql and Flashcards.html, preserving employee ID 7, department C and salary 20000. Exact post-write contents verified. Department C total 38000; peer cumulative price totals independently recalculated 3, 88, 106, 114, 204. Other three resources unchanged. SQL execution, original classroom dataset and browser verification remain pending. Commits: faaa02e526038c801eea031ded5ded10675a598c, fe741f5e0123a63bb126e43be61fc11617b914cf
