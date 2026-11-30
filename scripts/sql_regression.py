#!/usr/bin/env python3
"""Execute every active statement in each checked-out chapter Practice.sql.

Each chapter has an isolated in-memory database. Commented negative/optional
examples are not activated. A failure in one chapter does not hide other
chapters' results. This is an execution regression, not a proof of every
query's business correctness or browser behavior.
"""
import argparse
import hashlib
import json
import re
try:
    import pysqlite3 as sqlite3
except ImportError:
    import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
COMMENT_ONLY = re.compile(r"(?:\s+|--[^\n]*(?:\n|$)|/\*[\s\S]*?\*/)*\Z")

def statements(source):
    start = 0
    for i, char in enumerate(source):
        if char == ";" and sqlite3.complete_statement(source[start:i + 1]):
            sql = source[start:i + 1]
            if not COMMENT_ONLY.fullmatch(sql.rstrip(";")):
                yield source.count("\n", 0, start) + 1, sql
            start = i + 1
    if not COMMENT_ONLY.fullmatch(source[start:]):
        raise ValueError("Incomplete or unterminated SQL at line " +
                         str(source.count("\n", 0, start) + 1))

def run(path):
    raw = path.read_bytes()
    report = {
        "file": str(path.relative_to(ROOT)),
        "sha256": hashlib.sha256(raw).hexdigest(),
        "git_blob_sha1": hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest(),
        "executed": 0, "result_queries": 0, "errors": [], "status": "pass"
    }
    db = sqlite3.connect(":memory:", isolation_level=None)
    try:
        for line, sql in statements(raw.decode("utf-8-sig")):
            try:
                cursor = db.execute(sql)
                if cursor.description is not None:
                    cursor.fetchall()
                    report["result_queries"] += 1
                report["executed"] += 1
            except sqlite3.Error as exc:
                report["errors"].append({"line": line, "error": str(exc), "sql": sql.strip()[:500]})
                break
    except (ValueError, UnicodeError) as exc:
        report["errors"].append({"error": str(exc)})
    finally:
        db.close()
    if report["errors"] or report["executed"] == 0:
        report["status"] = "fail"
    return report

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--json", type=Path, help="Optional machine-readable report")
    args = parser.parse_args()
    if sqlite3.sqlite_version_info < (3, 46, 0):
        print("SQLite 3.46+ required; found", sqlite3.sqlite_version, file=sys.stderr)
        return 2
    reports = []
    for n in range(1, 17):
        path = ROOT / f"Chapter-{n:02d}" / "Practice.sql"
        if not path.is_file():
            row = {"file": str(path.relative_to(ROOT)), "executed": 0, "result_queries": 0,
                   "status": "fail", "errors": [{"error": "Missing file"}]}
        else:
            row = run(path)
        reports.append(row)
        print(f"{row['file']}: {row['status'].upper()} ({row['executed']} statements)")
        for error in row["errors"]:
            print(" ", json.dumps(error, ensure_ascii=False))
    passed = sum(r["status"] == "pass" for r in reports)
    result = {"sqlite_version": sqlite3.sqlite_version, "chapters": reports,
              "passed": passed, "total": len(reports)}
    if args.json:
        args.json.parent.mkdir(parents=True, exist_ok=True)
        args.json.write_text(json.dumps(result, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"SQLite {sqlite3.sqlite_version}: {passed}/{len(reports)} chapters passed")
    return 0 if passed == len(reports) else 1

if __name__ == "__main__":
    raise SystemExit(main())
