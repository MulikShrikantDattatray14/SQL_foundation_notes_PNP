-- Fresh SQLite database. Core examples require SQLite 3.28+ (numeric RANGE offsets).
SELECT DATE('2026-11-30 09:30:45'),TIME('2026-11-30 09:30:45'),DATETIME('2026-11-30');
SELECT STRFTIME('%Y','2026-11-30'),STRFTIME('%m','2026-11-30'),STRFTIME('%j','2026-11-30');
SELECT DATETIME(0,'unixepoch'),DATETIME('2026-11-30T15:00:00+05:30'),DATETIME('2026-11-30 09:30:00','+330 minutes');
SELECT DATE('2024-01-31','+1 month'),DATE('2024-02-10','start of month','+1 month','-1 day');
-- SQLite 3.46+: SELECT DATE('2024-01-31','+1 month','floor'),STRFTIME('%G-%V','2021-01-01');
-- SQLite 3.43+: SELECT TIMEDIFF('2026-03-01','2026-02-01');
-- SQLite 3.38+: SELECT UNIXEPOCH('2026-01-03 12:00:00')-UNIXEPOCH('2026-01-01');
SELECT JULIANDAY('2026-01-03 12:00:00')-JULIANDAY('2026-01-01') AS elapsed_days;
SELECT DATE('2026-11-30','-'||((CAST(STRFTIME('%w','2026-11-30') AS INTEGER)+6)%7)||' days') AS monday;
SELECT DATE('2026-11-30','start of year','+'||(3*((CAST(STRFTIME('%m','2026-11-30') AS INTEGER)-1)/3))||' months') AS quarter_start;
CREATE TABLE sales(id INTEGER PRIMARY KEY,ts TEXT,amount INTEGER);
INSERT INTO sales VALUES(1,'2026-01-01 09:00:00',100),(2,'2026-01-01 10:00:00',50),(3,'2026-01-03 09:00:00',200),(4,'2026-01-05 09:00:00',300),(5,'2026-01-07 23:59:59',400);
SELECT * FROM sales WHERE ts>='2026-01-01' AND ts<'2026-01-08';
CREATE VIEW daily_sales AS SELECT DATE(ts) AS day,SUM(amount) AS total FROM sales GROUP BY DATE(ts);
CREATE VIEW calendar AS WITH RECURSIVE c(day) AS (VALUES('2026-01-01') UNION ALL SELECT DATE(day,'+1 day') FROM c WHERE day<'2026-01-07') SELECT day FROM c;
SELECT c.day,COALESCE(s.total,0) AS revenue FROM calendar c LEFT JOIN daily_sales s USING(day) ORDER BY c.day;
SELECT c.day FROM calendar c LEFT JOIN daily_sales s USING(day) WHERE s.day IS NULL ORDER BY c.day;
WITH filled AS (SELECT c.day,COALESCE(s.total,0) AS revenue FROM calendar c LEFT JOIN daily_sales s USING(day))
SELECT *,SUM(revenue) OVER(ORDER BY day ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS rolling_sum,AVG(revenue) OVER(ORDER BY day ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS rolling_avg FROM filled ORDER BY day;
SELECT *,SUM(total) OVER(ORDER BY JULIANDAY(day) RANGE BETWEEN 6 PRECEDING AND CURRENT ROW) AS rolling_sum FROM daily_sales ORDER BY day;
CREATE TABLE monthly(month TEXT PRIMARY KEY,revenue INTEGER);
INSERT INTO monthly VALUES('2025-01-01',80),('2026-01-01',100),('2026-03-01',150);
SELECT c.*,p.revenue AS prev_month,y.revenue AS prev_year,100.0*(c.revenue-p.revenue)/NULLIF(p.revenue,0) AS mom,100.0*(c.revenue-y.revenue)/NULLIF(y.revenue,0) AS yoy FROM monthly c LEFT JOIN monthly p ON p.month=DATE(c.month,'-1 month') LEFT JOIN monthly y ON y.month=DATE(c.month,'-1 year') ORDER BY c.month;
CREATE TABLE events(event_id INTEGER PRIMARY KEY,user_id TEXT,event_ts TEXT);
INSERT INTO events VALUES(1,'A','2026-01-01 09:00:00'),(2,'A','2026-01-01 10:00:00'),(3,'A','2026-01-02 09:00:00'),(4,'B','2026-01-01 10:00:00'),(5,'B','2026-01-03 10:00:00'),(6,'C','2026-01-07 10:00:00');
SELECT DATE(event_ts) AS day,COUNT(DISTINCT user_id) AS dau FROM events GROUP BY DATE(event_ts) ORDER BY day;
-- Synthetic observation coverage: Jan 1 through Jan 7 inclusive; assume no earlier activity.
-- D1 eligibility requires the next calendar day to be observed.
WITH activity AS (SELECT DISTINCT user_id,DATE(event_ts) AS day FROM events WHERE user_id IS NOT NULL AND event_ts>='2026-01-01' AND event_ts<'2026-01-08'),cohort AS (SELECT user_id,MIN(day) AS first_day FROM activity GROUP BY user_id)
SELECT c.first_day,COUNT(*) AS cohort_size,COUNT(a.user_id) AS retained,100.0*COUNT(a.user_id)/COUNT(*) AS retention_pct FROM cohort c LEFT JOIN activity a ON a.user_id=c.user_id AND a.day=DATE(c.first_day,'+1 day') WHERE c.first_day<'2026-01-07' GROUP BY c.first_day;
-- Early dates have partial lookback; Jan 7 is the first full seven-day window.
SELECT c.day,COUNT(DISTINCT e.user_id) AS rolling_active FROM calendar c LEFT JOIN events e ON e.event_ts>=DATE(c.day,'-6 days') AND e.event_ts<DATE(c.day,'+1 day') GROUP BY c.day ORDER BY c.day;
CREATE TABLE orders(order_id INTEGER PRIMARY KEY,customer_id TEXT,order_ts TEXT);
INSERT INTO orders VALUES(1,'A','2026-01-01 09:00:00'),(2,'A','2026-01-03 09:00:00'),(3,'B','2026-01-02 09:00:00');
SELECT *,JULIANDAY(LEAD(order_ts) OVER(PARTITION BY customer_id ORDER BY order_ts,order_id))-JULIANDAY(order_ts) AS days_to_next FROM orders;
WITH dates(birth,asof) AS (VALUES('1997-10-14','2026-11-30')) SELECT CAST(STRFTIME('%Y',asof) AS INTEGER)-CAST(STRFTIME('%Y',birth) AS INTEGER)-(STRFTIME('%m-%d',asof)<STRFTIME('%m-%d',birth)) AS completed_years FROM dates;

-- Completed months: day-of-month convention, valid ISO dates, nonnegative intervals.
-- Expected: 0, 2, 0, 1, NULL, NULL, 11 (not month-end clamping).
WITH d(id,start_day,end_day) AS (VALUES
 (1,'2024-01-31','2024-02-29'),(2,'2024-01-31','2024-03-31'),
 (3,'2026-01-01','2026-01-01'),(4,'2026-01-15','2026-02-15'),
 (5,'2026-02-01','2026-01-01'),(6,NULL,'2026-01-01'),
 (7,'2024-02-29','2025-02-28'))
SELECT id,CASE WHEN start_day IS NULL OR end_day IS NULL OR end_day<start_day THEN NULL ELSE
 12*(CAST(STRFTIME('%Y',end_day) AS INTEGER)-CAST(STRFTIME('%Y',start_day) AS INTEGER))
 +CAST(STRFTIME('%m',end_day) AS INTEGER)-CAST(STRFTIME('%m',start_day) AS INTEGER)
 -(STRFTIME('%d',end_day)<STRFTIME('%d',start_day)) END AS completed_months FROM d ORDER BY id;
-- Half-open overlap: only valid nonempty intervals; expected IDs 1, 4.
WITH x(id,s,e) AS (VALUES(1,'2026-01-01','2026-01-04'),(2,'2026-01-05','2026-01-07'),(3,'2026-01-03','2026-01-03'),(4,'2026-01-02','2026-01-05'),(5,'2026-01-04','2026-01-02'),(6,NULL,'2026-01-04'))
SELECT id FROM x WHERE s<e AND s<'2026-01-05' AND '2026-01-03'<e ORDER BY id;
