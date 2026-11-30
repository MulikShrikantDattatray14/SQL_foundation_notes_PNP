-- Chapter 16 synthetic fixtures; fresh SQLite database.
CREATE TABLE versions(version_id INTEGER PRIMARY KEY,customer_id TEXT,updated_at TEXT,status TEXT);
INSERT INTO versions VALUES(1,'A','2026-01-01','old'),(2,'A','2026-01-02','pending'),(3,'A','2026-01-02','active'),(4,'B','2026-01-01','active');
CREATE TABLE events(id INTEGER PRIMARY KEY,user_id TEXT,ts TEXT);
INSERT INTO events VALUES(1,'A','2026-01-01 09:00:00'),(2,'A','2026-01-01 10:00:00'),(3,'A','2026-01-02'),(4,'A','2026-01-03'),(5,'A','2026-01-05'),(6,'B','2026-01-01'),(7,'B','2026-01-03'),(8,'B','2026-01-04');
CREATE TABLE states(id INTEGER PRIMARY KEY,status TEXT);
INSERT INTO states VALUES(1,'on'),(2,'on'),(3,'off'),(4,'on'),(5,NULL),(6,NULL);
CREATE TABLE clicks(event_id INTEGER PRIMARY KEY,user_id TEXT,ts TEXT);
INSERT INTO clicks VALUES(1,'A','2026-01-01 09:00:00'),(2,'A','2026-01-01 09:30:00'),(3,'A','2026-01-01 10:01:00'),(4,'A','2026-01-01 10:05:00'),(5,'B','2026-01-01 09:00:00');
CREATE TABLE bookings(id INTEGER PRIMARY KEY,room TEXT,start_ts TEXT,end_ts TEXT);
INSERT INTO bookings VALUES(1,'R','09:00','11:00'),(2,'R','10:00','12:00'),(3,'R','11:00','13:00'),(4,'R','15:00','16:00');
CREATE TABLE funnel(id INTEGER PRIMARY KEY,user_id TEXT,stage TEXT,ts TEXT);
INSERT INTO funnel VALUES(1,'A','view','2026-01-01 09:00:00'),(2,'A','cart','2026-01-01 09:05:00'),(3,'A','purchase','2026-01-01 09:10:00'),(4,'B','purchase','2026-01-01 08:00:00'),(5,'B','view','2026-01-01 09:00:00'),(6,'B','cart','2026-01-01 09:05:00'),(7,'C','view','2026-01-01 09:00:00');
CREATE TABLE customers(customer_id TEXT PRIMARY KEY);
INSERT INTO customers VALUES('A'),('B'),('C');
CREATE TABLE required_products(product_id INTEGER PRIMARY KEY);
INSERT INTO required_products VALUES(1),(2);
CREATE TABLE purchases(customer_id TEXT,product_id INTEGER);
INSERT INTO purchases VALUES('A',1),('A',1),('A',2),('B',1);
CREATE TABLE source_rows(id INTEGER,amount INTEGER);
INSERT INTO source_rows VALUES(1,100),(1,100),(2,200);
CREATE TABLE target_rows(id INTEGER,amount INTEGER);
INSERT INTO target_rows VALUES(1,100),(2,250);
CREATE TABLE employees(id INTEGER PRIMARY KEY,name TEXT,manager_id INTEGER);
INSERT INTO employees VALUES(1,'CEO',NULL),(2,'Lead',1),(3,'Engineer',2),(4,'Analyst',1);
CREATE TABLE product_revenue(product_id INTEGER PRIMARY KEY,revenue INTEGER);
INSERT INTO product_revenue VALUES(1,60),(2,25),(3,10),(4,5);
CREATE TABLE ledger(id INTEGER PRIMARY KEY,amount INTEGER);
INSERT INTO ledger VALUES(1,60),(2,50),(3,-40),(4,40);
CREATE TABLE order_lines(id INTEGER PRIMARY KEY,product_id INTEGER,ts TEXT);
INSERT INTO order_lines VALUES(1,1,'2026-01-01'),(2,1,'2026-01-03'),(3,1,'2026-01-05');
CREATE TABLE prices(version_id INTEGER PRIMARY KEY,product_id INTEGER,effective_ts TEXT,price INTEGER);
INSERT INTO prices VALUES(1,1,'2026-01-02',10),(2,1,'2026-01-02',12),(3,1,'2026-01-04',15);

-- 1. Deterministic deduplication
-- Expected: A: version 3; B: version 4.
WITH r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY updated_at DESC,version_id DESC) AS rn FROM versions WHERE customer_id IS NOT NULL) SELECT customer_id,version_id,status FROM r WHERE rn=1 ORDER BY customer_id;

-- 2. Gaps and islands: consecutive dates
-- Expected: A: Jan 1–3 length 3, Jan 5 length 1; B: Jan 1 length 1, Jan 3–4 length 2.
WITH d AS (SELECT DISTINCT user_id,DATE(ts) AS day FROM events WHERE user_id IS NOT NULL AND DATE(ts) IS NOT NULL),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY day) AS rn FROM d),g AS (SELECT *,DATE(day,'-'||rn||' days') AS island FROM r) SELECT user_id,MIN(day) AS start_day,MAX(day) AS end_day,COUNT(*) AS streak FROM g GROUP BY user_id,island ORDER BY user_id,start_day;

-- 3. Longest streak
-- Expected: A length 3; B length 2.
WITH d AS (SELECT DISTINCT user_id,DATE(ts) AS day FROM events WHERE user_id IS NOT NULL AND DATE(ts) IS NOT NULL),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY day) AS rn FROM d),g AS (SELECT user_id,MIN(day) AS start_day,MAX(day) AS end_day,COUNT(*) AS streak FROM r GROUP BY user_id,DATE(day,'-'||rn||' days')),w AS (SELECT *,DENSE_RANK() OVER(PARTITION BY user_id ORDER BY streak DESC) AS pos FROM g) SELECT * FROM w WHERE pos=1 ORDER BY user_id;

-- 4. Change-based islands
-- Expected: on: 1–2; off: 3; on: 4; NULL: 5–6.
WITH p AS (SELECT *,LAG(status) OVER(ORDER BY id) AS prev,ROW_NUMBER() OVER(ORDER BY id) AS rn FROM states),g AS (SELECT *,SUM(CASE WHEN rn=1 OR status IS NOT prev THEN 1 ELSE 0 END) OVER(ORDER BY id ROWS UNBOUNDED PRECEDING) AS grp FROM p) SELECT grp,status,MIN(id),MAX(id),COUNT(*) FROM g GROUP BY grp,status ORDER BY grp;

-- 5. Sessionisation
-- Expected: A session 1: 09:00–09:30 (2); session 2: 10:01–10:05 (2). B session 1 (1).
WITH p AS (SELECT *,LAG(ts) OVER(PARTITION BY user_id ORDER BY ts,event_id) AS prev FROM clicks WHERE user_id IS NOT NULL AND DATETIME(ts) IS NOT NULL),b AS (SELECT *,CASE WHEN prev IS NULL OR CAST(STRFTIME('%s',ts) AS INTEGER)-CAST(STRFTIME('%s',prev) AS INTEGER)>1800 THEN 1 ELSE 0 END AS start_flag FROM p),g AS (SELECT *,SUM(start_flag) OVER(PARTITION BY user_id ORDER BY ts,event_id ROWS UNBOUNDED PRECEDING) AS session_id FROM b) SELECT user_id,session_id,MIN(ts),MAX(ts),COUNT(*) FROM g GROUP BY user_id,session_id ORDER BY user_id,session_id;

-- 6. Overlapping intervals
-- Expected: Pairs (1,2), (2,3).
SELECT a.id,b.id FROM bookings a JOIN bookings b ON a.room=b.room AND a.id<b.id AND a.start_ts<b.end_ts AND b.start_ts<a.end_ts WHERE a.start_ts<a.end_ts AND b.start_ts<b.end_ts ORDER BY a.id,b.id;

-- 7. Merge overlapping intervals
-- Expected: R: 09:00–13:00, 15:00–16:00.
WITH p AS (SELECT *,MAX(end_ts) OVER(PARTITION BY room ORDER BY start_ts,end_ts,id ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING) AS prev_max FROM bookings WHERE start_ts<end_ts),g AS (SELECT *,SUM(CASE WHEN prev_max IS NULL OR start_ts>prev_max THEN 1 ELSE 0 END) OVER(PARTITION BY room ORDER BY start_ts,end_ts,id ROWS UNBOUNDED PRECEDING) AS grp FROM p) SELECT room,MIN(start_ts),MAX(end_ts) FROM g GROUP BY room,grp ORDER BY room,MIN(start_ts);

-- 8. Peak concurrent intervals
-- Expected: R peak 2.
WITH delta AS (SELECT room,start_ts AS ts,1 AS n FROM bookings WHERE start_ts<end_ts UNION ALL SELECT room,end_ts,-1 FROM bookings WHERE start_ts<end_ts),d AS (SELECT room,ts,SUM(n) AS change FROM delta GROUP BY room,ts),w AS (SELECT *,SUM(change) OVER(PARTITION BY room ORDER BY ts ROWS UNBOUNDED PRECEDING) AS active FROM d) SELECT room,MAX(active) AS peak FROM w GROUP BY room;

-- 9. Day-N cohort retention
-- Assume complete observation through Jan 5 inclusive; first recorded activity is not necessarily acquisition.
-- Expected: Jan 1 cohort of 2: D0 100%, D1 50%, D2 100%, D3 50%.
WITH a AS (SELECT DISTINCT user_id,DATE(ts) AS day FROM events WHERE user_id IS NOT NULL AND DATE(ts) IS NOT NULL),c AS (SELECT user_id,MIN(day) AS first_day FROM a GROUP BY user_id),n(k) AS (VALUES(0),(1),(2),(3)),eligible AS (SELECT c.*,k,DATE(first_day,'+'||k||' days') AS target FROM c CROSS JOIN n WHERE DATE(first_day,'+'||k||' days')<='2026-01-05') SELECT first_day,k,COUNT(*) AS cohort_size,COUNT(a.user_id) AS retained,100.0*COUNT(a.user_id)/COUNT(*) AS pct FROM eligible e LEFT JOIN a ON a.user_id=e.user_id AND a.day=e.target GROUP BY first_day,k ORDER BY first_day,k;

-- 10. New versus returning users
-- Expected: Jan 1 new 2 returning 0; Jan 3 new 0 returning 2.
WITH a AS (SELECT DISTINCT user_id,DATE(ts) AS day FROM events WHERE user_id IS NOT NULL AND DATE(ts) IS NOT NULL),f AS (SELECT user_id,MIN(day) AS first_day FROM a GROUP BY user_id) SELECT a.day,SUM(CASE WHEN a.day=f.first_day THEN 1 ELSE 0 END) AS new_users,SUM(CASE WHEN a.day>f.first_day THEN 1 ELSE 0 END) AS returning_users FROM a JOIN f USING(user_id) GROUP BY a.day ORDER BY a.day;

-- 11. Ordered conversion funnel
-- Expected: Viewed 3, carted 2, purchased 1, overall 33.33%.
WITH v AS (SELECT user_id,MIN(ts) AS view_ts FROM funnel WHERE stage='view' AND user_id IS NOT NULL AND DATETIME(ts) IS NOT NULL GROUP BY user_id),c AS (SELECT v.*,MIN(f.ts) AS cart_ts FROM v LEFT JOIN funnel f ON f.user_id=v.user_id AND f.stage='cart' AND DATETIME(f.ts) IS NOT NULL AND f.ts>v.view_ts GROUP BY v.user_id,v.view_ts),p AS (SELECT c.*,MIN(f.ts) AS buy_ts FROM c LEFT JOIN funnel f ON f.user_id=c.user_id AND f.stage='purchase' AND DATETIME(f.ts) IS NOT NULL AND f.ts>c.cart_ts GROUP BY c.user_id,c.view_ts,c.cart_ts) SELECT COUNT(*) AS viewed,COUNT(cart_ts) AS carted,COUNT(buy_ts) AS purchased,100.0*COUNT(buy_ts)/NULLIF(COUNT(*),0) AS overall_pct FROM p;

-- 12. Relational division: purchased every required product
-- Expected: Only A.
SELECT c.customer_id FROM customers c WHERE NOT EXISTS (SELECT 1 FROM required_products r WHERE NOT EXISTS (SELECT 1 FROM purchases p WHERE p.customer_id=c.customer_id AND p.product_id=r.product_id)) ORDER BY c.customer_id;

-- 13. Source-target reconciliation
-- Expected: ID1 amount100 counts 2 vs1; ID2 200 vs absent; ID2 250 absent vs1.
WITH s AS (SELECT id,amount,COUNT(*) AS n FROM source_rows GROUP BY id,amount),t AS (SELECT id,amount,COUNT(*) AS n FROM target_rows GROUP BY id,amount),k AS (SELECT id,amount FROM s UNION SELECT id,amount FROM t) SELECT k.id,k.amount,COALESCE(s.n,0) AS source_count,COALESCE(t.n,0) AS target_count FROM k LEFT JOIN s ON s.id IS k.id AND s.amount IS k.amount LEFT JOIN t ON t.id IS k.id AND t.amount IS k.amount WHERE COALESCE(s.n,0)<>COALESCE(t.n,0) ORDER BY k.id,k.amount;

-- 14. Hierarchy traversal
-- Expected: CEO depth0, Lead depth1, Engineer depth2, Analyst depth1.
WITH RECURSIVE tree(id,name,depth,path) AS (SELECT id,name,0,PRINTF('/%d/',id) FROM employees WHERE manager_id IS NULL UNION ALL SELECT e.id,e.name,t.depth+1,t.path||e.id||'/' FROM tree t JOIN employees e ON e.manager_id=t.id WHERE INSTR(t.path,PRINTF('/%d/',e.id))=0 AND t.depth<100) SELECT * FROM tree ORDER BY path;

-- 15. Pivot and unpivot
-- Separate pivot output: A 2,1; B 1,0.
SELECT customer_id,SUM(CASE WHEN product_id=1 THEN 1 ELSE 0 END) AS p1,SUM(CASE WHEN product_id=2 THEN 1 ELSE 0 END) AS p2 FROM purchases GROUP BY customer_id ORDER BY customer_id;
-- Expected: A: 2,1; B: 1,0.
WITH p AS (SELECT customer_id,SUM(CASE WHEN product_id=1 THEN 1 ELSE 0 END) AS p1,SUM(CASE WHEN product_id=2 THEN 1 ELSE 0 END) AS p2 FROM purchases GROUP BY customer_id) SELECT customer_id,1 AS product_id,p1 AS qty FROM p UNION ALL SELECT customer_id,2,p2 FROM p ORDER BY customer_id,product_id;

-- 16. Median and mode
-- Expected: Median 100.
WITH r AS (SELECT amount,ROW_NUMBER() OVER(ORDER BY amount,id) AS rn,COUNT(*) OVER() AS n FROM source_rows WHERE amount IS NOT NULL) SELECT AVG(amount) AS median FROM r WHERE rn IN ((n+1)/2,(n+2)/2);

-- Tied-mode supplement: 100 and 200, frequency 2 each.
WITH input(v) AS (VALUES(100),(100),(200),(200),(300),(NULL)),f AS (SELECT v,COUNT(*) AS frequency FROM input WHERE v IS NOT NULL GROUP BY v),r AS (SELECT *,DENSE_RANK() OVER(ORDER BY frequency DESC) AS pos FROM f) SELECT v,frequency FROM r WHERE pos=1 ORDER BY v;

-- 17. Pareto and cumulative contribution
-- Expected: Products 1 and 2 (60%, 85%).
WITH r AS (SELECT *,SUM(revenue) OVER(ORDER BY revenue DESC,product_id ROWS UNBOUNDED PRECEDING) AS running,SUM(revenue) OVER() AS total FROM product_revenue) SELECT *,ROUND(100.0*running/NULLIF(total,0),2) AS share FROM r WHERE total>0 AND 1.0*(running-revenue)/total<0.8 ORDER BY revenue DESC,product_id;

-- 18. Running balance and threshold crossing
-- Opening balance assumed zero.
-- Expected: IDs 2 and 4.
WITH b AS (SELECT *,SUM(amount) OVER(ORDER BY id ROWS UNBOUNDED PRECEDING) AS balance FROM ledger),p AS (SELECT *,LAG(balance,1,0) OVER(ORDER BY id) AS prev FROM b) SELECT id,balance FROM p WHERE prev<100 AND balance>=100 ORDER BY id;

-- 19. As-of matching
-- Expected: Order 1 NULL; order 2 12; order 3 15.
WITH r AS (SELECT o.id,o.product_id,p.price,ROW_NUMBER() OVER(PARTITION BY o.id ORDER BY p.effective_ts DESC,p.version_id DESC) AS rn FROM order_lines o LEFT JOIN prices p ON p.product_id=o.product_id AND p.effective_ts<=o.ts) SELECT id,product_id,price FROM r WHERE rn=1 ORDER BY id;

-- 20. Conditional aggregation and ratios
-- Expected: 3 users, 2 buyers, 66.67% (unordered buyer rate, not funnel).
SELECT COUNT(DISTINCT user_id) AS users,COUNT(DISTINCT CASE WHEN stage='purchase' THEN user_id END) AS buyers,100.0*COUNT(DISTINCT CASE WHEN stage='purchase' THEN user_id END)/NULLIF(COUNT(DISTINCT user_id),0) AS buyer_pct FROM funnel;
