-- Chapter 13: fresh SQLite database. Reconstructed illustrative records.
CREATE TABLE orders(order_id INTEGER PRIMARY KEY,payment_id INTEGER,order_date TEXT,total_order_amount INTEGER);
INSERT INTO orders VALUES(1,1,'2021-02-01',2835),(2,1,'2021-08-01',8000),(3,1,'2021-08-10',10000),(4,1,'2021-11-01',15000),(5,1,'2021-12-01',25000),(6,2,'2021-01-01',3000),(7,2,'2021-09-01',17000),(8,2,'2021-10-01',20000),(9,2,'2021-12-01',28000);
SELECT payment_id,SUM(total_order_amount) AS total_amount FROM orders GROUP BY payment_id;
SELECT payment_id,STRFTIME('%Y-%m',order_date) AS year_month,SUM(total_order_amount) AS total_amount FROM orders GROUP BY payment_id,STRFTIME('%Y-%m',order_date);
WITH monthly AS (SELECT payment_id,STRFTIME('%Y-%m',order_date) AS year_month,SUM(total_order_amount) AS total_amount FROM orders GROUP BY payment_id,STRFTIME('%Y-%m',order_date))
SELECT *,RANK() OVER(PARTITION BY payment_id ORDER BY total_amount DESC) AS monthly_rank FROM monthly ORDER BY payment_id,monthly_rank,year_month;
WITH monthly AS (SELECT payment_id,STRFTIME('%Y-%m',order_date) AS year_month,SUM(total_order_amount) AS total_amount FROM orders GROUP BY payment_id,STRFTIME('%Y-%m',order_date)), ranked AS (SELECT *,DENSE_RANK() OVER(PARTITION BY payment_id ORDER BY total_amount DESC) AS rnk FROM monthly)
SELECT * FROM ranked WHERE rnk<=2 ORDER BY payment_id,rnk,year_month;
CREATE TABLE ranking(record_id INTEGER PRIMARY KEY,source_seq INTEGER NOT NULL UNIQUE,student_name TEXT,marks INTEGER,id INTEGER);
INSERT INTO ranking VALUES(1,1,'Mulik Shrikant Dattatray',45,5),(2,2,'Himanshu',78,9),(3,3,'Kartik',78,3),(4,4,'Abhigyan',98,2),(5,5,'Sakshi',45,7);
SELECT *,RANK() OVER(ORDER BY marks DESC) AS competition_rank,DENSE_RANK() OVER(ORDER BY marks DESC) AS dense_rank_value,ROW_NUMBER() OVER(ORDER BY marks DESC,record_id) AS row_num FROM ranking ORDER BY marks DESC,record_id;
WITH r AS (SELECT *,RANK() OVER(ORDER BY marks DESC) AS rnk,DENSE_RANK() OVER(ORDER BY marks DESC) AS dr,ROW_NUMBER() OVER(ORDER BY marks DESC,record_id) AS rn FROM ranking) SELECT * FROM r WHERE dr=2 ORDER BY record_id;
SELECT *,ROW_NUMBER() OVER() AS arbitrary_number,RANK() OVER() AS all_rank_one,DENSE_RANK() OVER() AS all_dense_one FROM ranking;
SELECT *,SUM(marks) OVER(ORDER BY id) AS id_running FROM ranking ORDER BY id;
-- Classroom trick: demonstration only. Arbitrary numbering does not establish source order.
WITH numbered AS (SELECT *,ROW_NUMBER() OVER(ORDER BY (SELECT 0)) AS rn FROM ranking)
SELECT student_name,marks,id,SUM(marks) OVER(ORDER BY rn ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_sum FROM numbered ORDER BY rn;
-- Deterministic solution.
WITH numbered AS (SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq,record_id) AS rn FROM ranking)
SELECT student_name,marks,id,SUM(marks) OVER(ORDER BY rn ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_sum FROM numbered ORDER BY rn;
SELECT student_name,marks,id,SUM(marks) OVER(ORDER BY source_seq,record_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_sum FROM ranking ORDER BY source_seq,record_id;
-- Extra tie illustration.
WITH extra AS (SELECT record_id,student_name,marks FROM ranking UNION ALL SELECT 6,'Extra',35)
SELECT *,RANK() OVER(ORDER BY marks DESC) AS rnk,DENSE_RANK() OVER(ORDER BY marks DESC) AS dr,ROW_NUMBER() OVER(ORDER BY marks DESC,record_id) AS rn FROM extra ORDER BY marks DESC,record_id;
CREATE TABLE pets(pet_id INTEGER PRIMARY KEY,source_seq INTEGER UNIQUE NOT NULL,name TEXT,kind TEXT);
WITH RECURSIVE n(x) AS (SELECT 1 UNION ALL SELECT x+1 FROM n WHERE x<100)
INSERT INTO pets SELECT 1000+x,x,'Pet '||x,CASE WHEN x%2=0 THEN 'Cat' ELSE 'Dog' END FROM n;
WITH numbered AS(SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq,pet_id) AS rn FROM pets)
SELECT pet_id,name,kind FROM numbered WHERE rn BETWEEN 91 AND 100 ORDER BY rn;
WITH numbered AS(SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq,pet_id) AS rn,COUNT(*) OVER() AS total_rows FROM pets)
SELECT pet_id,name,kind FROM numbered WHERE rn>total_rows-10 ORDER BY rn;
WITH numbered AS(SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq DESC,pet_id DESC) AS rn FROM pets)
SELECT pet_id,name,kind FROM numbered WHERE rn<=10 ORDER BY rn DESC;
-- Fewer than ten rows.
WITH numbered AS(SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq,pet_id) AS rn,COUNT(*) OVER() AS total_rows FROM pets WHERE source_seq<=7)
SELECT pet_id,name,kind FROM numbered WHERE rn>total_rows-10 ORDER BY rn;


-- Supplement — Advanced ranking and deduplication
-- Top-N tie policy: RN 1,2,3,4,5,6; rank 1,1,3,4,4,6; dense 1,1,2,3,3,4.
WITH t(id,s) AS (VALUES(1,100),(2,100),(3,90),(4,80),(5,80),(6,70)) SELECT id,ROW_NUMBER() OVER(ORDER BY s DESC,id),RANK() OVER(ORDER BY s DESC),DENSE_RANK() OVER(ORDER BY s DESC) FROM t ORDER BY id;

-- Top N with boundary ties: IDs 1,2,3.
WITH t(id,s) AS (VALUES(1,100),(2,90),(3,90),(4,80),(5,NULL)),r AS (SELECT *,RANK() OVER(ORDER BY s DESC) AS rk FROM t WHERE s IS NOT NULL) SELECT id,s FROM r WHERE rk<=2 ORDER BY rk,id;

-- Top percentage and minimum group size: 1,4.
WITH t(id,d,s) AS (VALUES(1,'A',100),(2,'A',90),(3,'A',80),(4,'B',50)),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY d ORDER BY s DESC,id) AS rn,COUNT(*) OVER(PARTITION BY d) AS n FROM t) SELECT id FROM r WHERE rn<=(n+9)/10 ORDER BY id;

-- Multiple ranking dimensions: (1,1,1),(2,3,2),(3,2,1),(4,3,2).
WITH t(id,d,s) AS (VALUES(1,'A',100),(2,'A',80),(3,'B',90),(4,'B',80)) SELECT id,RANK() OVER(ORDER BY s DESC) AS global_rank,RANK() OVER(PARTITION BY d ORDER BY s DESC) AS dept_rank FROM t ORDER BY id;

-- Rank aggregate metrics before filtering: A X 80; B Y 20.
WITH t(d,p,a) AS (VALUES('A','X',40),('A','X',40),('A','Y',70),('B','X',10),('B','Y',20)),g AS (SELECT d,p,SUM(a) AS total FROM t GROUP BY d,p),r AS (SELECT *,DENSE_RANK() OVER(PARTITION BY d ORDER BY total DESC) AS rk FROM g) SELECT d,p,total FROM r WHERE rk=1 ORDER BY d;

-- Duplicate classification: A,3,2.
WITH t(id,k,v) AS (VALUES(1,'A','x'),(2,'A','x'),(3,'A','y'),(4,'B','z')) SELECT k,COUNT(*) AS n,COUNT(DISTINCT v) AS known_versions FROM t GROUP BY k HAVING COUNT(*)>1;

-- Flag all duplicate records versus excess records: 1:3,1; 2:3,2; 3:3,3. Excess IDs 2,3.
WITH t(id,k) AS (VALUES(1,'A'),(2,'A'),(3,'A'),(4,'B')),r AS (SELECT *,COUNT(*) OVER(PARTITION BY k) AS n,ROW_NUMBER() OVER(PARTITION BY k ORDER BY id) AS rn FROM t) SELECT id,n,rn FROM r WHERE n>1 ORDER BY id;

-- Deterministic survivor selection: 3 A; 4 B.
WITH t(id,k,quality,ts) AS (VALUES(1,'A',1,'2026-01-02'),(2,'A',2,'2026-01-01'),(3,'A',2,'2026-01-01'),(4,'B',1,'2026-01-03')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY quality DESC,ts DESC,id DESC) AS rn FROM t) SELECT id,k FROM r WHERE rn=1 ORDER BY k;

-- Latest and earliest records: 3 A corrected; 4 B unknown (fallback policy).
WITH t(id,k,ts,v) AS (VALUES(1,'A','2026-01-01','old'),(2,'A','2026-01-02','new'),(3,'A','2026-01-02','corrected'),(4,'B',NULL,'unknown')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC NULLS LAST,id DESC) AS rn FROM t) SELECT id,k,v FROM r WHERE rn=1 ORDER BY k;

-- Latest record versus latest qualifying record: B only.
WITH t(id,k,ts,s) AS (VALUES(1,'A',1,'active'),(2,'A',2,'closed'),(3,'B',1,'active')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC,id DESC) AS rn FROM t) SELECT k FROM r WHERE rn=1 AND s='active';

-- Retrieve first and last attributes together: A z,a; B m,m.
WITH t(id,k,ts,v) AS (VALUES(1,'A',1,'z'),(2,'A',2,'a'),(3,'B',1,'m')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts,id) AS first_rn,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC,id DESC) AS last_rn FROM t) SELECT k,MAX(CASE WHEN first_rn=1 THEN v END),MAX(CASE WHEN last_rn=1 THEN v END) FROM r GROUP BY k ORDER BY k;

-- Safe duplicate deletion: After deletion IDs 2,3; rollback restores fixture before cleanup.
CREATE TEMP TABLE IF NOT EXISTS dedup_demo13(id INTEGER PRIMARY KEY,k TEXT NOT NULL,ts INTEGER NOT NULL); DELETE FROM dedup_demo13; INSERT INTO dedup_demo13 VALUES(1,'A',1),(2,'A',2),(3,'B',1); SAVEPOINT dedup_demo13_sp; WITH r AS (SELECT id,ROW_NUMBER() OVER(PARTITION BY k ORDER BY ts DESC,id DESC) AS rn FROM dedup_demo13) DELETE FROM dedup_demo13 WHERE id IN (SELECT id FROM r WHERE rn>1); SELECT * FROM dedup_demo13 ORDER BY id; ROLLBACK TO dedup_demo13_sp; RELEASE dedup_demo13_sp; DROP TABLE dedup_demo13;

-- Prevent duplicate keys: A,2,new.
CREATE TEMP TABLE IF NOT EXISTS upsert_demo13(k TEXT NOT NULL UNIQUE,version INTEGER NOT NULL,v TEXT); DELETE FROM upsert_demo13; INSERT INTO upsert_demo13 VALUES('A',2,'new'); INSERT INTO upsert_demo13 VALUES('A',1,'stale') ON CONFLICT(k) DO UPDATE SET version=excluded.version,v=excluded.v WHERE excluded.version>upsert_demo13.version; SELECT * FROM upsert_demo13; DROP TABLE upsert_demo13;

-- Rank gaps and adjacent distinct levels: 100,1,NULL; 90,2,10; 80,3,10.
WITH t(s) AS (VALUES(100),(100),(90),(80),(80)),d AS (SELECT DISTINCT s FROM t),r AS (SELECT s,DENSE_RANK() OVER(ORDER BY s DESC) AS rk,LAG(s) OVER(ORDER BY s DESC) AS prev FROM d) SELECT s,rk,prev-s AS gap FROM r ORDER BY rk;

-- Deduplication versus reconciliation: IDs 1,2 for review.
WITH t(id,k,v) AS (VALUES(1,'A','x'),(2,'A','y'),(3,'B','z')),g AS (SELECT k,COUNT(*) AS n FROM t GROUP BY k) SELECT t.* FROM t JOIN g USING(k) WHERE g.n>1 ORDER BY id;


-- Supplement — Pagination and sampling
-- LIMIT and OFFSET: 4,5,6.
WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6),(7)) SELECT id FROM t ORDER BY id LIMIT 3 OFFSET 3;

-- Deep offset and page counts: 7 rows,3 pages.
WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6),(7)) SELECT COUNT(*) AS n,(COUNT(*)+3-1)/3 AS pages FROM t;

-- ROW_NUMBER pagination: 4,5,6 each total 7.
WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6),(7)),r AS (SELECT id,ROW_NUMBER() OVER(ORDER BY id) AS rn,COUNT(*) OVER() AS total FROM t) SELECT id,total FROM r WHERE rn BETWEEN 4 AND 6 ORDER BY rn;

-- Keyset pagination: 40,80.
WITH t(id) AS (VALUES(10),(20),(40),(80),(90)) SELECT id FROM t WHERE id>20 ORDER BY id LIMIT 2;

-- Composite cursor and ties: 2,3.
WITH t(id,ts) AS (VALUES(1,'2026-01-01'),(2,'2026-01-01'),(3,'2026-01-02'),(4,'2026-01-02')) SELECT id FROM t WHERE (ts,id)>('2026-01-01',1) ORDER BY ts,id LIMIT 2;

-- Mixed direction and nullable keys: 2,3.
WITH t(id,s) AS (VALUES(1,100),(2,100),(3,90),(4,80),(5,NULL)) SELECT id FROM t WHERE s IS NOT NULL AND (s<100 OR (s=100 AND id>1)) ORDER BY s DESC,id ASC LIMIT 2;

-- Previous page and has_more: 3,4.
WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6)),p AS (SELECT id FROM t WHERE id<5 ORDER BY id DESC LIMIT 2) SELECT id FROM p ORDER BY id;

-- Concurrent changes and cursor contract: 3,4; bound excludes id6.
WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6)) SELECT id FROM t WHERE id>2 AND id<=5 ORDER BY id LIMIT 2;

-- Batch processing and checkpoints: 5,C.
WITH t(seq,k) AS (VALUES(1,'A'),(2,'B'),(5,'C'),(6,'D')) SELECT seq,k FROM t WHERE seq>2 AND seq<=5 ORDER BY seq LIMIT 100;

-- Random fixed-size sample: 3,3; selected IDs vary.
WITH t(id) AS (VALUES(1),(2),(3),(4),(5)),s AS (SELECT id FROM t ORDER BY RANDOM(),id LIMIT 3) SELECT COUNT(*),COUNT(DISTINCT id) FROM s;

-- Approximate Bernoulli sample: Variable sample, approximately 9.96% inclusion.
WITH t(id) AS (VALUES(1),(2),(3),(4),(5)) SELECT id FROM t WHERE (RANDOM() & 1023)<102 ORDER BY id;

-- Deterministic sampling and buckets: 5,10.
WITH t(id) AS (VALUES(1),(2),(3),(4),(5),(6),(7),(8),(9),(10)) SELECT id FROM t WHERE id%5=0 ORDER BY id;

-- Stratified fixed-count sampling: A:2,B:1; identities vary.
WITH t(id,g) AS (VALUES(1,'A'),(2,'A'),(3,'A'),(4,'B')),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY g ORDER BY RANDOM(),id) AS rn FROM t) SELECT g,COUNT(*) FROM r WHERE rn<=2 GROUP BY g ORDER BY g;

-- Weighted sampling concept: 3 for fixed illustrative U; requires LN support, actual sample needs independent U.
WITH t(id,w,u) AS (VALUES(1,2.0,0.5),(2,1.0,0.5),(3,4.0,0.5)) SELECT id FROM t WHERE w>0 ORDER BY -LN(u)/w,id LIMIT 1;

-- Sampling bias and validation: 1 selected entity, variable number of events.
WITH e(id,k) AS (VALUES(1,'A'),(2,'A'),(3,'A'),(4,'B')),keys AS (SELECT DISTINCT k FROM e),s AS (SELECT k FROM keys ORDER BY RANDOM(),k LIMIT 1) SELECT COUNT(DISTINCT e.k) FROM e JOIN s USING(k);

-- Index and pagination plan: Plan varies; candidate matching index; result would be IDs 2,3.
CREATE TEMP TABLE page13_demo(id INTEGER PRIMARY KEY,ts TEXT NOT NULL,status TEXT NOT NULL); INSERT INTO page13_demo VALUES(1,'2026-01-01','paid'),(2,'2026-01-01','paid'),(3,'2026-01-02','paid'); CREATE INDEX page13_idx ON page13_demo(status,ts,id); EXPLAIN QUERY PLAN SELECT id,ts FROM page13_demo WHERE status='paid' AND (ts,id)>('2026-01-01',1) ORDER BY ts,id LIMIT 2; DROP TABLE page13_demo;
