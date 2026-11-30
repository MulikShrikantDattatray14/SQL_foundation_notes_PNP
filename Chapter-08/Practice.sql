-- Chapter 8: run on a fresh SQLite database, SQLite 3.39+ for native RIGHT/FULL.
CREATE TABLE students(id INTEGER PRIMARY KEY,student_name TEXT,subject TEXT);
CREATE TABLE subjects(subject_id INTEGER PRIMARY KEY,student_id INTEGER,marks INTEGER);
INSERT INTO students VALUES (1,'Abhimanyu','Mathematics'),(2,'Mulik Shrikant Dattatray','Science'),(3,'Rahul','English'),(4,'Priya','Mathematics');
INSERT INTO subjects VALUES (101,1,85),(102,2,90),(103,3,75);
SELECT S.id,S.student_name,S.subject,T.marks FROM students S LEFT JOIN subjects T ON S.id=T.student_id;

CREATE TABLE A(ID INTEGER);
CREATE TABLE B(CID INTEGER);
INSERT INTO A VALUES (1),(2),(3),(4),(5),(9);
INSERT INTO B VALUES (1),(2),(3),(4),(5),(6),(7),(8);
-- Expected counts: 5,6,8,9.
SELECT A.ID,B.CID FROM A INNER JOIN B ON A.ID=B.CID;
SELECT A.ID,B.CID FROM A LEFT JOIN B ON A.ID=B.CID;
SELECT A.ID,B.CID FROM A RIGHT JOIN B ON A.ID=B.CID;
SELECT A.ID,B.CID FROM B LEFT JOIN A ON B.CID=A.ID;
SELECT A.ID,B.CID FROM A FULL OUTER JOIN B ON A.ID=B.CID;
EXPLAIN QUERY PLAN SELECT * FROM A JOIN B ON A.ID=B.CID;
-- Exact lecture duplicate-key dataset.
CREATE TABLE S(a INTEGER);
CREATE TABLE T(a INTEGER);
INSERT INTO S VALUES (1),(2),(3),(4),(5),(3),(3),(2),(1),(9);
INSERT INTO T VALUES (1),(2),(2),(3),(3),(7),(8),(9);
SELECT a,COUNT(*) AS frequency FROM S GROUP BY a ORDER BY a;
SELECT a,COUNT(*) AS frequency FROM T GROUP BY a ORDER BY a;
SELECT S.a,T.a FROM S INNER JOIN T ON S.a=T.a;
SELECT S.a,T.a FROM S LEFT JOIN T ON S.a=T.a;
SELECT S.a,T.a FROM S RIGHT JOIN T ON S.a=T.a;
SELECT S.a,T.a FROM S FULL OUTER JOIN T ON S.a=T.a;
SELECT 'INNER' AS join_type,COUNT(*) AS rows_returned FROM S INNER JOIN T ON S.a=T.a
UNION ALL SELECT 'LEFT',COUNT(*) FROM S LEFT JOIN T ON S.a=T.a
UNION ALL SELECT 'RIGHT',COUNT(*) FROM S RIGHT JOIN T ON S.a=T.a
UNION ALL SELECT 'FULL',COUNT(*) FROM S FULL OUTER JOIN T ON S.a=T.a;
-- Expected: 13,15,15,17.
SELECT COUNT(*) FROM S CROSS JOIN T; -- 80
SELECT COUNT(*) FROM S RIGHT JOIN T ON S.a=T.a WHERE S.a IS NOT NULL; -- 13
SELECT COUNT(*) FROM S LEFT JOIN T ON S.a=T.a WHERE T.a IS NOT NULL; -- 13
SELECT COUNT(*) FROM S FULL OUTER JOIN T ON S.a=T.a WHERE S.a IS NOT NULL AND T.a IS NOT NULL; -- 13
-- Full outer emulation, duplicates preserved; expected 17.
SELECT COUNT(*) FROM (
 SELECT S.a AS s_a,T.a AS t_a FROM S LEFT JOIN T ON S.a=T.a
 UNION ALL
 SELECT S.a,T.a FROM T LEFT JOIN S ON S.a=T.a WHERE S.a IS NULL
);
-- Supplement: NULL equality and duplicate unmatched rows.
CREATE TABLE U(k INTEGER);
CREATE TABLE V(k INTEGER);
INSERT INTO U VALUES (4),(4),(4),(NULL);
INSERT INTO V VALUES (NULL),(7);
SELECT COUNT(*) FROM U JOIN V ON U.k=V.k; -- 0
SELECT COUNT(*) FROM U FULL OUTER JOIN V ON U.k=V.k; -- 6
SELECT COUNT(*) FROM U JOIN V ON U.k IS V.k; -- 1

-- Synthetic e-commerce data, not original classroom dataset.
CREATE TABLE customers(customer_id INTEGER PRIMARY KEY,first_name TEXT,last_name TEXT);
CREATE TABLE orders(order_id INTEGER PRIMARY KEY,customer_id INTEGER REFERENCES customers(customer_id),order_date TEXT);
CREATE TABLE orderdetails(order_detail_id INTEGER PRIMARY KEY,order_id INTEGER REFERENCES orders(order_id),product_id INTEGER,quantity INTEGER);
INSERT INTO customers VALUES (1,'Abhimanyu','Patil'),(2,'Mulik Shrikant','Dattatray'),(3,'Rahul','Sharma');
INSERT INTO orders VALUES (101,1,'2021-02-05'),(102,2,'2021-02-06');
INSERT INTO orderdetails VALUES (1,101,4597,8),(2,101,501,2),(3,102,502,1);
SELECT * FROM customers C,orders O WHERE C.customer_id=O.customer_id;
SELECT * FROM customers C JOIN orders O ON C.customer_id=O.customer_id;
-- The unqualified column is ambiguous; intentionally commented.
-- SELECT customer_id FROM customers C JOIN orders O ON C.customer_id=O.customer_id;
SELECT C.customer_id AS customer_table_id,O.customer_id AS order_table_id FROM customers C JOIN orders O ON C.customer_id=O.customer_id;
SELECT * FROM customers LIMIT 2;
SELECT * FROM orders LIMIT 2;
SELECT * FROM orderdetails LIMIT 2;
SELECT C.first_name,C.last_name,O.order_date,OD.product_id,OD.quantity FROM customers C
JOIN orders O ON C.customer_id=O.customer_id JOIN orderdetails OD ON O.order_id=OD.order_id;
SELECT C.* FROM customers C LEFT JOIN orders O ON C.customer_id=O.customer_id WHERE O.customer_id IS NULL; -- Rahul


-- Supplement — Advanced JOIN cardinality and fanout prevention
-- CROSS JOIN and zero-filled combinations: A day1 30, remaining three 0; assumes absence means zero.
WITH stores(s) AS (VALUES('A'),('B')),days(d) AS (VALUES('2026-01-01'),('2026-01-02')),sales(s,d,amount) AS (VALUES('A','2026-01-01',10),('A','2026-01-01',20)),f AS (SELECT s,d,SUM(amount) AS total FROM sales GROUP BY s,d) SELECT stores.s,days.d,COALESCE(f.total,0) FROM stores CROSS JOIN days LEFT JOIN f ON f.s=stores.s AND f.d=days.d ORDER BY stores.s,days.d;

-- Composite join keys: A 1 10; B 1 20. Joining id alone yields four rows.
WITH o(tenant,id) AS (VALUES('A',1),('B',1)),d(tenant,id,amount) AS (VALUES('A',1,10),('B',1,20)) SELECT o.tenant,o.id,d.amount FROM o JOIN d ON o.tenant=d.tenant AND o.id=d.id ORDER BY o.tenant;

-- Multiple fact tables and fanout: 1: 200,60; 2: 0,0. Raw join gives 600,120.
WITH c(id) AS (VALUES(1),(2)),o(cid,amount) AS (VALUES(1,100),(1,100)),p(cid,amount) AS (VALUES(1,10),(1,20),(1,30)),oa AS (SELECT cid,SUM(amount) AS orders FROM o GROUP BY cid),pa AS (SELECT cid,SUM(amount) AS payments FROM p GROUP BY cid) SELECT c.id,COALESCE(oa.orders,0),COALESCE(pa.payments,0) FROM c LEFT JOIN oa ON c.id=oa.cid LEFT JOIN pa ON c.id=pa.cid ORDER BY c.id;

-- Join grain and cardinality audit: 1:2, 2:1, 3:0.
WITH a(id,k) AS (VALUES(1,10),(2,20),(3,30)),b(id,k) AS (VALUES(11,10),(12,10),(13,20)) SELECT a.id,COUNT(b.id) AS matches FROM a LEFT JOIN b ON a.k=b.k GROUP BY a.id ORDER BY a.id;

-- Bridge tables and allocation: X 250, Y 50.
WITH sales(id,amount) AS (VALUES(1,100),(2,200)),bridge(id,tag,w) AS (VALUES(1,'X',0.5),(1,'Y',0.5),(2,'X',1.0)) SELECT tag,SUM(amount*w) AS allocated FROM sales JOIN bridge USING(id) GROUP BY tag ORDER BY tag;

-- USING, NATURAL and join predicates: 1,a,b; NATURAL JOIN would return no rows here.
WITH a(k,v) AS (VALUES(1,'a')),b(k,v) AS (VALUES(1,'b')) SELECT a.k,a.v,b.v FROM a JOIN b USING(k);

-- Full reconciliation and NULL-safe matching: same,changed,deleted,inserted.
WITH a(id,v) AS (VALUES(1,'x'),(2,NULL),(3,'z')),b(id,v) AS (VALUES(1,'x'),(2,'y'),(4,'w')),k AS (SELECT id FROM a UNION SELECT id FROM b) SELECT k.id,CASE WHEN a.id IS NULL THEN 'inserted' WHEN b.id IS NULL THEN 'deleted' WHEN a.v IS NOT b.v THEN 'changed' ELSE 'same' END AS status FROM k LEFT JOIN a USING(id) LEFT JOIN b USING(id) ORDER BY k.id;

-- Join performance and correctness: Plan varies by version; inspect scans/searches.
EXPLAIN QUERY PLAN WITH a(k) AS (VALUES(1),(2)),b(k) AS (VALUES(1),(3)) SELECT * FROM a JOIN b ON a.k=b.k;


-- Supplement — Query optimisation and execution plans
-- Scan versus search: Normally SCAN before index.
CREATE TEMP TABLE opt08_orders(id INTEGER PRIMARY KEY,cid INTEGER,d TEXT,status TEXT,amount INTEGER); WITH RECURSIVE n(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM n WHERE i<1000) INSERT INTO opt08_orders SELECT i,i%100,DATE('2026-01-01','+'||(i%365)||' days'),CASE WHEN i%10=0 THEN 'pending' ELSE 'paid' END,i*10 FROM n; EXPLAIN QUERY PLAN SELECT * FROM opt08_orders WHERE cid=42;

-- Single-column index: Typically SEARCH using opt08_cid.
CREATE INDEX opt08_cid ON opt08_orders(cid); EXPLAIN QUERY PLAN SELECT * FROM opt08_orders WHERE cid=42;

-- Composite index and leftmost prefix: Typically covering SEARCH with cid and d bounds.
CREATE INDEX opt08_cda ON opt08_orders(cid,d,amount); EXPLAIN QUERY PLAN SELECT amount FROM opt08_orders WHERE cid=42 AND d>='2026-03-01' AND d<'2026-04-01';

-- Covering index and projection: First typically covering; second requires status from table.
EXPLAIN QUERY PLAN SELECT cid,d,amount FROM opt08_orders WHERE cid=42 ORDER BY d; EXPLAIN QUERY PLAN SELECT * FROM opt08_orders WHERE cid=42 ORDER BY d;

-- Sorting and index ordering: Second normally temporary B-tree for ORDER BY.
EXPLAIN QUERY PLAN SELECT id,d FROM opt08_orders WHERE cid=42 ORDER BY d; EXPLAIN QUERY PLAN SELECT id,amount FROM opt08_orders ORDER BY amount;

-- SARGability and date ranges: Range typically SEARCH; function typically scans.
CREATE INDEX opt08_date ON opt08_orders(d); EXPLAIN QUERY PLAN SELECT id FROM opt08_orders WHERE STRFTIME('%Y-%m',d)='2026-03'; EXPLAIN QUERY PLAN SELECT id FROM opt08_orders WHERE d>='2026-03-01' AND d<'2026-04-01';

-- Expression indexes: Typically SEARCH using expression index.
CREATE INDEX opt08_month ON opt08_orders(STRFTIME('%Y-%m',d)); EXPLAIN QUERY PLAN SELECT id FROM opt08_orders WHERE STRFTIME('%Y-%m',d)='2026-03';

-- Partial and unique indexes: Planner may choose partial index or other access path.
CREATE INDEX opt08_pending ON opt08_orders(d) WHERE status='pending'; EXPLAIN QUERY PLAN SELECT id FROM opt08_orders WHERE status='pending' AND d>='2026-03-01';

-- LIKE and text filtering: Prefix eligible for index range; suffix generally scan.
CREATE TEMP TABLE opt08_users(id INTEGER PRIMARY KEY,email TEXT); INSERT INTO opt08_users VALUES(1,'amit@example.com'),(2,'priya@example.com'); CREATE INDEX opt08_email ON opt08_users(email COLLATE NOCASE); EXPLAIN QUERY PLAN SELECT id FROM opt08_users WHERE email LIKE 'amit%'; EXPLAIN QUERY PLAN SELECT id FROM opt08_users WHERE email LIKE '%example.com';

-- Reading EXPLAIN QUERY PLAN: Typically scan and temporary grouping/sorting structures.
EXPLAIN QUERY PLAN SELECT status,COUNT(*) FROM opt08_orders GROUP BY status ORDER BY COUNT(*) DESC;

-- JOIN optimisation: Typically primary key lookup plus indexed orders search.
CREATE TEMP TABLE opt08_customers(cid INTEGER PRIMARY KEY); INSERT INTO opt08_customers VALUES(42),(43); EXPLAIN QUERY PLAN SELECT c.cid,o.amount FROM opt08_customers c JOIN opt08_orders o ON o.cid=c.cid WHERE c.cid=42;

-- EXISTS and preaggregation: 42,43.
SELECT c.cid FROM opt08_customers c WHERE EXISTS(SELECT 1 FROM opt08_orders o WHERE o.cid=c.cid AND o.amount>0) ORDER BY c.cid;

-- OR, UNION ALL and duplicate semantics: 1,2,3,4, same as OR.
WITH t(id,a,b) AS (VALUES(1,1,1),(2,1,0),(3,0,1),(4,NULL,1)) SELECT id FROM t WHERE a=1 UNION ALL SELECT id FROM t WHERE b=1 AND (a=1) IS NOT TRUE ORDER BY id;

-- Statistics and selectivity: Plan may change; inspect.
ANALYZE temp; EXPLAIN QUERY PLAN SELECT * FROM opt08_orders WHERE cid=42;

-- CTE and sorting tradeoffs: Typical indexed search; plan varies.
EXPLAIN QUERY PLAN WITH q AS (SELECT * FROM opt08_orders WHERE cid=42) SELECT SUM(amount) FROM q;

-- Benchmark and validation: Both counts equal (fixture: 93); cleanup.
SELECT COUNT(*) FROM opt08_orders WHERE STRFTIME('%Y-%m',d)='2026-03'; SELECT COUNT(*) FROM opt08_orders WHERE d>='2026-03-01' AND d<'2026-04-01'; DROP TABLE opt08_customers; DROP TABLE opt08_users; DROP TABLE opt08_orders;
