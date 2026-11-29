-- Chapter 8: run on a fresh SQLite database, SQLite 3.39+ for native RIGHT/FULL.
CREATE TABLE students(id INTEGER PRIMARY KEY,student_name TEXT,subject TEXT);
CREATE TABLE subjects(subject_id INTEGER PRIMARY KEY,student_id INTEGER,marks INTEGER);
INSERT INTO students VALUES (1,'Abhimanyu','Mathematics'),(2,'Durgesh','Science'),(3,'Rahul','English'),(4,'Priya','Mathematics');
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
INSERT INTO customers VALUES (1,'Abhimanyu','Patil'),(2,'Durgesh','Yadav'),(3,'Rahul','Sharma');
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
