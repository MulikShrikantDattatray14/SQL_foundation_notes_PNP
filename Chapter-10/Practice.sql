-- Chapter 10: run on a fresh SQLite database. Synthetic examples.
CREATE TABLE customers(customer_id INTEGER PRIMARY KEY,first_name TEXT,last_name TEXT,email TEXT,date_entered TEXT);
INSERT INTO customers VALUES
(1,'Abhishek','Sharma','abc@xyz.in','2021-01-05'),
(2,'Durgesh','Yadav','a@b.co','2021-01-10'),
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
