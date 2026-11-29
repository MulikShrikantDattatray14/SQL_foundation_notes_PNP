-- Chapter 6: fresh SQLite database. Sample dates/payment IDs are synthetic.
SELECT 'Durgesh' || ' ' || 'Yadav';
-- CONCAT requires SQLite 3.44+: SELECT CONCAT('Durgesh',' ','Yadav');
SELECT SUBSTR('Bangalore',1,4), SUBSTR('Bangalore',2,4);
SELECT INSTR('Bangalore','a'), INSTR('Bangalore','z');
SELECT 'Rahul' LIKE 'Rah%', SUBSTR('Rahul',1,3);
CREATE TABLE emails (email_id TEXT);
INSERT INTO emails VALUES ('abhishek@gmail.com'),('durgesh@hotmail.com'),('sp@rediffmail.com');
SELECT email_id, INSTR(email_id,'@') AS at_position FROM emails;
SELECT SUBSTR(email_id,1,INSTR(email_id,'@')) FROM emails;
SELECT email_id, SUBSTR(email_id,1,INSTR(email_id,'@')-1) AS username FROM emails;
SELECT email_id, SUBSTR(email_id,INSTR(email_id,'@')+1,LENGTH(email_id)) AS domain FROM emails;
SELECT email_id, SUBSTR(email_id,1,INSTR(email_id,'@')-1) AS username,
 SUBSTR(email_id,INSTR(email_id,'@')+1) AS domain FROM emails;
INSERT INTO emails VALUES ('missing'),('@gmail.com'),('rahul@'),('rahul@@gmail.com'),(NULL);
SELECT email_id, SUBSTR(email_id,1,INSTR(email_id,'@')-1) AS username,
 SUBSTR(email_id,INSTR(email_id,'@')+1) AS domain FROM emails
WHERE INSTR(email_id,'@')>1 AND INSTR(email_id,'@')<LENGTH(email_id)
AND LENGTH(email_id)-LENGTH(REPLACE(email_id,'@',''))=1;

CREATE TABLE orders (
 order_id INTEGER PRIMARY KEY, customer_id INTEGER, product_name TEXT,
 amount INTEGER, payment_id INTEGER, order_date TEXT
);
INSERT INTO orders VALUES
 (1,1,'iPhone',100000,1,'2026-01-05'),
 (2,2,'MacBook',250000,2,'2026-01-10'),
 (3,1,'Tablet',50000,1,'2026-01-15'),
 (4,3,'Camera',40000,2,'2026-02-02'),
 (5,2,'Pen',50,2,'2026-02-05'),
 (6,4,'Lamp',40,1,'2026-02-10'),
 (7,4,'iPad',50000,1,'2026-02-15');
SELECT SUM(amount) AS total_sales FROM orders; -- 490090
SELECT customer_id, SUM(amount) AS total_sales FROM orders GROUP BY customer_id ORDER BY customer_id;
SELECT product_name, SUM(amount) AS total_sales FROM orders GROUP BY product_name ORDER BY product_name;
SELECT customer_id, AVG(amount) AS average_amount FROM orders GROUP BY customer_id;
SELECT customer_id FROM orders GROUP BY customer_id;
SELECT DISTINCT customer_id FROM orders;
SELECT payment_id, COUNT(order_id) AS total_count FROM orders GROUP BY payment_id ORDER BY payment_id;
SELECT payment_id, COUNT(DISTINCT customer_id) AS unique_customers FROM orders GROUP BY payment_id ORDER BY payment_id;
SELECT STRFTIME('%m',order_date) AS month, payment_id, COUNT(order_id) AS total_count
FROM orders GROUP BY STRFTIME('%m',order_date),payment_id ORDER BY month,payment_id;
SELECT STRFTIME('%Y-%m',order_date) AS year_month,payment_id,COUNT(*) AS total_count
FROM orders GROUP BY STRFTIME('%Y-%m',order_date),payment_id ORDER BY year_month,payment_id;
-- Bare column: permitted by SQLite, ambiguous and not portable.
SELECT customer_id,product_name,SUM(amount) FROM orders GROUP BY customer_id;
SELECT customer_id,product_name,SUM(amount) FROM orders GROUP BY customer_id,product_name;
SELECT COUNT(*) FROM orders GROUP BY payment_id;


-- Lecture 14 supplement
-- SQLite 3.44.0+ only; uncomment if supported:
-- SELECT CONCAT_WS('@','A','B','C'), CONCAT_WS('-', 'A',NULL,'B');
-- SELECT CONCAT_WS(NULL,'A','B'), CONCAT_WS('-', 'A','','B');
SELECT 'A'||'@'||'B'||'@'||'C';
