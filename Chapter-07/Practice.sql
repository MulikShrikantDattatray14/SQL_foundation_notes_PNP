-- Chapter 7: fresh SQLite database. All records are illustrative.
PRAGMA foreign_keys=ON;
CREATE TABLE customers(customer_id INTEGER PRIMARY KEY,first_name TEXT,last_name TEXT,country TEXT);
CREATE TABLE payments(payment_id INTEGER PRIMARY KEY,payment_type TEXT);
CREATE TABLE shippers(shipper_id INTEGER PRIMARY KEY,shipper_name TEXT);
CREATE TABLE category(category_id INTEGER PRIMARY KEY,category_name TEXT);
CREATE TABLE suppliers(supplier_id INTEGER PRIMARY KEY,supplier_name TEXT,country TEXT);
CREATE TABLE products(product_id INTEGER PRIMARY KEY,product_name TEXT,brand TEXT,category_id INTEGER REFERENCES category(category_id),supplier_id INTEGER REFERENCES suppliers(supplier_id));
CREATE TABLE orders(order_id INTEGER PRIMARY KEY,customer_id INTEGER REFERENCES customers(customer_id),order_date TEXT,amount INTEGER,payment_id INTEGER REFERENCES payments(payment_id),shipper_id INTEGER REFERENCES shippers(shipper_id));
CREATE TABLE orderdetails(order_detail_id INTEGER PRIMARY KEY,order_id INTEGER REFERENCES orders(order_id),product_id INTEGER REFERENCES products(product_id),quantity INTEGER);
CREATE TABLE fulfillment(order_id INTEGER PRIMARY KEY REFERENCES orders(order_id),fulfillment_type TEXT);
INSERT INTO customers VALUES (1,'Abhimanyu','Patil','India'),(2,'Mulik Shrikant','Dattatray','India'),(3,'Rahul','Sharma','USA'),(4,'Priya','Shah','India'),(5,'Rahul','Singh','India'),(6,'Neha','Patil','UK');
INSERT INTO payments VALUES (1,'Card'),(2,'UPI');
INSERT INTO shippers VALUES (1,'Demo Shipper');
INSERT INTO category VALUES (1,'Grocery'),(2,'Home');
INSERT INTO suppliers VALUES (1,'India Supplier A','India'),(2,'US Supplier','USA'),(3,'India Supplier B','India');
INSERT INTO products VALUES (501,'Rice','BB Royal',1,1),(502,'Milk','Amul',1,1),(503,'Bread','Fresho',1,2),(504,'Lamp','BB Home',2,3),(505,'Butter','Amul',1,1);
INSERT INTO orders VALUES
(101,1,'2021-02-01',500,1,1),(102,1,'2021-02-28 23:59:59',1000,2,1),
(103,3,'2021-02-15',800,1,1),(104,4,'2021-03-01',1200,2,1),
(105,1,'2021-05-01',600,1,1),(106,3,'2021-06-15',900,1,1),
(107,3,'2021-10-31 23:59:59',350,2,1),(108,4,'2021-11-01',150,2,1),
(109,5,'2021-10-01',100,1,1),(110,1,'2021-11-15',500,1,1);
INSERT INTO orderdetails VALUES
(1,101,501,2),(2,101,502,5),(3,101,505,2),(4,102,502,3),(5,103,503,1),
(6,103,502,1),(7,104,504,1),(8,105,501,1),(9,106,503,2),(10,107,503,1),(11,109,504,1),(12,110,501,1);
INSERT INTO fulfillment VALUES (101,'Ship to home'),(103,'Store pickup'),(105,'Ship to home');
-- Preview all eight classroom tables
SELECT * FROM customers LIMIT 1;
SELECT * FROM orders LIMIT 1;
SELECT * FROM orderdetails LIMIT 1;
SELECT * FROM products LIMIT 1;
SELECT * FROM category LIMIT 1;
SELECT * FROM payments LIMIT 1;
SELECT * FROM shippers LIMIT 1;
SELECT * FROM suppliers LIMIT 1;
-- Q1: expected customer IDs 2 and 6.
SELECT C.customer_id,C.first_name FROM customers C LEFT JOIN orders O ON C.customer_id=O.customer_id WHERE O.order_id IS NULL ORDER BY C.customer_id;
SELECT C.customer_id,C.first_name FROM customers C WHERE NOT EXISTS(SELECT 1 FROM orders O WHERE O.customer_id=C.customer_id) ORDER BY C.customer_id;
-- Q2: top customers, order counts 4,3,2,1 for IDs 1,3,4,5.
SELECT C.customer_id,C.first_name,COUNT(O.order_id) AS number_of_purchases
FROM customers C JOIN orders O ON C.customer_id=O.customer_id
GROUP BY C.customer_id,C.first_name ORDER BY number_of_purchases DESC,C.customer_id LIMIT 10;
-- Q3: February line count. Amul 4, BB Royal 1, Fresho 1.
SELECT P.brand,COUNT(*) AS number_of_purchases FROM orders O
JOIN orderdetails OD ON O.order_id=OD.order_id JOIN products P ON OD.product_id=P.product_id
WHERE O.order_date >= '2021-02-01' AND O.order_date < '2021-03-01'
GROUP BY P.brand ORDER BY number_of_purchases DESC,P.brand LIMIT 10;
-- Four-table variant and three measures.
SELECT P.brand,COUNT(*) AS purchase_lines,SUM(OD.quantity) AS units_sold,COUNT(DISTINCT O.order_id) AS distinct_orders
FROM customers C JOIN orders O ON C.customer_id=O.customer_id
JOIN orderdetails OD ON O.order_id=OD.order_id JOIN products P ON OD.product_id=P.product_id
WHERE STRFTIME('%m',O.order_date)='02' AND STRFTIME('%Y',O.order_date)='2021'
GROUP BY P.brand ORDER BY purchase_lines DESC,P.brand LIMIT 10;
SELECT P.brand,P.product_name,COUNT(*) AS number_of_purchases FROM orders O
JOIN orderdetails OD ON O.order_id=OD.order_id JOIN products P ON OD.product_id=P.product_id
WHERE O.order_date >= '2021-02-01' AND O.order_date < '2021-03-01'
GROUP BY P.brand,P.product_name ORDER BY number_of_purchases DESC,P.brand,P.product_name LIMIT 10;
-- Q4: same-country supplier associations, not proven completed deliveries.
-- Expected supplier 1: 4 distinct orders, supplier 2: 3, supplier 3: 2.
SELECT S.supplier_id,S.country,COUNT(DISTINCT O.order_id) AS associated_orders
FROM customers C JOIN orders O ON C.customer_id=O.customer_id
JOIN orderdetails OD ON O.order_id=OD.order_id JOIN products P ON OD.product_id=P.product_id
JOIN suppliers S ON P.supplier_id=S.supplier_id WHERE C.country=S.country
GROUP BY S.supplier_id,S.country ORDER BY associated_orders DESC,S.supplier_id;
-- Intentionally misleading country-only relationship: illustrates fanout.
SELECT C.customer_id,S.supplier_id FROM customers C JOIN suppliers S ON C.country=S.country;
-- Fulfillment and chained LEFT JOINs.
SELECT D.order_detail_id,D.order_id,F.fulfillment_type FROM orderdetails D LEFT JOIN fulfillment F ON D.order_id=F.order_id;
SELECT C.customer_id,O.order_id,OD.order_detail_id FROM customers C JOIN orders O ON C.customer_id=O.customer_id LEFT JOIN orderdetails OD ON O.order_id=OD.order_id;
SELECT C.customer_id,O.order_id,OD.order_detail_id FROM customers C LEFT JOIN orders O ON C.customer_id=O.customer_id LEFT JOIN orderdetails OD ON O.order_id=OD.order_id;
-- Preserve all customers with only February matches.
SELECT C.customer_id,COUNT(O.order_id) AS february_orders FROM customers C
LEFT JOIN orders O ON C.customer_id=O.customer_id AND O.order_date >= '2021-02-01' AND O.order_date < '2021-03-01'
GROUP BY C.customer_id ORDER BY C.customer_id;
-- Q5: May through October, expected IDs 1 and 5.
SELECT C.customer_id,C.first_name,COUNT(O.order_id) AS order_count FROM customers C
JOIN orders O ON C.customer_id=O.customer_id
WHERE O.order_date >= '2021-05-01' AND O.order_date < '2021-11-01'
GROUP BY C.customer_id,C.first_name HAVING COUNT(O.order_id)=1 ORDER BY C.customer_id;
-- Dynamic period, anchored to last order date, exclusive six-month-back day.
WITH bounds AS (SELECT DATE(MAX(order_date)) AS end_date FROM orders)
SELECT C.customer_id,COUNT(O.order_id) AS order_count
FROM customers C JOIN orders O ON C.customer_id=O.customer_id CROSS JOIN bounds B
WHERE O.order_date >= DATE(B.end_date,'-6 months','+1 day') AND O.order_date < DATE(B.end_date,'+1 day')
GROUP BY C.customer_id HAVING COUNT(O.order_id)=1;
PRAGMA foreign_key_check;


-- Supplement — Advanced JOIN interview patterns
-- Self joins: one row (employee Karan, manager Rahul); only Karan earns more than his manager.
WITH e(id,name,manager,salary) AS (VALUES(1,'Amit',NULL,150000),(2,'Rahul',1,90000),(3,'Priya',1,100000),(4,'Neha',2,60000),(5,'Karan',2,95000)) SELECT a.name,b.name FROM e a JOIN e b ON a.manager=b.id WHERE a.salary>b.salary;

-- Unique pairs and market basket: A B 2; A C 1; B C 1.
WITH lines(o,p) AS (VALUES(1,'A'),(1,'A'),(1,'B'),(2,'A'),(2,'B'),(2,'C')),d AS (SELECT DISTINCT o,p FROM lines) SELECT a.p,b.p,COUNT(*) FROM d a JOIN d b ON a.o=b.o AND a.p<b.p GROUP BY a.p,b.p ORDER BY a.p,b.p;

-- Semi join: 1,3.
WITH c(id) AS (VALUES(1),(2),(3)),o(cid) AS (VALUES(1),(1),(3),(NULL)) SELECT id FROM c WHERE EXISTS(SELECT 1 FROM o WHERE cid=c.id) ORDER BY id;

-- Anti join: 2,3.
WITH c(id) AS (VALUES(1),(2),(3)),o(cid,status) AS (VALUES(1,'paid'),(2,'pending'),(NULL,'paid')) SELECT id FROM c WHERE NOT EXISTS(SELECT 1 FROM o WHERE cid=c.id AND status='paid') ORDER BY id;

-- Non-equi range join: low,mid,high,NULL.
WITH p(id,price) AS (VALUES(1,99),(2,100),(3,500),(4,NULL)),b(label,lo,hi) AS (VALUES('low',0,100),('mid',100,500),('high',500,NULL)) SELECT p.id,b.label FROM p LEFT JOIN b ON p.price>=b.lo AND (p.price<b.hi OR b.hi IS NULL) ORDER BY p.id;

-- Temporal joins: old,new,NULL.
WITH e(id,k,ts) AS (VALUES(1,'A','2026-01-01'),(2,'A','2026-02-01'),(3,'B','2026-02-01')),h(k,v,start,end) AS (VALUES('A','old','2026-01-01','2026-02-01'),('A','new','2026-02-01',NULL)) SELECT e.id,h.v FROM e LEFT JOIN h ON e.k=h.k AND e.ts>=h.start AND (e.ts<h.end OR h.end IS NULL) ORDER BY e.id;

-- Nearest match: (1,1),(2,3).
WITH a(id,x) AS (VALUES(1,10),(2,20)),b(id,x) AS (VALUES(1,8),(2,12),(3,21)),r AS (SELECT a.id AS aid,b.id AS bid,ROW_NUMBER() OVER(PARTITION BY a.id ORDER BY ABS(a.x-b.x),b.id) AS rn FROM a LEFT JOIN b ON ABS(a.x-b.x)<=3) SELECT aid,bid FROM r WHERE rn=1 ORDER BY aid;
