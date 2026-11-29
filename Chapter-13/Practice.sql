-- Chapter 13: fresh SQLite database. Reconstructed illustrative records.
CREATE TABLE orders(order_id INTEGER PRIMARY KEY,payment_id INTEGER,order_date TEXT,total_order_amount INTEGER);
INSERT INTO orders VALUES(1,1,'2021-02-01',2835),(2,1,'2021-08-01',8000),(3,1,'2021-08-10',10000),(4,1,'2021-11-01',15000),(5,1,'2021-12-01',25000),(6,2,'2021-01-01',3000),(7,2,'2021-09-01',17000),(8,2,'2021-10-01',20000),(9,2,'2021-12-01',28000);
SELECT payment_id,SUM(total_order_amount) AS total_amount FROM orders GROUP BY payment_id;
SELECT payment_id,STRFTIME('%Y-%m',order_date) AS year_month,SUM(total_order_amount) AS total_amount FROM orders GROUP BY payment_id,STRFTIME('%Y-%m',order_date);
WITH monthly AS (SELECT payment_id,STRFTIME('%Y-%m',order_date) AS year_month,SUM(total_order_amount) AS total_amount FROM orders GROUP BY payment_id,STRFTIME('%Y-%m',order_date))
SELECT *,RANK() OVER(PARTITION BY payment_id ORDER BY total_amount DESC) AS monthly_rank FROM monthly ORDER BY payment_id,monthly_rank,year_month;
WITH monthly AS (SELECT payment_id,STRFTIME('%Y-%m',order_date) AS year_month,SUM(total_order_amount) AS total_amount FROM orders GROUP BY payment_id,STRFTIME('%Y-%m',order_date)), ranked AS (SELECT *,DENSE_RANK() OVER(PARTITION BY payment_id ORDER BY total_amount DESC) AS rnk FROM monthly)
SELECT * FROM ranked WHERE rnk<=2 ORDER BY payment_id,rnk,year_month;
CREATE TABLE ranking(record_id INTEGER PRIMARY KEY,source_seq INTEGER NOT NULL UNIQUE,student_name TEXT,marks INTEGER,id INTEGER);
INSERT INTO ranking VALUES(1,1,'Durgesh',45,5),(2,2,'Himanshu',78,9),(3,3,'Kartik',78,3),(4,4,'Abhigyan',98,2),(5,5,'Sakshi',45,7);
SELECT *,RANK() OVER(ORDER BY marks DESC) AS competition_rank,DENSE_RANK() OVER(ORDER BY marks DESC) AS dense_rank_value,ROW_NUMBER() OVER(ORDER BY marks DESC,record_id) AS row_num FROM ranking ORDER BY marks DESC,record_id;
WITH r AS (SELECT *,RANK() OVER(ORDER BY marks DESC) AS rnk,DENSE_RANK() OVER(ORDER BY marks DESC) AS dr,ROW_NUMBER() OVER(ORDER BY marks DESC,record_id) AS rn FROM ranking) SELECT * FROM r WHERE dr=2 ORDER BY record_id;
SELECT *,ROW_NUMBER() OVER() AS arbitrary_number,RANK() OVER() AS all_rank_one,DENSE_RANK() OVER() AS all_dense_one FROM ranking;
SELECT *,SUM(marks) OVER(ORDER BY id) AS id_running FROM ranking ORDER BY id;
-- Classroom trick: demonstration only. Arbitrary numbering does not establish source order.
WITH numbered AS (SELECT *,ROW_NUMBER() OVER(ORDER BY (SELECT 0)) AS rn FROM ranking)
SELECT student_name,marks,id,SUM(marks) OVER(ORDER BY rn ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_sum FROM numbered ORDER BY rn;
-- Deterministic solution.
WITH numbered AS (SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq,record_id) AS rn FROM ranking)
SELECT student_name,marks,id,SUM(marks) OVER(ORDER BY rn ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_sum FROM numbered ORDER BY rn;
SELECT student_name,marks,id,SUM(marks) OVER(ORDER BY source_seq,record_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_sum FROM ranking ORDER BY source_seq,record_id;
-- Extra tie illustration.
WITH extra AS (SELECT record_id,student_name,marks FROM ranking UNION ALL SELECT 6,'Extra',35)
SELECT *,RANK() OVER(ORDER BY marks DESC) AS rnk,DENSE_RANK() OVER(ORDER BY marks DESC) AS dr,ROW_NUMBER() OVER(ORDER BY marks DESC,record_id) AS rn FROM extra ORDER BY marks DESC,record_id;
CREATE TABLE pets(pet_id INTEGER PRIMARY KEY,source_seq INTEGER UNIQUE NOT NULL,name TEXT,kind TEXT);
WITH RECURSIVE n(x) AS (SELECT 1 UNION ALL SELECT x+1 FROM n WHERE x<100)
INSERT INTO pets SELECT 1000+x,x,'Pet '||x,CASE WHEN x%2=0 THEN 'Cat' ELSE 'Dog' END FROM n;
WITH numbered AS(SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq,pet_id) AS rn FROM pets)
SELECT pet_id,name,kind FROM numbered WHERE rn BETWEEN 91 AND 100 ORDER BY rn;
WITH numbered AS(SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq,pet_id) AS rn,COUNT(*) OVER() AS total_rows FROM pets)
SELECT pet_id,name,kind FROM numbered WHERE rn>total_rows-10 ORDER BY rn;
WITH numbered AS(SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq DESC,pet_id DESC) AS rn FROM pets)
SELECT pet_id,name,kind FROM numbered WHERE rn<=10 ORDER BY rn DESC;
-- Fewer than ten rows.
WITH numbered AS(SELECT *,ROW_NUMBER() OVER(ORDER BY source_seq,pet_id) AS rn,COUNT(*) OVER() AS total_rows FROM pets WHERE source_seq<=7)
SELECT pet_id,name,kind FROM numbered WHERE rn>total_rows-10 ORDER BY rn;
