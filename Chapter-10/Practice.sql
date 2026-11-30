-- Chapter 10: run on a fresh SQLite database. Synthetic examples.
CREATE TABLE customers(customer_id INTEGER PRIMARY KEY,first_name TEXT,last_name TEXT,email TEXT,date_entered TEXT);
INSERT INTO customers VALUES
(1,'Abhishek','Sharma','abc@xyz.in','2021-01-05'),
(2,'Mulik Shrikant','Dattatray','a@b.co','2021-01-10'),
(3,'Ishita','Agarwal','ishita@gmail.com','2021-01-15'),
(4,'Rahul','Patil','rahul@gmail.com','2021-02-01'),
(5,'Omkar','Joshi','omkar@gmail.com','2021-02-05'),
(6,'Priya','Shah','priya@gmail.com','2021-02-15'),
(7,'Esha','Mehta','esha@gmail.com','2021-03-05'),
(8,'Uday','Deshmukh','uday@gmail.com','2021-03-20');
SELECT CASE WHEN 2>3 THEN 'True' ELSE 'False' END AS result;
SELECT CASE WHEN 75>=75 THEN 'Distinction' WHEN 75>=40 THEN 'Pass' ELSE 'Fail' END AS grade;
SELECT *,CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN 'V' ELSE 'C' END AS flag FROM customers;
SELECT first_name,CASE WHEN UPPER(first_name) GLOB '[AEIOU]*' THEN 'V' ELSE 'C' END AS flag FROM customers;
SELECT email,LENGTH(email) AS email_length,CASE WHEN LENGTH(email)>10 THEN 'Long email' WHEN LENGTH(email)<10 THEN 'Short email' ELSE 'Medium email' END AS email_flag FROM customers;
SELECT *,CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN 'V' ELSE 'C' END AS name_flag,
 CASE WHEN LENGTH(email)>10 THEN 'Long email' WHEN LENGTH(email)<10 THEN 'Short email' ELSE 'Medium email' END AS email_flag FROM customers;
SELECT first_name,last_name,CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U')
 AND UPPER(SUBSTR(last_name,1,1)) IN ('A','E','I','O','U') THEN 'V' ELSE 'C' END AS flag FROM customers;
-- Row-level result: C=3, V=5.
SELECT flag,COUNT(customer_id) AS customer_count FROM (
 SELECT customer_id,CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN 'V' ELSE 'C' END AS flag FROM customers
) T GROUP BY flag ORDER BY flag;
-- Column-level result: 5,3.
SELECT COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN customer_id END) AS vowel_customers,
 COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) NOT IN ('A','E','I','O','U') THEN customer_id END) AS consonant_customers FROM customers;
-- COUNT zero mistake: 8 versus correct 5.
SELECT COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN 1 ELSE 0 END) AS incorrect_count,
 COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN 1 END) AS correct_count,
 SUM(CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN 1 ELSE 0 END) AS correct_sum FROM customers;
SELECT STRFTIME('%m',date_entered) AS month,
 COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN customer_id END) AS vowel_customers,
 COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) NOT IN ('A','E','I','O','U') THEN customer_id END) AS consonant_customers
FROM customers GROUP BY STRFTIME('%m',date_entered) ORDER BY month;
SELECT STRFTIME('%Y-%m',date_entered) AS year_month,
 COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN customer_id END) AS vowel_customers,
 COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) NOT IN ('A','E','I','O','U') THEN customer_id END) AS consonant_customers
FROM customers GROUP BY STRFTIME('%Y-%m',date_entered) ORDER BY year_month;
-- Q1: merchant payments. Merchant 1 amounts from lecture; other rows illustrative.
CREATE TABLE payment_data(transaction_date TEXT,merchant TEXT,amount INTEGER,payment_mode TEXT);
INSERT INTO payment_data VALUES ('2021-01-01','Merchant 1',150,'Cash'),('2021-01-02','Merchant 1',100,'Cash'),('2021-01-03','Merchant 1',500,'Online'),
('2021-01-01','Merchant 2',200,'Cash'),('2021-01-02','Merchant 2',300,'Online'),('2021-01-03','Merchant 2',400,'Online'),('2021-01-04','Merchant 3',600,'Online');
SELECT merchant,payment_mode,SUM(amount) AS total_amount FROM payment_data GROUP BY merchant,payment_mode ORDER BY merchant,payment_mode;
SELECT merchant,SUM(CASE WHEN payment_mode='Online' THEN amount ELSE 0 END) AS online,
 SUM(CASE WHEN payment_mode='Cash' THEN amount ELSE 0 END) AS cash
FROM payment_data GROUP BY merchant ORDER BY merchant;
SELECT merchant,SUM(CASE WHEN payment_mode='Online' THEN amount END) AS online,
 SUM(CASE WHEN payment_mode='Cash' THEN amount END) AS cash
FROM payment_data GROUP BY merchant ORDER BY merchant;
-- Q2: student marks. Only 1001 Math 85 stated; remaining marks illustrative.
CREATE TABLE students(student_id INTEGER,subject TEXT,marks INTEGER);
INSERT INTO students VALUES (1001,'English',75),(1001,'Math',85),(1001,'Science',90),(1002,'English',80),(1002,'Math',70),(1002,'Science',88);
SELECT student_id,AVG(CASE WHEN subject='Math' THEN marks ELSE 0 END) AS wrong_math_average FROM students GROUP BY student_id ORDER BY student_id;
SELECT student_id,SUM(CASE WHEN subject='English' THEN marks ELSE 0 END) AS english,
 SUM(CASE WHEN subject='Math' THEN marks ELSE 0 END) AS math,
 SUM(CASE WHEN subject='Science' THEN marks ELSE 0 END) AS science FROM students GROUP BY student_id ORDER BY student_id;
SELECT student_id,MAX(CASE WHEN subject='English' THEN marks END) AS english,
 MAX(CASE WHEN subject='Math' THEN marks END) AS math,
 MAX(CASE WHEN subject='Science' THEN marks END) AS science FROM students GROUP BY student_id ORDER BY student_id;
SELECT student_id,subject,COUNT(*) AS n FROM students GROUP BY student_id,subject HAVING COUNT(*)>1;
-- Supplement: isolate edge cases in separate table.
CREATE TABLE customer_edge_cases(first_name TEXT,email TEXT,date_entered TEXT);
INSERT INTO customer_edge_cases VALUES (NULL,NULL,NULL),('','',NULL),('  Amit','abc@xyz.in','2021-01-01'),('123Rahul','a@b.co','2022-01-01'),('@Priya','priya@gmail.com','2022-01-01');
SELECT first_name,CASE WHEN first_name IS NULL OR TRIM(first_name)='' THEN 'Unknown'
 WHEN UPPER(SUBSTR(TRIM(first_name),1,1)) IN ('A','E','I','O','U') THEN 'V'
 WHEN UPPER(SUBSTR(TRIM(first_name),1,1)) GLOB '[A-Z]' THEN 'C' ELSE 'Unknown' END AS flag,
 CASE WHEN email IS NULL THEN 'Unknown' WHEN LENGTH(email)>10 THEN 'Long email' WHEN LENGTH(email)<10 THEN 'Short email' ELSE 'Medium email' END AS email_flag
FROM customer_edge_cases;
SELECT COUNT(CASE WHEN 1=1 THEN 1 END) AS empty_count,SUM(CASE WHEN 1=1 THEN 1 ELSE 0 END) AS empty_sum FROM customers WHERE 1=0;
EXPLAIN QUERY PLAN SELECT COUNT(CASE WHEN UPPER(SUBSTR(first_name,1,1)) IN ('A','E','I','O','U') THEN 1 END) FROM customers;


-- Supplement — Advanced conditional aggregation
-- Advanced CASE and priority: Platinum, Gold, Silver, Basic, Unknown, Unknown.
WITH t(a) AS (VALUES(12000),(5000),(1000),(0),(NULL),(-1)) SELECT a,CASE WHEN a IS NULL OR a<0 THEN 'Unknown' WHEN a>=10000 THEN 'Platinum' WHEN a>=5000 THEN 'Gold' WHEN a>=1000 THEN 'Silver' ELSE 'Basic' END FROM t;

-- ORDER BY CASE: 103,105,104,101,102.
WITH t(id,p) AS (VALUES(101,'Medium'),(102,'Low'),(103,'Critical'),(104,'High'),(105,'Critical')) SELECT id,p FROM t ORDER BY CASE p WHEN 'Critical' THEN 1 WHEN 'High' THEN 2 WHEN 'Medium' THEN 3 WHEN 'Low' THEN 4 ELSE 5 END,id;

-- Conditional secondary sorting: 2,1,4,3.
WITH t(id,s,d) AS (VALUES(1,'Pending','2026-01-03'),(2,'Pending','2026-01-01'),(3,'Completed','2026-01-01'),(4,'Completed','2026-01-04')) SELECT id FROM t ORDER BY CASE s WHEN 'Pending' THEN 1 WHEN 'Completed' THEN 2 ELSE 3 END,CASE WHEN s='Pending' THEN d END ASC,CASE WHEN s='Completed' THEN d END DESC,id;

-- Aggregate FILTER: 4,2,1,100,100.
WITH t(s,a) AS (VALUES('paid',100),('failed',50),('paid',NULL),('pending',20)) SELECT COUNT(*) AS n,COUNT(*) FILTER(WHERE s='paid') AS paid,COUNT(a) FILTER(WHERE s='paid') AS known_paid,SUM(a) FILTER(WHERE s='paid') AS paid_amount,AVG(a) FILTER(WHERE s='paid') AS paid_avg FROM t;

-- Conditional distinct counts and denominator grain: 3,1,33.333... percent.
WITH t(u,s) AS (VALUES(1,'view'),(1,'buy'),(1,'buy'),(2,'view'),(3,'view')) SELECT COUNT(DISTINCT u),COUNT(DISTINCT u) FILTER(WHERE s='buy'),100.0*COUNT(DISTINCT u) FILTER(WHERE s='buy')/NULLIF(COUNT(DISTINCT u),0) FROM t;

-- Multiple conditions and metric eligibility: 1,3,33.333... percent.
WITH t(s) AS (VALUES('success'),('success'),('failed'),('pending'),(NULL)) SELECT COUNT(*) FILTER(WHERE s='failed') AS failures,COUNT(*) FILTER(WHERE s IN ('success','failed')) AS eligible,100.0*COUNT(*) FILTER(WHERE s='failed')/NULLIF(COUNT(*) FILTER(WHERE s IN ('success','failed')),0) AS failure_pct FROM t;

-- Percentage of total and within group: A X:15%,30%; A Y:35%,70%; B X:50%,100%.
WITH t(d,p,a) AS (VALUES('A','X',30),('A','Y',70),('B','X',100)),g AS (SELECT d,p,SUM(a) AS total FROM t GROUP BY d,p) SELECT d,p,total,100.0*total/NULLIF(SUM(total) OVER(),0) AS overall_pct,100.0*total/NULLIF(SUM(total) OVER(PARTITION BY d),0) AS dept_pct FROM g ORDER BY d,p;

-- HAVING multiple conditional requirements: 1.
WITH t(u,p) AS (VALUES(1,'A'),(1,'B'),(2,'A'),(3,'B'),(3,'C')) SELECT u FROM t GROUP BY u HAVING COUNT(*) FILTER(WHERE p='A')>0 AND COUNT(*) FILTER(WHERE p='B')>0 AND COUNT(*) FILTER(WHERE p='C')=0;

-- Pivot and missing categories: 1:100,NULL,1,0; 2:0,NULL,0,0.
WITH t(u,p,a) AS (VALUES(1,'cash',100),(1,'online',NULL),(2,'cash',0)),g AS (SELECT u,SUM(a) FILTER(WHERE p='cash') AS cash,SUM(a) FILTER(WHERE p='online') AS online,COUNT(*) FILTER(WHERE p='online') AS online_rows,COUNT(a) FILTER(WHERE p='online') AS online_known FROM t GROUP BY u) SELECT * FROM g ORDER BY u;

-- Unpivot and dynamic categories: Four rows; id1 Feb NULL; id2 Jan zero.
WITH t(id,jan,feb) AS (VALUES(1,100,NULL),(2,0,200)) SELECT id,'Jan' AS month,jan AS amount FROM t UNION ALL SELECT id,'Feb',feb FROM t ORDER BY id,month;

-- Subtotals, ROLLUP and GROUPING SETS: Four detail rows, three department subtotals, grand total 210.
WITH t(d,p,a) AS (VALUES('A','X',30),('A','Y',70),('B','X',100),(NULL,'X',10)) SELECT 'detail' AS level,d,p,SUM(a) AS total FROM t GROUP BY d,p UNION ALL SELECT 'department',d,NULL,SUM(a) FROM t GROUP BY d UNION ALL SELECT 'grand',NULL,NULL,SUM(a) FROM t;

-- Conditional window aggregation: NULL,100,120,120.
WITH t(id,s,a) AS (VALUES(1,'failed',50),(2,'paid',100),(3,'paid',20),(4,'failed',30)) SELECT id,SUM(a) FILTER(WHERE s='paid') OVER(ORDER BY id ROWS UNBOUNDED PRECEDING) AS running_paid FROM t ORDER BY id;

-- Boolean sums and empty inputs: NULL,0,0.
WITH t(x) AS (VALUES(NULL),(NULL)) SELECT SUM(x>0),COUNT(*) FILTER(WHERE x>0),SUM(CASE WHEN x>0 THEN 1 ELSE 0 END) FROM t;

-- Weighted conditional ratios: 83.333... percent; mean of row rates would be 70%.
WITH t(s,success,attempts) AS (VALUES('A',1,2),('A',9,10),('B',1,1)) SELECT 100.0*SUM(success) FILTER(WHERE s='A')/NULLIF(SUM(attempts) FILTER(WHERE s='A'),0) AS weighted_rate FROM t;
