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
