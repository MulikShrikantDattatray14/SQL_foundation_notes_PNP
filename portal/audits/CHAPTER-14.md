# Chapter 14 audit — 2026-11-30
Status: supplementary content reviewed; runtime and original lecture consolidation verification pending.
All five Chapter-14 resources reopened. Notes explicitly identify this as supplemental interview preparation, not original PNP Lecture 14. Original Lecture 14 consolidation into earlier chapters is a repository claim not independently verified in this audit; do not count this as transcript parity. 25 numbered sections, eight specialized functions, six numbered interview problems, twelve independent exercises, zero Mermaid blocks. HTML cards 70, topics 70; Markdown 70, 70; normalized differences 0, 0. No old illustrative-name matches.

## Findings and release checks
- Static review supports monthly revenue LAG/LEAD, default versus full-frame LAST_VALUE, NTH_VALUE, NTILE sizes 3,3,2,2, PERCENT_RANK and CUME_DIST tie examples, growth percentages, discrete p80=80000, previous non-NULL sequence NULL,100,100,100,300. All fixtures synthetic. Verify via SQLite execution.
- Practice.sql comments combine interview 4 and 5 under interview 4, then label interview 6 as interview 5. Align comments with notes; SQL examples are present. Independent exercises are prompts, not necessarily dedicated executable solutions; preserve distinction.
- Test zero and NULL baselines, missing periods, timestamp ties, partition boundaries, frame semantics, bucket sizes and distribution edge cases, browser controls. Confirm original Lecture 14 source and cross-chapter mapping independently before claiming all PNP lectures covered. No original resources or learner credits changed.

## Phase 5C correction record
Aligned six numbered interview comments in Practice.sql with Notes.md; SQL statements unchanged. Exact post-write content verified. Static fixture checks: monthly growth [null,20,-25,66.67,20,-11.11], PERCENT_RANK [0,0.25,0.25,0.75,1], CUME_DIST [0.2,0.6,0.6,0.8,1], nearest-rank p80 80000. All other learning resources unchanged. This remains supplemental content; original PNP Lecture 14 cross-chapter consolidation not independently verified. SQL/browser testing pending. Practice commit: 67441677b155103431580454755f6fa5ad824c3e
