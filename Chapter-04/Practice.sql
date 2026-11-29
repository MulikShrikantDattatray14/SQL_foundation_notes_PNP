-- Chapter 4: use a fresh SQLite database. Synthetic data, not the lecture's original CSV.
CREATE TABLE customers (
 customer_id INTEGER PRIMARY KEY,
 first_name TEXT, last_name TEXT, city TEXT, country TEXT, phone_number TEXT
);
-- Alternatively import customers.csv into the empty table with .import --csv --skip 1 customers.csv customers
-- Do not execute the following INSERT as well if using that import.
INSERT INTO customers VALUES
(101, 'Aarav', 'Sharma', 'New York', 'United States', '0000000001'),
(102, 'Emma', 'Wilson', 'Chicago', 'United States', '0000000002'),
(103, 'Olivia', 'Brown', 'Dublin', 'Ireland', '0000000003'),
(104, 'Gabriel', 'Smith', 'Brisbane', 'Australia', '0000000004'),
(105, 'Elizabeth', 'Taylor', 'Austin', 'United States', '0000000005'),
(106, 'Anna', 'Davis', 'Brussels', 'Belgium', '0000000006'),
(107, 'David', 'Miller', 'Melbourne', 'Australia', '0000000007'),
(108, 'Sarah', 'Clark', 'New York', 'United States', '0000000008'),
(109, 'Daniel', 'Martin', 'Chicago', 'United States', '0000000009'),
(110, 'Alice', 'Thomas', 'Dublin', 'Ireland', '0000000010'),
(111, 'Omar', 'Khan', 'Brussels', 'Belgium', '0000000011'),
(112, 'Sophia', 'White', 'Brisbane', 'Australia', '0000000012');
SELECT * FROM customers;
PRAGMA table_info(customers);
SELECT COUNT(*) AS total_customers FROM customers;
SELECT first_name, last_name, phone_number FROM customers;
SELECT * FROM customers WHERE country = 'United States';
SELECT * FROM customers WHERE customer_id > 105;
SELECT * FROM customers WHERE city = 'New York' AND country = 'Australia';
SELECT * FROM customers WHERE city = 'New York' AND country = 'United States';
SELECT * FROM customers WHERE city = 'New York' OR country = 'Australia';
SELECT * FROM customers WHERE city = 'New York' OR city = 'Chicago' OR city = 'Dublin';
SELECT * FROM customers WHERE customer_id >= 103 AND customer_id <= 108;
SELECT * FROM customers WHERE (city = 'New York' OR city = 'Chicago') AND country = 'United States';
SELECT * FROM customers WHERE city = 'Chicago' OR city = 'New York' OR city = 'Austin' OR city = 'Brussels' OR city = 'Dublin' OR city = 'Brisbane';
SELECT * FROM customers WHERE city IN ('Chicago','New York','Austin','Brussels','Dublin','Brisbane');
SELECT * FROM customers WHERE customer_id IN (101,105,109);
SELECT * FROM customers WHERE city NOT IN ('Chicago','New York','Austin','Brussels');
SELECT * FROM customers WHERE city NOT IN ('Chicago', NULL);
SELECT * FROM customers WHERE city NOT IN ('Chicago') OR city IS NULL;
SELECT * FROM customers WHERE first_name LIKE 'A%';
SELECT * FROM customers WHERE first_name LIKE '%a';
SELECT * FROM customers WHERE first_name LIKE 'A%b';
SELECT * FROM customers WHERE first_name LIKE 'A%a';
SELECT * FROM customers WHERE first_name LIKE '_a%';
SELECT * FROM customers WHERE first_name LIKE '__a%';
SELECT * FROM customers WHERE first_name LIKE '%a_';
SELECT * FROM customers WHERE first_name LIKE '%a__';
SELECT * FROM customers WHERE first_name LIKE '____';
SELECT * FROM customers WHERE first_name LIKE '%ab%';
SELECT 'Anna' LIKE 'a%';
SELECT * FROM customers WHERE LOWER(first_name) LIKE 'a%';
SELECT * FROM customers WHERE LOWER(first_name) GLOB '[aeiou]*[aeiou]';
SELECT * FROM customers
WHERE LOWER(SUBSTR(first_name,1,1)) IN ('a','e','i','o','u')
AND LOWER(SUBSTR(first_name,-1,1)) IN ('a','e','i','o','u');
SELECT * FROM customers
WHERE (first_name LIKE 'a%' OR first_name LIKE 'e%' OR first_name LIKE 'i%' OR first_name LIKE 'o%' OR first_name LIKE 'u%')
AND (first_name LIKE '%a' OR first_name LIKE '%e' OR first_name LIKE '%i' OR first_name LIKE '%o' OR first_name LIKE '%u');
SELECT * FROM customers WHERE first_name NOT LIKE 'A%';
SELECT * FROM customers
WHERE LOWER(SUBSTR(first_name,1,1)) GLOB '[bcdfghjklmnpqrstvwxyz]'
AND LOWER(SUBSTR(first_name,-1,1)) GLOB '[bcdfghjklmnpqrstvwxyz]';
SELECT '50%' LIKE '50!%' ESCAPE '!';
CREATE TABLE orders (order_id INTEGER PRIMARY KEY, total_amount INTEGER);
INSERT INTO orders VALUES (1,100),(2,200),(3,300),(4,400),(5,NULL);
SELECT COUNT(*) AS total_orders, COUNT(total_amount) AS known_amounts,
SUM(total_amount) AS total_sales, AVG(total_amount) AS average_amount,
MIN(total_amount) AS minimum_amount, MAX(total_amount) AS maximum_amount
FROM orders;
SELECT COUNT(*), SUM(total_amount) FROM orders WHERE total_amount > 200;
SELECT COUNT(*), SUM(total_amount), AVG(total_amount), MIN(total_amount), MAX(total_amount) FROM orders WHERE 0;


-- Lecture 14 supplement
WITH items(order_id,item,amount) AS (VALUES (1,'iPhone',100),(1,'Tablet',50),(1,'MacBook',30))
SELECT COUNT(*),COUNT(order_id),COUNT(DISTINCT order_id),SUM(amount) FROM items;
WITH ids(id) AS (VALUES (1),(1),(2),(NULL)) SELECT COUNT(*),COUNT(id),COUNT(DISTINCT id) FROM ids;
WITH cities(city) AS (VALUES ('Mumbai'),('Delhi'),('Pune')) SELECT MIN(city),MAX(city) FROM cities;
WITH dates(d) AS (VALUES ('2026-01-10'),('2026-03-15'),('2026-02-20')) SELECT MIN(d),MAX(d) FROM dates;
WITH amounts(x) AS (VALUES (1.5),(2.5)) SELECT SUM(x),AVG(x) FROM amounts;


-- Mathematical and statistical supplement
SELECT ABS(-25),ROUND(12.567,2),CAST(-4.2 AS INTEGER),5.5%2,((-7%3)+3)%3;
SELECT (103/10)+(103%10<>0),SIGN(-25);
SELECT SQLITE_COMPILEOPTION_USED('ENABLE_MATH_FUNCTIONS');
-- Optional math functions (uncomment if supported):
-- SELECT FLOOR(-4.2),CEIL(-4.2),MOD(5.5,2),POWER(2,3),SQRT(81),SQRT(-1),LN(1),LOG(100),EXP(0);
WITH data(x) AS (VALUES(10),(20),(20),(30),(120)) SELECT AVG(x) FROM data;
WITH data(g,x) AS (VALUES('A',10),('A',20),('A',30),('B',10),('B',40)),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY g ORDER BY x) AS rn,COUNT(*) OVER(PARTITION BY g) AS n FROM data WHERE x IS NOT NULL) SELECT g,AVG(x) AS median FROM r WHERE rn IN ((n+1)/2,(n+2)/2) GROUP BY g;
WITH data(x) AS (VALUES(10),(20),(30),(40)),r AS (SELECT x,CUME_DIST() OVER(ORDER BY x) AS cd FROM data WHERE x IS NOT NULL) SELECT MIN(x) AS p75_nearest FROM r WHERE cd>=.75;
WITH data(x) AS (VALUES(10),(20),(30),(40)),r AS (SELECT x,ROW_NUMBER() OVER(ORDER BY x) AS rn,COUNT(*) OVER() AS n FROM data WHERE x IS NOT NULL),h AS (SELECT *, .75*(n-1) AS pos FROM r),b AS (SELECT MAX(CASE WHEN rn=CAST(pos AS INTEGER)+1 THEN x END) AS lo,MAX(CASE WHEN rn=MIN(CAST(pos AS INTEGER)+2,n) THEN x END) AS hi,MAX(pos-CAST(pos AS INTEGER)) AS f FROM h) SELECT lo+(hi-lo)*f AS p75_cont FROM b;
WITH data(x) AS (VALUES(2),(4),(6),(8)),stats AS (SELECT AVG(x) AS mu FROM data),dev AS (SELECT (x-mu)*(x-mu) AS sq FROM data CROSS JOIN stats WHERE x IS NOT NULL) SELECT AVG(sq) AS var_pop,SUM(sq)/NULLIF(COUNT(*)-1,0) AS var_samp FROM dev;
-- Optional math functions: SELECT SQRT(5),SQRT(20.0/3);
WITH data(x) AS (VALUES(10),(12),(13),(14),(100)),r AS (SELECT x,ROW_NUMBER() OVER(ORDER BY x) AS rn,COUNT(*) OVER() AS n FROM data),p AS (SELECT .25 AS q UNION ALL SELECT .75),h AS (SELECT r.*,q,q*(n-1) AS pos FROM r CROSS JOIN p),b AS (SELECT q,MAX(CASE WHEN rn=CAST(pos AS INTEGER)+1 THEN x END) AS lo,MAX(CASE WHEN rn=MIN(CAST(pos AS INTEGER)+2,n) THEN x END) AS hi,MAX(pos-CAST(pos AS INTEGER)) AS f FROM h GROUP BY q),quartiles AS (SELECT MAX(CASE WHEN q=.25 THEN lo+(hi-lo)*f END) AS q1,MAX(CASE WHEN q=.75 THEN lo+(hi-lo)*f END) AS q3 FROM b) SELECT x,q1,q3,x<q1-1.5*(q3-q1) OR x>q3+1.5*(q3-q1) AS outlier FROM data CROSS JOIN quartiles ORDER BY x;
