# Chapter 16 — Advanced SQL Interview Patterns

Supplementary SQLite coding preparation. Synthetic fixtures; see Practice.sql for complete setup. Earlier chapters remain the primary locations for function syntax. Define grain, ordering, ties, NULLs and interval semantics before solving.

## 1. Deterministic deduplication

Given multiple versions per customer, retain the latest timestamp and break ties by unique version_id. ROW_NUMBER selects one row; DISTINCT removes identical projected tuples, not business-key duplicates. Filter invalid business keys explicitly. If deleting rather than selecting, verify survivor policy first.

```sql
WITH r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY updated_at DESC,version_id DESC) AS rn FROM versions WHERE customer_id IS NOT NULL) SELECT customer_id,version_id,status FROM r WHERE rn=1 ORDER BY customer_id;
```

Expected: A: version 3; B: version 4.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 2. Gaps and islands: consecutive dates

Deduplicate user-day activity before numbering. Exclude NULL user IDs and unparseable dates; validate impossible calendar dates upstream. For consecutive days, DATE(day,'-'||rn||' days') is invariant within a streak. Partition by user; group by user and island key. For integer sequences use value minus row number after deduplication.

```sql
WITH d AS (SELECT DISTINCT user_id,DATE(ts) AS day FROM events WHERE user_id IS NOT NULL AND DATE(ts) IS NOT NULL),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY day) AS rn FROM d),g AS (SELECT *,DATE(day,'-'||rn||' days') AS island FROM r) SELECT user_id,MIN(day) AS start_day,MAX(day) AS end_day,COUNT(*) AS streak FROM g GROUP BY user_id,island ORDER BY user_id,start_day;
```

Expected: A: Jan 1–3 length 3, Jan 5 length 1; B: Jan 1 length 1, Jan 3–4 length 2.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 3. Longest streak

Rank computed island lengths, not individual event rows. DENSE_RANK preserves tied longest streaks. ROW_NUMBER with start_day tie-breaker selects one.

```sql
WITH d AS (SELECT DISTINCT user_id,DATE(ts) AS day FROM events WHERE user_id IS NOT NULL AND DATE(ts) IS NOT NULL),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY day) AS rn FROM d),g AS (SELECT user_id,MIN(day) AS start_day,MAX(day) AS end_day,COUNT(*) AS streak FROM r GROUP BY user_id,DATE(day,'-'||rn||' days')),w AS (SELECT *,DENSE_RANK() OVER(PARTITION BY user_id ORDER BY streak DESC) AS pos FROM g) SELECT * FROM w WHERE pos=1 ORDER BY user_id;
```

Expected: A length 3; B length 2.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 4. Change-based islands

For consecutive equal states or arbitrary gap thresholds, LAG detects boundaries, CASE marks starts, cumulative SUM creates group IDs. Use NULL-safe IS NOT in SQLite and ROW_NUMBER to identify the first row.

```sql
WITH p AS (SELECT *,LAG(status) OVER(ORDER BY id) AS prev,ROW_NUMBER() OVER(ORDER BY id) AS rn FROM states),g AS (SELECT *,SUM(CASE WHEN rn=1 OR status IS NOT prev THEN 1 ELSE 0 END) OVER(ORDER BY id ROWS UNBOUNDED PRECEDING) AS grp FROM p) SELECT grp,status,MIN(id),MAX(id),COUNT(*) FROM g GROUP BY grp,status ORDER BY grp;
```

Expected: on: 1–2; off: 3; on: 4; NULL: 5–6.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 5. Sessionisation

Exclude NULL user IDs and unparseable timestamps, and use normalized UTC timestamps. Define session start as first event or inactivity gap strictly greater than 30 minutes. Exactly 30 minutes remains in same session under this policy. Use ordered unique event IDs, integer-second comparison, then cumulative SUM per user. Filter report period after session identification if preceding history matters.

```sql
WITH p AS (SELECT *,LAG(ts) OVER(PARTITION BY user_id ORDER BY ts,event_id) AS prev FROM clicks WHERE user_id IS NOT NULL AND DATETIME(ts) IS NOT NULL),b AS (SELECT *,CASE WHEN prev IS NULL OR CAST(STRFTIME('%s',ts) AS INTEGER)-CAST(STRFTIME('%s',prev) AS INTEGER)>1800 THEN 1 ELSE 0 END AS start_flag FROM p),g AS (SELECT *,SUM(start_flag) OVER(PARTITION BY user_id ORDER BY ts,event_id ROWS UNBOUNDED PRECEDING) AS session_id FROM b) SELECT user_id,session_id,MIN(ts),MAX(ts),COUNT(*) FROM g GROUP BY user_id,session_id ORDER BY user_id,session_id;
```

Expected: A session 1: 09:00–09:30 (2); session 2: 10:01–10:05 (2). B session 1 (1).

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 6. Overlapping intervals

For nonempty half-open intervals, a.start < b.end AND b.start < a.end. Self-join with a.id<b.id avoids self pairs and mirrored pairs. Scope by resource. Touching endpoints do not overlap.

```sql
SELECT a.id,b.id FROM bookings a JOIN bookings b ON a.room=b.room AND a.id<b.id AND a.start_ts<b.end_ts AND b.start_ts<a.end_ts WHERE a.start_ts<a.end_ts AND b.start_ts<b.end_ts ORDER BY a.id,b.id;
```

Expected: Pairs (1,2), (2,3).

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 7. Merge overlapping intervals

Sort by start and end and unique ID. Compare current start to maximum of ALL preceding ends, not merely LAG(end): nested intervals can hide a continuing overlap. Here merge touching intervals too (start > prior_max starts new island).

```sql
WITH p AS (SELECT *,MAX(end_ts) OVER(PARTITION BY room ORDER BY start_ts,end_ts,id ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING) AS prev_max FROM bookings WHERE start_ts<end_ts),g AS (SELECT *,SUM(CASE WHEN prev_max IS NULL OR start_ts>prev_max THEN 1 ELSE 0 END) OVER(PARTITION BY room ORDER BY start_ts,end_ts,id ROWS UNBOUNDED PRECEDING) AS grp FROM p) SELECT room,MIN(start_ts),MAX(end_ts) FROM g GROUP BY room,grp ORDER BY room,MIN(start_ts);
```

Expected: R: 09:00–13:00, 15:00–16:00.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 8. Peak concurrent intervals

Sweep line: emit +1 at start and -1 at end with UNION ALL, aggregate changes at each timestamp, cumulative SUM. Group simultaneous changes before running sum for half-open semantics. Count active intervals, not distinct users unless premerged per user.

```sql
WITH delta AS (SELECT room,start_ts AS ts,1 AS n FROM bookings WHERE start_ts<end_ts UNION ALL SELECT room,end_ts,-1 FROM bookings WHERE start_ts<end_ts),d AS (SELECT room,ts,SUM(n) AS change FROM delta GROUP BY room,ts),w AS (SELECT *,SUM(change) OVER(PARTITION BY room ORDER BY ts ROWS UNBOUNDED PRECEDING) AS active FROM d) SELECT room,MAX(active) AS peak FROM w GROUP BY room;
```

Expected: R peak 2.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 9. Day-N cohort retention

Deduplicate user-day; cohort is first recorded activity, not necessarily acquisition if history is incomplete. Generate requested offsets and keep only fully observed cohort-offset pairs. Denominator includes all eligible cohort users, not only returners. Assume complete observation through Jan 5 inclusive; first activity is first recorded activity in the available history. Exclude NULL user IDs and dates SQLite cannot parse; validate calendar dates and normalize timestamps upstream.

```sql
WITH a AS (SELECT DISTINCT user_id,DATE(ts) AS day FROM events WHERE user_id IS NOT NULL AND DATE(ts) IS NOT NULL),c AS (SELECT user_id,MIN(day) AS first_day FROM a GROUP BY user_id),n(k) AS (VALUES(0),(1),(2),(3)),eligible AS (SELECT c.*,k,DATE(first_day,'+'||k||' days') AS target FROM c CROSS JOIN n WHERE DATE(first_day,'+'||k||' days')<='2026-01-05') SELECT first_day,k,COUNT(*) AS cohort_size,COUNT(a.user_id) AS retained,100.0*COUNT(a.user_id)/COUNT(*) AS pct FROM eligible e LEFT JOIN a ON a.user_id=e.user_id AND a.day=e.target GROUP BY first_day,k ORDER BY first_day,k;
```

Expected: Jan 1 cohort of 2: D0 100%, D1 50%, D2 100%, D3 50%.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 10. New versus returning users

First activity across full available history determines new users. Daily activity is deduplicated. A returning user has first_day strictly earlier than activity day.

```sql
WITH a AS (SELECT DISTINCT user_id,DATE(ts) AS day FROM events WHERE user_id IS NOT NULL AND DATE(ts) IS NOT NULL),f AS (SELECT user_id,MIN(day) AS first_day FROM a GROUP BY user_id) SELECT a.day,SUM(CASE WHEN a.day=f.first_day THEN 1 ELSE 0 END) AS new_users,SUM(CASE WHEN a.day>f.first_day THEN 1 ELSE 0 END) AS returning_users FROM a JOIN f USING(user_id) GROUP BY a.day ORDER BY a.day;
```

Expected: Jan 1 new 2 returning 0; Jan 3 new 0 returning 2.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 11. Ordered conversion funnel

A funnel requires ordered events, not merely presence of all event types. Use first view, then earliest cart strictly after it, then earliest purchase strictly after that cart. Here timestamps are unique per user, full normalized UTC timestamps allow stages to span days, and no conversion deadline is imposed. The fixture is same-day. Exclude NULL user IDs and unparseable timestamps; validate input upstream. For tied timestamps define sequence using event ID; for deadlines apply them to each stage.

```sql
WITH v AS (SELECT user_id,MIN(ts) AS view_ts FROM funnel WHERE stage='view' AND user_id IS NOT NULL AND DATETIME(ts) IS NOT NULL GROUP BY user_id),c AS (SELECT v.*,MIN(f.ts) AS cart_ts FROM v LEFT JOIN funnel f ON f.user_id=v.user_id AND f.stage='cart' AND DATETIME(f.ts) IS NOT NULL AND f.ts>v.view_ts GROUP BY v.user_id,v.view_ts),p AS (SELECT c.*,MIN(f.ts) AS buy_ts FROM c LEFT JOIN funnel f ON f.user_id=c.user_id AND f.stage='purchase' AND DATETIME(f.ts) IS NOT NULL AND f.ts>c.cart_ts GROUP BY c.user_id,c.view_ts,c.cart_ts) SELECT COUNT(*) AS viewed,COUNT(cart_ts) AS carted,COUNT(buy_ts) AS purchased,100.0*COUNT(buy_ts)/NULLIF(COUNT(*),0) AS overall_pct FROM p;
```

Expected: Viewed 3, carted 2, purchased 1, overall 33.33%.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 12. Relational division: purchased every required product

Double NOT EXISTS asks whether there is no required product lacking a purchase. Duplicates in purchases do not matter. Empty required set qualifies every customer (vacuous truth); require nonempty set if business says otherwise.

```sql
SELECT c.customer_id FROM customers c WHERE NOT EXISTS (SELECT 1 FROM required_products r WHERE NOT EXISTS (SELECT 1 FROM purchases p WHERE p.customer_id=c.customer_id AND p.product_id=r.product_id)) ORDER BY c.customer_id;
```

Expected: Only A.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 13. Source-target reconciliation

EXCEPT detects set differences but discards duplicates. For multiset reconciliation aggregate by business key plus value and compare multiplicities, using UNION of keys and NULL-safe IS joins.

```sql
WITH s AS (SELECT id,amount,COUNT(*) AS n FROM source_rows GROUP BY id,amount),t AS (SELECT id,amount,COUNT(*) AS n FROM target_rows GROUP BY id,amount),k AS (SELECT id,amount FROM s UNION SELECT id,amount FROM t) SELECT k.id,k.amount,COALESCE(s.n,0) AS source_count,COALESCE(t.n,0) AS target_count FROM k LEFT JOIN s ON s.id IS k.id AND s.amount IS k.amount LEFT JOIN t ON t.id IS k.id AND t.amount IS k.amount WHERE COALESCE(s.n,0)<>COALESCE(t.n,0) ORDER BY k.id,k.amount;
```

Expected: ID1 amount100 counts 2 vs1; ID2 200 vs absent; ID2 250 absent vs1.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 14. Hierarchy traversal

Recursive CTE anchor roots, then join children to previous level. Keep depth and a delimiter-separated path of integer IDs. Guard against revisiting nodes and use bounded depth. Orphan/cyclic components unreachable from roots are excluded and require separate quality checks.

```sql
WITH RECURSIVE tree(id,name,depth,path) AS (SELECT id,name,0,PRINTF('/%d/',id) FROM employees WHERE manager_id IS NULL UNION ALL SELECT e.id,e.name,t.depth+1,t.path||e.id||'/' FROM tree t JOIN employees e ON e.manager_id=t.id WHERE INSTR(t.path,PRINTF('/%d/',e.id))=0 AND t.depth<100) SELECT * FROM tree ORDER BY path;
```

Expected: CEO depth0, Lead depth1, Engineer depth2, Analyst depth1.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 15. Pivot and unpivot

Pivot known categories using conditional aggregation. Unpivot columns with UNION ALL to preserve duplicates. NULL metrics remain NULL unless deliberately excluded. Dynamic categories require generated SQL or another engine-specific approach.

```sql
WITH p AS (SELECT customer_id,SUM(CASE WHEN product_id=1 THEN 1 ELSE 0 END) AS p1,SUM(CASE WHEN product_id=2 THEN 1 ELSE 0 END) AS p2 FROM purchases GROUP BY customer_id) SELECT customer_id,1 AS product_id,p1 AS qty FROM p UNION ALL SELECT customer_id,2,p2 FROM p ORDER BY customer_id,product_id;
```

Expected: A: 2,1; B: 1,0.

Separate pivot output (one row per customer):
```sql
SELECT customer_id,SUM(CASE WHEN product_id=1 THEN 1 ELSE 0 END) AS p1,SUM(CASE WHEN product_id=2 THEN 1 ELSE 0 END) AS p2 FROM purchases GROUP BY customer_id ORDER BY customer_id;
```
The original query returns the unpivoted rows.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 16. Median and mode

Median: rank non-NULL values and average the middle one or two rows. Mode: group by value, count, rank frequency; ties may yield multiple modes. Continuous percentile interpolation differs from discrete percentile (Chapter 14).

```sql
WITH r AS (SELECT amount,ROW_NUMBER() OVER(ORDER BY amount,id) AS rn,COUNT(*) OVER() AS n FROM source_rows WHERE amount IS NOT NULL) SELECT AVG(amount) AS median FROM r WHERE rn IN ((n+1)/2,(n+2)/2);
```

Expected: Median 100.

Tied-mode supplement (independent synthetic values):
```sql
WITH input(v) AS (VALUES(100),(100),(200),(200),(300),(NULL)),f AS (SELECT v,COUNT(*) AS frequency FROM input WHERE v IS NOT NULL GROUP BY v),r AS (SELECT *,DENSE_RANK() OVER(ORDER BY frequency DESC) AS pos FROM f) SELECT v,frequency FROM r WHERE pos=1 ORDER BY v;
```
Expected modes: 100 and 200, each frequency 2. NULL is excluded.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 17. Pareto and cumulative contribution

Aggregate per product first, order descending by nonnegative revenue plus stable key. Running sum / overall sum. To include the product that crosses 80%, filter prior cumulative share <0.8. If equal revenues must stay together, use peer group semantics instead.

```sql
WITH r AS (SELECT *,SUM(revenue) OVER(ORDER BY revenue DESC,product_id ROWS UNBOUNDED PRECEDING) AS running,SUM(revenue) OVER() AS total FROM product_revenue) SELECT *,ROUND(100.0*running/NULLIF(total,0),2) AS share FROM r WHERE total>0 AND 1.0*(running-revenue)/total<0.8 ORDER BY revenue DESC,product_id;
```

Expected: Products 1 and 2 (60%, 85%).

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 18. Running balance and threshold crossing

Use signed amounts and deterministic transaction ordering. Compute balance with explicit ROWS; LAG(balance) in a second CTE detects upward crossings, not every row above threshold. Opening balance must be included in business calculation. This fixture assumes zero opening balance.

```sql
WITH b AS (SELECT *,SUM(amount) OVER(ORDER BY id ROWS UNBOUNDED PRECEDING) AS balance FROM ledger),p AS (SELECT *,LAG(balance,1,0) OVER(ORDER BY id) AS prev FROM b) SELECT id,balance FROM p WHERE prev<100 AND balance>=100 ORDER BY id;
```

Expected: IDs 2 and 4.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 19. As-of matching

For each order choose most recent price effective at or before order time. LEFT JOIN preserves unmatched orders; ROW_NUMBER per order selects latest effective record with unique version tie-breaker. No future prices.

```sql
WITH r AS (SELECT o.id,o.product_id,p.price,ROW_NUMBER() OVER(PARTITION BY o.id ORDER BY p.effective_ts DESC,p.version_id DESC) AS rn FROM order_lines o LEFT JOIN prices p ON p.product_id=o.product_id AND p.effective_ts<=o.ts) SELECT id,product_id,price FROM r WHERE rn=1 ORDER BY id;
```

Expected: Order 1 NULL; order 2 12; order 3 15.

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## 20. Conditional aggregation and ratios

Use SUM(CASE...) for event counts, COUNT(DISTINCT CASE...) for unique entities; AVG(CASE WHEN predicate THEN value END) averages qualifying values only. ELSE 0 changes denominator. Cast to real and NULLIF denominator.

```sql
SELECT COUNT(DISTINCT user_id) AS users,COUNT(DISTINCT CASE WHEN stage='purchase' THEN user_id END) AS buyers,100.0*COUNT(DISTINCT CASE WHEN stage='purchase' THEN user_id END)/NULLIF(COUNT(DISTINCT user_id),0) AS buyer_pct FROM funnel;
```

Expected: 3 users, 2 buyers, 66.67% (unordered buyer rate, not funnel).

**Active recall:** Explain the transformation and test empty input, ties, duplicates and boundary cases where applicable.

## Further practice
Combine date spine and rolling distinct activity (Chapter 15), top-N and nth distinct values (13), previous non-NULL values (14), and session/cohort/interval patterns above. Solve without looking, then test against synthetic fixtures.
