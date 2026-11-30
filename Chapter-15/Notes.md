# Chapter 15 — Advanced Date and Time Functions
Supplementary interview preparation · SQLite. Synthetic examples. Reference: https://sqlite.org/lang_datefunc.html.

## 1. Storage and conversion
SQLite has no dedicated date storage class. Use consistent ISO TEXT, Unix seconds INTEGER, or Julian day REAL. DATE, TIME, DATETIME return text; JULIANDAY returns real; UNIXEPOCH (SQLite 3.38+) normally returns integer seconds. Explicit 'unixepoch' modifier interprets numeric seconds; avoid 'auto' for ambiguous early-1970 values. CAST AS DATE is not a date parser.
## 2. Extraction and formatting
STRFTIME('%Y','2026-11-30') -> '2026'; %m month, %d day, %H hour, %M minute, %S second, %w Sunday=0, %j day of year. %Y-%m preserves year. STRFTIME returns text; cast for arithmetic. %G/%V ISO week-year/week require SQLite 3.46+; %W is Monday-based week 00–53, not ISO week.
## 3. Current date and time
DATE('now'), DATETIME('now'), CURRENT_TIMESTAMP use UTC. 'localtime' uses host timezone, not a user-specific zone. UTC+05:30 conversion with '+330 minutes' is appropriate for fixed IST offsets, not arbitrary DST zones. Store normalized UTC and convert explicitly for reporting.
## 4. Arithmetic
DATE(d,'+7 days'), DATE(d,'-1 month'), DATETIME(ts,'+2 hours'). Modifiers apply left to right. Month-end ambiguity: DATE('2024-01-31','+1 month') -> 2024-03-02 (default ceiling); with 'floor' -> 2024-02-29 on SQLite 3.46+. For monthly reporting use first-of-month anchors. Avoid fixed 30-day months.
## 5. Differences
JULIANDAY(end)-JULIANDAY(start) gives fractional elapsed days. UNIXEPOCH(end)-UNIXEPOCH(start) gives integer elapsed seconds at second precision. Divide by 3600.0 for hours. DATE first if counting calendar date boundaries in intended timezone. TIMEDIFF(end,start), SQLite 3.43+, yields human-readable calendar interval, not numeric duration. End before start yields negative duration.
## 6. Calendar boundaries
DATE(d,'start of month') first day; DATE(d,'start of month','+1 month','-1 day') last day; DATE(d,'start of year') first day of year. Week Monday: DATE(d,'-'||((CAST(STRFTIME('%w',d) AS INTEGER)+6)%7)||' days'). Quarter: DATE(d,'start of year','+'||(3*((CAST(STRFTIME('%m',d) AS INTEGER)-1)/3))||' months'). Integer division here intentional.
## 7. Half-open date filters
Use order_ts >= '2026-11-01' AND order_ts < '2026-12-01' on consistent ISO timestamps. BETWEEN inclusive may omit final-day times if endpoint is midnight. Convert bounds to the same timezone and representation. For overlapping nonempty, valid intervals [start,end): a.start < b.end AND b.start < a.end; touching endpoints do not overlap. Require each start < end and non-NULL bounds before applying the overlap predicate.
## 8. Date spine
WITH RECURSIVE calendar(d) AS (
 SELECT DATE('2026-01-01')
 UNION ALL SELECT DATE(d,'+1 day') FROM calendar WHERE d<'2026-01-07'
) SELECT d FROM calendar;
For dynamic bounds guard NULL and reversed range in anchor. Recursive step must advance and terminate. Month spine use first-of-month anchors and '+1 month'.
## 9. Fill missing dates
Aggregate transactions to daily grain first, LEFT JOIN calendar to totals, COALESCE missing totals to 0 only if absence means zero. Preserve missing/unknown distinction when necessary. COUNT(*) after LEFT JOIN counts calendar rows; COUNT(right_id) counts matches.
## 10. Rolling date periods
On a complete daily spine, ROWS BETWEEN 6 PRECEDING AND CURRENT ROW covers seven calendar days; without spine it covers seven observed rows. For sparse data, RANGE BETWEEN 6 PRECEDING AND CURRENT ROW ordered by JULIANDAY(day) covers seven inclusive calendar date labels. Numeric RANGE offset requires one ordering expression. Aggregate to daily grain first. AVG on zero-filled calendar includes inactive days; AVG on sparse dates does not. Filter report dates after computing history.
## 11. Month-over-month and year-over-year
Aggregate to one row per month. Use LAG for complete monthly series; on sparse series join previous month via DATE(month,'-1 month') and prior year via '-1 year'. Growth = 100.0*(current-prev)/NULLIF(prev,0). NULL baseline and zero baseline undefined. Do not compare incomplete months without a defined cutoff.
## 12. Interview: daily active users
SELECT DATE(event_ts) AS day,COUNT(DISTINCT user_id) AS dau FROM events GROUP BY DATE(event_ts); Grain is user-day; repeated events count once. Normalize timestamps to reporting timezone before extracting day. NULL user IDs excluded.
## 13. Interview: repeat purchase interval
LEAD(order_ts) OVER(PARTITION BY customer_id ORDER BY order_ts,order_id), then JULIANDAY(next)-JULIANDAY(current). Last purchase NULL; ties resolved with stable ID. Use date-only difference if business wants calendar days.
## 14. Interview: day-1 retention
Deduplicate user-day activity, find first day per user, LEFT JOIN activity on first day +1 day. Count retained users / cohort size. Exclude cohorts whose follow-up day is not fully observed; absence of a recorded event is only meaningful with complete coverage.
## 15. Interview: missing calendar dates
Generate date spine for reporting bounds, LEFT JOIN daily aggregate, filter missing right-hand key; or NOT EXISTS. Distinguish no rows from NULL metric. See Practice.sql for Jan 2,4,6 missing in a seven-day example.
## 16. Interview: rolling active users
For each calendar date count DISTINCT user_id from events whose date is between day-6 and day inclusive. Do not sum daily distinct users. SQLite does not support COUNT(DISTINCT) OVER. Use range join or correlated subquery. Include full prior lookback. In the synthetic fixture, assume source coverage starts on Jan 1 and continues through Jan 7 inclusive; early rolling dates are partial-history windows, while Jan 7 has a full seven-day lookback.
## 17. Interview: calendar age and completed months
Year difference minus 1 if current month-day precedes birth month-day gives completed years under a March-1 leap-day convention. Define leap-day policy explicitly. For completed months, 12*(year difference)+month difference minus 1 if end day < start day for a day-of-month convention; month-end policies can differ. Do not use elapsed days/365 for exact age. Practice.sql adds a completed-month boundary fixture using this day-of-month convention, including Jan 31 to Feb 29 = 0, Jan 31 to Mar 31 = 2, same date = 0, and reversed or missing dates = NULL. This convention deliberately differs from month-end clamping.
## 18. Timezone and timestamp pitfalls
SQLite supports numeric offsets on input, normalizes to UTC; it has no built-in IANA named-zone rules. Host 'localtime' depends on environment. Never label a fixed offset as DST-aware. Unix milliseconds must be divided by 1000.0 before 'unixepoch'; subsecond output needs version-specific modifiers. Invalid formats may yield NULL, and some impossible dates can normalize, so validate input separately.
## 19. Dialect mapping
SQL Server DATEADD/DATEDIFF, PostgreSQL interval/date_trunc/EXTRACT, BigQuery DATE_ADD/DATE_DIFF/DATE_TRUNC, SQLite modifiers/STRFTIME/JULIANDAY. DATEDIFF may count boundaries rather than elapsed duration; never translate blindly.
## 20. Practice and readiness
Practice.sql includes synthetic daily sales, events, orders and monthly totals. Predict outputs, run in a fresh database, explain grain, date boundaries, ties, missing rows, NULLs and timezones. Chapter 16 will combine these with gaps and islands, sessions and cohorts.

[Practice](Practice.sql) · [Flashcards](Flashcards.md) · [Interactive](Flashcards.html) · [Checklist](Mastery-Checklist.md)