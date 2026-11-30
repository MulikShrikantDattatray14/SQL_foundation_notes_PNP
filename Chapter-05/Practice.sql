-- Chapter 5: run on a fresh SQLite database. Synthetic dataset.
CREATE TABLE hackers (id INTEGER PRIMARY KEY, rank INTEGER, name TEXT, score REAL, time TEXT, currency TEXT, country TEXT);
INSERT INTO hackers VALUES
(1, 1, 'Anita Rao1008', 980, '10:00', 'INR', 'India'),
(2, 2, 'Abhishek12', 950, '10:05', 'INR', 'India'),
(3, 3, 'Tarun Maya11', 920, '10:10', 'INR', 'India'),
(4, 4, 'Aasha987', 900, '10:15', 'INR', 'India'),
(5, 5, 'Gabriel23', 880, '10:20', 'USD', 'USA'),
(6, 6, 'Aaron56', 850, '10:25', 'USD', 'USA'),
(7, 7, 'Neha', 830, '10:30', 'INR', 'India'),
(8, 8, 'Saara42', 810, '10:35', 'GBP', 'UK');
SELECT * FROM hackers;
PRAGMA table_info(hackers);
SELECT COUNT(*) FROM hackers;
SELECT TRIM('   Mulik Shrikant Dattatray    '), LTRIM('   Mulik Shrikant Dattatray    '), RTRIM('   Mulik Shrikant Dattatray    ');
SELECT '  Mulik Shrikant Dattatray  ' = 'Mulik Shrikant Dattatray', TRIM('  Mulik Shrikant Dattatray  ') = 'Mulik Shrikant Dattatray';
SELECT UPPER('Abhimanyu'), LOWER('Abhimanyu') AS small_case, LOWER(TRIM('   INDIA   '));
SELECT name AS original_name, UPPER(name) AS capital_name, LOWER(name) AS small_case FROM hackers;
SELECT * FROM hackers WHERE LOWER(country) = 'india';
-- Requires SQLite math functions: uncomment if available.
-- SELECT FLOOR(105.87), FLOOR(105.99), FLOOR(-105.87);
-- SELECT FLOOR(-10.87), CAST(-10.87 AS INTEGER), ROUND(-10.87);
SELECT RANDOM(), ABS(RANDOM()) % 2, ABS(RANDOM()) % 10 + 1;
SELECT * FROM hackers ORDER BY RANDOM() LIMIT 1;
SELECT TYPEOF(123), TYPEOF('123'), CAST('123' AS INTEGER), CAST(149.456 AS INTEGER), CAST(149 AS REAL), CAST(149.456 AS TEXT);
SELECT CAST('Abhishek' AS INTEGER), CAST('123abc' AS INTEGER), CAST('abc123' AS INTEGER), CAST(-149.456 AS INTEGER), CAST(NULL AS INTEGER);
CREATE TABLE class_two (class_id TEXT);
INSERT INTO class_two VALUES ('123'), ('123abc'), ('abc'), (' 42 '), (''), (NULL);
SELECT CAST(TRIM(class_id) AS INTEGER) FROM class_two WHERE TRIM(class_id) <> '' AND TRIM(class_id) NOT GLOB '*[^0-9]*';
SELECT COALESCE('Abhishek',NULL,123), COALESCE(NULL,123,'Abhishek'), COALESCE(NULL,NULL,NULL), COALESCE(NULL,0,100), COALESCE(NULL,'','Unknown');
SELECT IFNULL(NULL,'Promise'), IFNULL('Rahul','Unknown'), COALESCE(NULLIF(TRIM('   '),''),'Unknown');
CREATE TABLE customer_contacts (customer_id INTEGER PRIMARY KEY, primary_phone TEXT, alternate_phone TEXT);
INSERT INTO customer_contacts VALUES (101,'0000000101',NULL),(102,NULL,'0000000102'),(103,NULL,NULL);
SELECT customer_id, COALESCE(primary_phone,alternate_phone,'Not Available') AS contact_number FROM customer_contacts;
SELECT 7 % 2, 30 % 4, 8 % 2;
-- Expected IDs 4,6,8.
SELECT * FROM hackers WHERE name LIKE '%aa%' AND id % 2 = 0;
SELECT SUBSTR('Mulik Shrikant Dattatray123',1,24), SUBSTR('Mulik Shrikant Dattatray123',25,1), SUBSTR('Mulik Shrikant Dattatray123',-3);
SELECT INSTR('Mulik Shrikant Dattatray123','1'), INSTR('Mulik Shrikant Dattatray123','9'), INSTR('Data Engineering','Engineering');
-- Suffix-removal solution: expected IDs 1,3,4,7,8.
WITH cleaned AS (
 SELECT *, TRIM(RTRIM(TRIM(name),'0123456789')) AS clean_name FROM hackers
)
SELECT * FROM cleaned WHERE LOWER(SUBSTR(clean_name,-1,1)) IN ('a','e','i','o','u');
-- First-digit solution: expected same IDs for this dataset.
WITH RECURSIVE positions(id,name,pos) AS (
 SELECT id,name,1 FROM hackers WHERE LENGTH(name)>0
 UNION ALL
 SELECT id,name,pos+1 FROM positions
 WHERE pos<LENGTH(name) AND SUBSTR(name,pos,1) NOT GLOB '[0-9]'
), digit_positions AS (
 SELECT id, MIN(CASE WHEN SUBSTR(name,pos,1) GLOB '[0-9]' THEN pos END) AS first_digit
 FROM positions GROUP BY id
), cleaned AS (
 SELECT h.*,d.first_digit,TRIM(CASE WHEN d.first_digit IS NULL THEN h.name ELSE SUBSTR(h.name,1,d.first_digit-1) END) AS clean_name
 FROM hackers h LEFT JOIN digit_positions d ON h.id=d.id
)
SELECT * FROM cleaned WHERE LOWER(SUBSTR(clean_name,-1,1)) IN ('a','e','i','o','u');


-- Lecture 14 supplement
SELECT CAST(1 AS TEXT)||CAST(2 AS TEXT),CAST(CAST(1 AS TEXT)||CAST(2 AS TEXT) AS INTEGER),1+2;
WITH RECURSIVE rev(rest,result) AS (SELECT 'Mulik Shrikant Dattatray','' UNION ALL SELECT SUBSTR(rest,2),SUBSTR(rest,1,1)||result FROM rev WHERE LENGTH(rest)>0)
SELECT result FROM rev WHERE rest='';


-- Advanced NULL supplement (self-contained CTEs)
SELECT NULL=NULL,NULL<>NULL,NULL IS NULL,NULL IS NOT NULL,10 IS NULL,NOT NULL;
WITH v(x) AS (VALUES(1),(0),(NULL)) SELECT a.x,b.x,a.x AND b.x,a.x OR b.x,NOT a.x FROM v a CROSS JOIN v b;
SELECT 10+NULL, 'a'||NULL,TYPEOF(NULL),MAX(10,NULL),CASE NULL WHEN NULL THEN 1 ELSE 0 END,CASE WHEN NULL IS NULL THEN 1 ELSE 0 END;
SELECT 2 IN (1,NULL),1 IN (1,NULL),2 NOT IN (1,NULL),NULL IN (),NULL NOT IN (),EXISTS(SELECT NULL);
WITH customers(id) AS (VALUES(1),(2),(3),(NULL)),orders(id,status) AS (VALUES(1,'Completed'),(2,'Pending'),(NULL,'Completed')) SELECT c.id FROM customers c WHERE c.id IS NOT NULL AND NOT EXISTS(SELECT 1 FROM orders o WHERE o.id=c.id AND o.status='Completed') ORDER BY c.id;
WITH customers(id) AS (VALUES(1),(2),(3)),orders(id) AS (VALUES(1),(NULL)) SELECT id FROM customers WHERE id NOT IN (SELECT id FROM orders);
WITH customers(id) AS (VALUES(1),(2)),orders(order_id,customer_id,note) AS (VALUES(10,1,NULL)) SELECT c.id FROM customers c LEFT JOIN orders o ON o.customer_id=c.id WHERE o.order_id IS NULL;
WITH t(x) AS (VALUES(10),(NULL),(0),(10)) SELECT COUNT(*),COUNT(x),COUNT(DISTINCT x),COUNT(*)-COUNT(x),AVG(x),AVG(COALESCE(x,0)) FROM t;
WITH t(x) AS (SELECT 1 WHERE 0) SELECT SUM(x),SUM(COALESCE(x,0)),COALESCE(SUM(x),0),COUNT(*) FROM t;
WITH t(a,b) AS (VALUES(10,NULL),(NULL,20),(5,5)) SELECT SUM(a+b),SUM(a)+SUM(b),SUM(COALESCE(a,0)+COALESCE(b,0)) FROM t;
WITH t(id,old_value,new_value) AS (VALUES(1,'A','A'),(2,'A',NULL),(3,NULL,'B'),(4,NULL,NULL),(5,'A','B')) SELECT id FROM t WHERE old_value IS NOT new_value ORDER BY id;
WITH t(email,phone) AS (VALUES('   ','123'),(NULL,NULL),('a@example.com','123')) SELECT COALESCE(NULLIF(TRIM(email),''),NULLIF(TRIM(phone),''),'Unavailable') FROM t;
WITH t(x) AS (VALUES(NULL),(NULL),(1),(1)) SELECT x,COUNT(*) FROM t GROUP BY x ORDER BY x;
WITH t(x) AS (VALUES(NULL),(1),(NULL),(2)) SELECT DISTINCT x FROM t ORDER BY x NULLS LAST;
