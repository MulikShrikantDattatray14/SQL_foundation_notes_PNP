-- Chapter 12: fresh SQLite database, reconstructed examples.
CREATE TABLE employees(employee_id INTEGER PRIMARY KEY,employee_name TEXT,department TEXT,salary INTEGER);
INSERT INTO employees VALUES(1,'Rahul','A',15000),(2,'Priya','A',19000),(3,'Amit','A',17000),(4,'Neha','B',16000),(5,'Omkar','B',17000),(6,'Esha','C',18000),(7,'Mulik Shrikant Dattatray','C',20000);
SELECT department,MAX(salary) AS highest_salary FROM employees GROUP BY department;
SELECT *,MAX(salary) OVER(PARTITION BY department) AS highest_salary FROM employees ORDER BY department,employee_id;
SELECT *,SUM(salary) OVER() AS total_salary FROM employees;
CREATE TABLE products(product_id INTEGER PRIMARY KEY,subcategory TEXT,brand TEXT,sale_price INTEGER);
INSERT INTO products VALUES(1,'All Purpose Cleaners','AX',100),(2,'All Purpose Cleaners','AX',200),(3,'Appliances and Electricals','Atomic',500),(4,'Appliances and Electricals','Atomic',700),(5,'Baby and Hygiene','BB Combo',150),(6,'Baby and Hygiene','BB Combo',250);
SELECT *,SUM(sale_price) OVER(PARTITION BY subcategory) AS subcategory_total FROM products ORDER BY subcategory,product_id;
WITH sample AS (SELECT brand,sale_price FROM products ORDER BY product_id LIMIT 200)
SELECT *,COUNT(brand) OVER(PARTITION BY brand) AS brand_count,SUM(sale_price) OVER(PARTITION BY brand) AS brand_total,SUM(sale_price) OVER() AS grand_total FROM sample;
CREATE TABLE customers(customer_id INTEGER PRIMARY KEY,country TEXT);
INSERT INTO customers VALUES(1,'Australia'),(2,'Australia'),(3,'Austria'),(4,'France'),(5,'India'),(6,'India'),(7,'France');
SELECT *,COUNT(customer_id) OVER(PARTITION BY country) AS country_count FROM customers ORDER BY country,customer_id;
CREATE TABLE orders(order_id INTEGER PRIMARY KEY,payment_id INTEGER,order_date TEXT,total_order_amount INTEGER);
INSERT INTO orders VALUES(1,1,'2021-01-02',2000),(2,1,'2021-01-10',1930),(3,1,'2021-01-15',2000),(4,1,'2021-02-01',2835),(5,2,'2021-01-05',500),(6,2,'2021-02-10',900),(7,1,'2022-01-01',100);
SELECT order_id,order_date,COUNT(order_id) OVER(PARTITION BY STRFTIME('%Y-%m',order_date)) AS monthly_count FROM orders ORDER BY order_date,order_id;
SELECT *,STRFTIME('%Y-%m',order_date) AS year_month,SUM(total_order_amount) OVER(PARTITION BY payment_id,STRFTIME('%Y-%m',order_date)) AS payment_month_total FROM orders ORDER BY payment_id,year_month,order_id;
WITH totals AS (SELECT *,SUM(total_order_amount) OVER(PARTITION BY payment_id,STRFTIME('%Y-%m',order_date)) AS total FROM orders) SELECT * FROM totals ORDER BY total,order_id;
CREATE TABLE price_demo(id INTEGER PRIMARY KEY,sale_price INTEGER);
INSERT INTO price_demo(sale_price) VALUES(3),(8);
WITH RECURSIVE n(x) AS(SELECT 1 UNION ALL SELECT x+1 FROM n WHERE x<17) INSERT INTO price_demo(sale_price) SELECT 5 FROM n;
INSERT INTO price_demo(sale_price) VALUES(6),(6),(6);
WITH RECURSIVE n(x) AS(SELECT 1 UNION ALL SELECT x+1 FROM n WHERE x<10) INSERT INTO price_demo(sale_price) SELECT 9 FROM n;
SELECT *,SUM(sale_price) OVER(ORDER BY sale_price) AS running FROM price_demo ORDER BY sale_price,id;
CREATE TABLE daily_sales(day INTEGER PRIMARY KEY,amount INTEGER);
INSERT INTO daily_sales VALUES(1,100),(2,500),(3,400);
SELECT *,SUM(amount) OVER(ORDER BY day) AS turnover FROM daily_sales ORDER BY day;
CREATE TABLE marks1(record_id INTEGER PRIMARY KEY,id INTEGER,subject TEXT,marks INTEGER);
INSERT INTO marks1 VALUES(1,1,'Math',85),(2,2,'Science',75),(3,3,'English',80),(4,4,'Social Science',95),(5,5,'Data Analytics',85);
SELECT *,SUM(marks) OVER(ORDER BY id) AS cumulative_marks FROM marks1 ORDER BY id;
SELECT *,SUM(marks) OVER(ORDER BY id DESC) AS cumulative_marks FROM marks1 ORDER BY id DESC;
INSERT INTO marks1 VALUES(6,1,'Math',95);
SELECT *,SUM(marks) OVER(ORDER BY id) AS peer_total,SUM(marks) OVER(ORDER BY id,record_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS row_total FROM marks1 ORDER BY id,record_id;
SELECT *,SUM(marks) OVER(ORDER BY subject) AS cumulative_marks FROM marks1 ORDER BY subject,record_id;
INSERT INTO marks1 VALUES(7,6,'Math',95),(8,7,'Science',45),(9,8,'English',20);
SELECT *,SUM(marks) OVER(PARTITION BY subject ORDER BY subject) AS cumulative_marks FROM marks1 ORDER BY subject,record_id;
SELECT *,SUM(marks) OVER(PARTITION BY subject ORDER BY marks) AS peer_total,SUM(marks) OVER(PARTITION BY subject ORDER BY marks,record_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS row_total FROM marks1 ORDER BY subject,marks,record_id;
WITH w AS(SELECT *,SUM(marks) OVER(PARTITION BY subject) AS subject_total FROM marks1) SELECT * FROM w WHERE subject_total>100;


-- Supplement — Advanced window frames
-- Partition, order and frame: 100,300,600,900,1200.
WITH t(id,x) AS (VALUES(1,100),(2,200),(3,300),(4,400),(5,500)) SELECT id,SUM(x) OVER(ORDER BY id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) FROM t ORDER BY id;

-- Default frame and peers: Default 300,300,600,1000; ROWS 100,300,600,1000.
WITH t(id,k,x) AS (VALUES(1,10,100),(2,10,200),(3,20,300),(4,40,400)) SELECT id,SUM(x) OVER(ORDER BY k),SUM(x) OVER(ORDER BY k,id ROWS UNBOUNDED PRECEDING) FROM t ORDER BY id;

-- ROWS versus RANGE versus GROUPS: ROWS 100,300,500,700; RANGE 300,300,600,400; GROUPS 300,300,600,700.
WITH t(id,k,x) AS (VALUES(1,10,100),(2,10,200),(3,20,300),(4,40,400)) SELECT id,SUM(x) OVER(ORDER BY k,id ROWS BETWEEN 1 PRECEDING AND CURRENT ROW),SUM(x) OVER(ORDER BY k RANGE BETWEEN 10 PRECEDING AND CURRENT ROW),SUM(x) OVER(ORDER BY k GROUPS BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t ORDER BY id;

-- Frame boundaries: Previous only NULL,10,20; future 50,30,NULL.
WITH t(id,x) AS (VALUES(1,10),(2,20),(3,30)) SELECT id,SUM(x) OVER(ORDER BY id ROWS BETWEEN 1 PRECEDING AND 1 PRECEDING),SUM(x) OVER(ORDER BY id ROWS BETWEEN 1 FOLLOWING AND UNBOUNDED FOLLOWING) FROM t ORDER BY id;

-- Moving average and complete frames: Partial 100,150,150,300,450,500; complete NULL until row6, then 500.
WITH t(id,x) AS (VALUES(1,100),(2,200),(3,NULL),(4,400),(5,500),(6,600)) SELECT id,AVG(x) OVER w AS partial_avg,CASE WHEN COUNT(x) OVER w=3 THEN AVG(x) OVER w END AS complete_avg FROM t WINDOW w AS (ORDER BY id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) ORDER BY id;

-- Calendar-time rolling windows: 100,300,500,700.
WITH t(d,x) AS (VALUES('2026-01-01',100),('2026-01-02',200),('2026-01-08',300),('2026-01-09',400)) SELECT d,SUM(x) OVER(ORDER BY JULIANDAY(d) RANGE BETWEEN 6 PRECEDING AND CURRENT ROW) AS rolling FROM t ORDER BY d;

-- Centered and forward-looking windows: Centered 15,20,30,35; max 20,30,40,40.
WITH t(id,x) AS (VALUES(1,10),(2,20),(3,30),(4,40)) SELECT id,AVG(x) OVER(ORDER BY id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING),MAX(x) OVER(ORDER BY id ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) FROM t ORDER BY id;

-- EXCLUDE clause: Rows: (1,300,200,NULL,100),(2,300,100,NULL,200),(3,600,300,300,600).
WITH t(id,k,x) AS (VALUES(1,10,100),(2,10,200),(3,20,300)) SELECT id,SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE NO OTHERS),SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE CURRENT ROW),SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE GROUP),SUM(x) OVER(ORDER BY k GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE TIES) FROM t ORDER BY id;

-- Leave-one-out statistics: 25,20,15,NULL.
WITH t(id,d,x) AS (VALUES(1,'A',10),(2,'A',20),(3,'A',30),(4,'B',40)) SELECT id,AVG(x) OVER(PARTITION BY d ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING EXCLUDE CURRENT ROW) FROM t ORDER BY id;

-- Named windows and chaining: Running 10,30,60; avg 10,15,25.
WITH t(id,d,x) AS (VALUES(1,'A',10),(2,'A',20),(3,'A',30)) SELECT id,SUM(x) OVER(w ROWS UNBOUNDED PRECEDING),AVG(x) OVER(w ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t WINDOW w AS (PARTITION BY d ORDER BY id) ORDER BY id;

-- Frame-sensitive versus frame-insensitive functions: Default last 10,20,30; full last 30,30,30; lag NULL,10,20.
WITH t(id,x) AS (VALUES(1,10),(2,20),(3,30)) SELECT id,LAST_VALUE(x) OVER(ORDER BY id),LAST_VALUE(x) OVER(ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING),LAG(x) OVER(ORDER BY id ROWS BETWEEN CURRENT ROW AND CURRENT ROW) FROM t ORDER BY id;

-- Conditional rolling aggregates: 10,10,30,70.
WITH t(id,s,x) AS (VALUES(1,'paid',10),(2,'failed',20),(3,'paid',30),(4,'paid',40)) SELECT id,SUM(x) FILTER(WHERE s='paid') OVER(ORDER BY id ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t ORDER BY id;

-- Rolling distinct counts: 1,2,1.
WITH days(d) AS (VALUES('2026-01-02'),('2026-01-03'),('2026-01-04')),e(d,u) AS (VALUES('2026-01-01',1),('2026-01-02',1),('2026-01-03',2)) SELECT days.d,COUNT(DISTINCT e.u) FROM days LEFT JOIN e ON e.d>=DATE(days.d,'-1 day') AND e.d<=days.d GROUP BY days.d ORDER BY days.d;

-- Running balance and prior cumulative value: IDs 2 and 4; balances 70 and 110.
WITH t(id,x) AS (VALUES(1,40),(2,30),(3,-20),(4,60)),b AS (SELECT id,SUM(x) OVER(ORDER BY id ROWS UNBOUNDED PRECEDING) AS bal,COALESCE(SUM(x) OVER(ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING),0) AS prior FROM t) SELECT id,bal FROM b WHERE prior<60 AND bal>=60 ORDER BY id;

-- Filtering and reporting boundaries: Jan2 30, Jan3 50.
WITH t(d,x) AS (VALUES('2026-01-01',10),('2026-01-02',20),('2026-01-03',30)),w AS (SELECT d,SUM(x) OVER(ORDER BY d ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS rolling FROM t) SELECT * FROM w WHERE d>='2026-01-02' ORDER BY d;
