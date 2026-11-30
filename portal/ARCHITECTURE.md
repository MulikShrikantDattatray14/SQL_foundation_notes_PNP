# Website implementation architecture

Phase 1 — 2026-11-30. Development branch: website-development. Main and original learning material remain unchanged.

## Scope and source ownership
The approved layout and learning requirements in DESIGN-SPEC.md remain authoritative. The 16 Chapter-* directories are the source of truth for SQL foundational notes, practice scripts, datasets, flashcards, and mastery checklists. SQL-Problem-Solving owns its 332 source records and 326 working canonical candidates, including six aliases; do not copy or credit solves during integration. Data-Engineering-Mastry and Data-Engineering-Mastry-Journey remain archival/reference sources. Python and problem solving are later phases. Compare original chat notes before claiming completeness.

## Application structure
- index.html: subject/chapter landing and search (existing)
- chapter.html: chapter reader, tabs and navigation (planned)
- portal/catalog.js: existing stable chapter IDs and source paths
- portal/style.css: existing shared theme, to be extended for independent sidebars and focus mode
- portal/home.js: existing landing controller
- portal/chapter.js: planned reader and interaction controller
- portal/auth.js, portal/firebase-config.js: planned Google-only Firebase authentication and public web configuration
- portal/progress.js: planned user-specific persistence adapter
- firestore.rules: planned deny-by-default owner isolation
- tests/: planned link, content, UI and rules checks

Keep static assets on relative paths for GitHub Pages. Render source markdown safely; do not execute arbitrary HTML/scripts from notes. Keep SQL examples and outputs vertically stacked. Execute SQL only in isolated browser SQLite WASM sessions, label simulations explicitly. Never publish credentials, service-account keys or tokens.

## Identity and data
Google sign-in is the only initial provider. No password, phone, anonymous or alternative sign-in. Require authenticated UID for personal persistence. Cloud records under users/{uid}: chapter progress, flashcard reviews, mastery, bookmarks, notes and problem attempts, each keyed by stable source identifier. Content migration is not mastery. Local browser preferences may store theme/sidebar state; do not silently merge historical learning data into new accounts. Provide explicit account deletion with reauthentication and verified deletion of nested data. Test cross-user access denial and account deletion before release. Firebase web config, authorized deployment domain, Google provider setup and real account tests are outstanding; do not claim authentication works before verification.

## Release gates
1. Inventory and architecture (this document).
2. Responsive layout and accessible independent sidebars/focus mode.
3. Google-only auth and tested security rules.
4. Chapter reader and zero-loss audit for each of 16 chapters, including corrected illustrative-name examples and dependent outputs.
5. Subsequent problem-solving and Python integration; preserve aliases and original sources.
6. Real browser testing, content audit, deployment verification.

No production deployment or main-branch modification in this phase. Existing homepage links point to a missing chapter.html; fix during reader implementation. The existing approved spec does not itself establish a deployed site or working authentication.
