-- Chapter 11: fresh SQLite database. Reconstructed practice data.
CREATE TABLE set_a(id INTEGER);
CREATE TABLE set_b(id INTEGER);
INSERT INTO set_a VALUES(1),(2),(2),(3),(4);
INSERT INTO set_b VALUES(2),(3),(3),(4),(5);
SELECT id FROM set_a UNION SELECT id FROM set_b ORDER BY id;
SELECT id FROM set_a UNION ALL SELECT id FROM set_b ORDER BY id;
SELECT id FROM set_a INTERSECT SELECT id FROM set_b ORDER BY id;
SELECT id FROM set_a EXCEPT SELECT id FROM set_b ORDER BY id;
SELECT id FROM set_b EXCEPT SELECT id FROM set_a ORDER BY id;
SELECT 25 AS value UNION ALL SELECT 'Mumbai';
SELECT CAST(123 AS TEXT),CAST('123' AS INTEGER),CAST('ABC' AS INTEGER);
SELECT TYPEOF(CAST(123 AS TEXT)),TYPEOF(CAST('123' AS INTEGER));
CREATE TABLE pets(pet_id TEXT PRIMARY KEY,name TEXT,kind TEXT,age INTEGER);
CREATE TABLE owners(owner_id INTEGER PRIMARY KEY,name TEXT,city TEXT,zip_code INTEGER);
INSERT INTO pets VALUES ('P1','Mulik Shrikant Dattatray','Dog',9),('P2','Mulik Shrikant Dattatray','Dog',8),('P3','Mulik Shrikant Dattatray','Dog',9),('P4','Bella','Cat',4),('P5','Bruno','Dog',7),('P6','Angel','Dog',10);
INSERT INTO owners VALUES (101,'Mulik Shrikant Dattatray','Grand Rapids',49503),(102,'Priya','Grand Rapids',49504),(103,'Mulik Shrikant Dattatray','Grand Rapids',49503),(104,'Rahul','Detroit',48201);
-- First branch empty: only three Grand Rapids owner IDs.
SELECT pet_id FROM pets WHERE age>8 AND name LIKE 'B%' UNION ALL SELECT owner_id FROM owners WHERE city='Grand Rapids';
SELECT pet_id FROM pets WHERE age>8 AND name LIKE '%B' UNION ALL SELECT owner_id FROM owners WHERE city='Grand Rapids';
-- Mixed storage types allowed by SQLite.
SELECT pet_id FROM pets UNION ALL SELECT owner_id FROM owners WHERE city='Grand Rapids';
SELECT CAST(pet_id AS TEXT) AS identifier,'Pet' AS entity_type FROM pets UNION ALL SELECT CAST(owner_id AS TEXT),'Owner' FROM owners;
-- Expected distinct names 5, appended rows 9.
SELECT name FROM pets UNION SELECT name FROM owners WHERE city='Grand Rapids' ORDER BY name;
SELECT name FROM pets UNION ALL SELECT name FROM owners WHERE city='Grand Rapids' ORDER BY name;
SELECT name FROM pets GROUP BY name HAVING COUNT(name)>2 UNION SELECT name FROM owners WHERE city='Grand Rapids';
-- Full-tuple comparison; intentionally heterogeneous meaning.
SELECT name,kind,age FROM pets UNION SELECT name,city,zip_code FROM owners WHERE city='Grand Rapids';
SELECT name,kind AS description,age AS numeric_value FROM pets UNION ALL SELECT name,city,zip_code FROM owners;
SELECT name,kind,age FROM pets GROUP BY name,kind,age HAVING COUNT(*)>1;
SELECT name,kind,age FROM pets WHERE name IN (SELECT name FROM pets GROUP BY name HAVING COUNT(name)>2);
SELECT name FROM pets WHERE age>8 UNION SELECT name FROM owners WHERE city='Grand Rapids' UNION SELECT name FROM pets WHERE kind='Dog';
SELECT name,kind,age FROM pets INTERSECT SELECT name,city,zip_code FROM owners WHERE city='Grand Rapids';
SELECT name FROM pets WHERE age>8 AND name LIKE 'B%' INTERSECT SELECT name FROM owners;
-- SQLite left-to-right: result {2}; explicit grouping alternative yields {1,2}.
SELECT 1 AS id UNION SELECT 2 INTERSECT SELECT 2;
WITH B AS (SELECT 2 AS id INTERSECT SELECT 2) SELECT 1 AS id UNION SELECT id FROM B;
-- NULL/type comparisons
SELECT NULL AS id UNION SELECT NULL;
SELECT NULL AS id INTERSECT SELECT NULL;
SELECT NULL AS id EXCEPT SELECT NULL;
SELECT 1 AS id UNION SELECT '1';
SELECT 1 AS id UNION SELECT 1.0;
-- Interview status history: intended shipped IDs 1,2,5, delivered IDs include 1,2.
CREATE TABLE orders(order_id INTEGER NOT NULL,status TEXT,event_date TEXT);
INSERT INTO orders VALUES (1,'Shipped','2021-01-02'),(2,'Shipped','2021-01-02'),(3,'Delivered','2021-01-04'),(4,'Delivered','2021-01-03'),(5,'Shipped','2021-01-03'),(1,'Delivered','2021-01-05'),(2,'Delivered','2021-01-06');
SELECT order_id FROM orders WHERE status='Shipped' EXCEPT SELECT order_id FROM orders WHERE status='Delivered' ORDER BY order_id;
SELECT DISTINCT S.order_id FROM orders S WHERE S.status='Shipped' AND NOT EXISTS (SELECT 1 FROM orders D WHERE D.order_id=S.order_id AND D.status='Delivered');
SELECT DISTINCT order_id FROM orders WHERE status='Shipped' AND order_id NOT IN (SELECT order_id FROM orders WHERE status='Delivered' AND order_id IS NOT NULL);
-- Wrong: row-level status comparison returns 1,2,5.
SELECT DISTINCT order_id FROM orders WHERE status='Shipped' AND status<>'Delivered';
EXPLAIN QUERY PLAN SELECT name FROM pets UNION SELECT name FROM owners;
EXPLAIN QUERY PLAN SELECT name FROM pets UNION ALL SELECT name FROM owners;
