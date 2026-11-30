# Phase 6A — SQL problem-solving integration architecture (2026-11-30)

## Source of truth and catalog
SQL-Problem-Solving remains authoritative. portal/data/sql-question-catalog.json is a metadata-only snapshot derived from the four exact source blobs recorded in its sourceBlobs object. 333 register entries reconcile to 332 indexed exercises and one conceptual resource (BC-00-001). All 205 PNP IDs (P001–P100, A001–A100, X001–X005), 101 Bosscoder and 26 PNP Easy archive records are retained. Six direct aliases resolve to existing canonical IDs; 326 canonical candidates, 16 topics, Easy 125 / Medium 137 / Hard 49 / Expert 15. This is not exhaustive semantic uniqueness or evidence of solved status. Folder presence is register-reported, not independently fetched for every folder in this phase. Source URLs retain their original branch references; blob provenance refers to index/register/inventory/audit, not every individual prompt.

## Phase 6B — Catalog and navigation
Add a relative-path practice landing and question detail route using canonical IDs, alias redirect, title/topic/provider/difficulty filters, source links, empty/error states and keyboard accessibility. Show source counts separately from canonical practice counts. Retain original provider labels, including archive category and Expert. Historical status is display provenance only; never convert it into a personal solve. Do not publish full paid-course prompts or solutions without permission. Link existing sources, clearly distinguish independently authored practice fixtures.

## Phase 6C — Practice content and execution
For each canonical ID, review exact source before creating licensed or original practice material. Store schema, setup, dialect, starter query, expected rows, ordering/tie/NULL policy, test fixtures, hints and solution provenance separately from catalog metadata. Missing data or official answer remains explicitly unavailable. SQLite WASM in isolated worker, fresh database per run, time/row limits and reset; no access to user credentials, other questions' databases or network in SQL execution. Dialect-specific examples are not silently converted; label compatibility and adaptations. Distinguish run success, sample pass, full fixture pass and manual review. No solve credit from catalog import. Do not use public client-side tests as secret tests.

## Phase 6D — Personal progress
Canonical ID is the only key for per-user problem status; aliases resolve before reading/writing. Use authenticated Google UID under users/{uid}; validate allowed IDs and record schema, enforce owner-only rules. Attempt history separate from aggregate status; preserve original query and test evidence, avoid storing full datasets or credentials. Status and revision scheduling derived from explicit learner action, not historical source badges. Signed-out or unavailable cloud state must be distinguishable from zero solves. Firebase setup and real account tests remain pending.

## Acceptance gates
- Catalog ID and source coverage, six aliases, matching folder topic/difficulty, all 205 PNP IDs checked programmatically; no source records lost.
- Catalog commit 427f63dc96af136b07722c6c5177453b9fac9e3f; exact post-write text verified.
- UI integration, actual question content/fixture verification, executable engine, persistence and browser tests pending. No claim 326 executable questions yet.
- Retain main branch and original problem bank unchanged. Premium visual overhaul remains later.
