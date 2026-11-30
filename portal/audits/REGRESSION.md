# Consolidated SQL regression gate — 2026-11-30

**Status: runner implemented and smoke-tested; exact repository execution pending verification. Not a release pass.**

## Scope
All 16 current chapter Practice.sql blobs fetched directly from website-development. Earlier chapter-level audits are historical reviews; manual transcriptions and selected tests are not exact-file evidence. Do not infer full execution or expected-output correctness from them. Treat every chapter as unverified at this consolidated gate until a run artifact or local exact-file report demonstrates success.

| Chapter | Current Git blob SHA-1 | Exact-file regression |
|---|---|---|
| 01 | `e56fa10a0ccb3225ae3df727f383cc7b33c42879` | Pending |
| 02 | `bfbf9c13415bc5ad9d1ff1b1868584542713c1b6` | Pending |
| 03 | `b98c33fe27cdcff853441ef865389da786c18d56` | Pending |
| 04 | `61bd4b8f9dbe4fc8c4d8a525daee029f04802a48` | Pending |
| 05 | `41676005451de1932e20bbe72ee5620897c43216` | Pending |
| 06 | `a93df11d8d00f586bacc04671385d88c280ee456` | Pending |
| 07 | `98610299f81b362b7b8ad59e760fb704c618823f` | Pending |
| 08 | `343991a076abbf65cb1852636373d3dad447d84d` | Pending |
| 09 | `b93e60a651d3f75f73995403b5d7bd4e8f14627f` | Pending |
| 10 | `d564b313373d1b70f98be2145d5fb7e604201ef8` | Pending |
| 11 | `91a74f369c18460ecc1ebdd9e4e4f42aa615b603` | Pending |
| 12 | `515f5b85be23ab4bd44d78373f1330520d61a9b0` | Pending |
| 13 | `eb1626a09da1ff09a920b15086433d578409ca7b` | Pending |
| 14 | `b1353b0836c05fd6a0350fbfccc5e62361cb9280` | Pending |
| 15 | `ff14fac242488a2fd0a0d92373f4ae45ddbc9305` | Pending |
| 16 | `95e11c9b76b0c12acd69c056aa80a1dd19e4298b` | Pending |

## Implementation
- scripts/sql_regression.py: commit fff3b462649e774b450d2a59a60d19701132e479; blob 07303417844692b3ba64301aae4760d309393206.
- .github/workflows/sql-regression.yml: commit 6efabd2e1562c1e59d6eeea614a7519600cbfffb. Read-only contents permission, triggers on relevant branch pushes; JSON report artifact.
- Both files fetched after writing and compared exactly.
- Local runner copy verified against the Git blob hash above. SQLite 3.46.1 synthetic smoke test: 16/16 isolated scripts with comments, quoted semicolons, trigger bodies, savepoints and rollback passed; 8 statements and 1 result query per script. Negative run correctly failed three synthetic chapters for invalid SQL, incomplete SQL and missing file, leaving 13 passing. These are tests of the runner, NOT tests of the 16 chapter scripts.
- Direct git ls-remote from local runtime failed DNS resolution. GitHub combined commit statuses returned an empty array; public Actions API could not be accessed. No CI result or run artifact confirmed. No actual exact-file repository execution claimed.

## Reproduction
From a fresh checkout of website-development with Python linked against SQLite >=3.46:
```sh
python scripts/sql_regression.py --json reports/sql-regression.json
```
Exit 0 means all active statements completed. The runner uses a new database per chapter, stops a chapter at its first SQL error, continues other chapters, and records exact source hashes, counts and errors. The workflow's artifact retains this report. Compare each reported git_blob_sha1 with the manifest above (or record newer reviewed hashes when sources change).

## Remaining acceptance criteria
- Obtain and inspect a real 16-chapter regression report; correct defects and rerun if needed.
- Assert representative documented output values and edge cases, not just absence of SQL exceptions. The current runner does not assert result values.
- Separately run commented negative/version-dependent examples where appropriate. Original PNP Lecture 14 consolidation, source dataset limitations, browser rendering and premium UI checks remain open.
- No changes to chapter learning files, original main branch or learner credits in this step.

## GitHub Actions execution confirmation — 2026-11-30
User-provided Actions screenshot confirms workflow #4, commit ff93917fcd8c210813d8af04408df077e46c61db, succeeded in 17 seconds. Initial run failed version guard (SQLite 3.45.1); subsequent workflow syntax failure corrected by quoting pip command and moving driver selection into Python runner. Successful workflow establishes execution gate passed for all 16 scripts under runner exit-code contract. Individual statement counts, actual engine version, source hashes in report and expected-output assertions have not been independently inspected; artifact verification remains pending. Pages deployment also shows success in screenshot. This supersedes the pending execution status above, not the outstanding output/browser verification requirements.
