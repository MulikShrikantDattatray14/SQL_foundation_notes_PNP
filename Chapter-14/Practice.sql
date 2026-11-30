-- Chapter 14. Fresh SQLite database. All datasets are synthetic.
CREATE TABLE monthly_sales(sales_month TEXT PRIMARY KEY,revenue INTEGER);
INSERT INTO monthly_sales VALUES ('2026-01-01',10000),('2026-02-01',12000),('2026-03-01',9000),('2026-04-01',15000),('2026-05-01',18000),('2026-06-01',16000);
SELECT *,LAG(revenue) OVER(ORDER BY sales_month) AS prev,LEAD(revenue) OVER(ORDER BY sales_month) AS next FROM monthly_sales ORDER BY sales_month;
SELECT *,LAG(revenue,2,0) OVER(ORDER BY sales_month) AS prev2,LEAD(revenue,0) OVER(ORDER BY sales_month) AS same_row FROM monthly_sales ORDER BY sales_month;
CREATE TABLE regional_sales(region TEXT,sales_month TEXT,revenue INTEGER,PRIMARY KEY(region,sales_month));
INSERT INTO regional_sales VALUES ('East','2026-01-01',10000),('East','2026-02-01',12000),('East','2026-03-01',9000),('West','2026-01-01',8000),('West','2026-02-01',11000),('West','2026-03-01',14000);
SELECT *,LAG(revenue) OVER(PARTITION BY region ORDER BY sales_month) AS previous_revenue FROM regional_sales ORDER BY region,sales_month;
WITH t(id,amount) AS (VALUES(1,100),(2,NULL),(3,300)) SELECT *,LAG(amount,1,0) OVER(ORDER BY id) AS prev FROM t ORDER BY id;
SELECT *,LAG(revenue) OVER(ORDER BY sales_month ROWS BETWEEN CURRENT ROW AND CURRENT ROW) AS prev FROM monthly_sales ORDER BY sales_month;
SELECT *,FIRST_VALUE(revenue) OVER(ORDER BY sales_month) AS initial,MIN(revenue) OVER() AS minimum FROM monthly_sales ORDER BY sales_month;
SELECT *,LAST_VALUE(revenue) OVER(ORDER BY sales_month) AS default_last,LAST_VALUE(revenue) OVER(ORDER BY sales_month ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS final_value,FIRST_VALUE(revenue) OVER(ORDER BY sales_month DESC) AS reverse_first FROM monthly_sales ORDER BY sales_month;
SELECT *,NTH_VALUE(revenue,2) OVER(ORDER BY sales_month) AS second_so_far,NTH_VALUE(revenue,2) OVER(ORDER BY sales_month ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS second_full,NTH_VALUE(revenue,9) OVER(ORDER BY sales_month ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS absent_nth FROM monthly_sales ORDER BY sales_month;
CREATE TABLE customer_spending(customer_id TEXT PRIMARY KEY,total_spending INTEGER);
WITH RECURSIVE n(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM n WHERE i<10) INSERT INTO customer_spending SELECT PRINTF('C%02d',i),11000-i*1000 FROM n;
SELECT *,NTILE(4) OVER(ORDER BY total_spending DESC,customer_id) AS bucket FROM customer_spending ORDER BY total_spending DESC,customer_id;
WITH t(id,v) AS (VALUES(1,50),(2,50),(3,50),(4,50)) SELECT *,NTILE(2) OVER(ORDER BY v,id) AS bucket,NTILE(6) OVER(ORDER BY v,id) AS six_buckets FROM t ORDER BY id;
CREATE TABLE employee_salaries(employee_id TEXT PRIMARY KEY,salary INTEGER);
INSERT INTO employee_salaries VALUES ('A',30000),('B',50000),('C',50000),('D',80000),('E',100000);
SELECT *,RANK() OVER(ORDER BY salary) AS rnk,PERCENT_RANK() OVER(ORDER BY salary) AS pr,CUME_DIST() OVER(ORDER BY salary) AS cd FROM employee_salaries ORDER BY salary,employee_id;
WITH t(v) AS (VALUES(10),(20),(20)) SELECT v,PERCENT_RANK() OVER(ORDER BY v) AS pr,CUME_DIST() OVER(ORDER BY v) AS cd FROM t;
SELECT PERCENT_RANK() OVER(),CUME_DIST() OVER();
-- Interview 1: growth; first row and zero denominator produce NULL.
WITH w AS (SELECT *,LAG(revenue) OVER(ORDER BY sales_month) AS prev FROM monthly_sales)
SELECT *,revenue-prev AS absolute_change,ROUND(100.0*(revenue-prev)/NULLIF(prev,0),2) AS growth_pct FROM w ORDER BY sales_month;
-- Calendar-safe month comparison for sparse data.
WITH sparse AS (SELECT * FROM monthly_sales WHERE sales_month<>'2026-02-01')
SELECT c.sales_month,c.revenue,p.revenue AS previous_calendar_revenue FROM sparse c LEFT JOIN sparse p ON p.sales_month=DATE(c.sales_month,'-1 month') ORDER BY c.sales_month;
-- Interview 2: transaction changes and first/last purchases.
CREATE TABLE transactions(transaction_id INTEGER PRIMARY KEY,customer_id TEXT,transaction_time TEXT,amount INTEGER);
INSERT INTO transactions VALUES(1,'A','2026-01-01 09:00:00',100),(2,'A','2026-01-03 10:00:00',150),(3,'A','2026-01-03 10:00:00',120),(4,'B','2026-01-02 08:00:00',200),(5,'B','2026-01-05 08:00:00',300);
WITH w AS (SELECT *,LAG(amount) OVER(PARTITION BY customer_id ORDER BY transaction_time,transaction_id) AS prev FROM transactions)
SELECT * FROM w WHERE amount>prev ORDER BY customer_id,transaction_time,transaction_id;
SELECT *,FIRST_VALUE(amount) OVER w AS first_amount,LAST_VALUE(amount) OVER w AS last_amount FROM transactions WINDOW w AS (PARTITION BY customer_id ORDER BY transaction_time,transaction_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) ORDER BY customer_id,transaction_time,transaction_id;
-- Interview 3: days until next purchase.
SELECT *,ROUND(JULIANDAY(LEAD(transaction_time) OVER(PARTITION BY customer_id ORDER BY transaction_time,transaction_id))-JULIANDAY(transaction_time),3) AS days_until_next FROM transactions ORDER BY customer_id,transaction_time,transaction_id;
-- Interview 4: top spending segment.
WITH w AS (SELECT *,NTILE(4) OVER(ORDER BY total_spending DESC,customer_id) AS bucket FROM customer_spending) SELECT * FROM w WHERE bucket=1 ORDER BY total_spending DESC,customer_id;
-- Interview 5: nearest-rank 80th percentile salary threshold.
WITH w AS (SELECT salary,CUME_DIST() OVER(ORDER BY salary) AS cd FROM employee_salaries WHERE salary IS NOT NULL) SELECT MIN(salary) AS nearest_rank_p80 FROM w WHERE cd>=0.8;
-- Interview 6: previous non-NULL amount without IGNORE NULLS (stable ID).
WITH t(id,amount) AS (VALUES(1,100),(2,NULL),(3,NULL),(4,300),(5,NULL)),w AS (SELECT *,MAX(CASE WHEN amount IS NOT NULL THEN id END) OVER(ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING) AS previous_nonnull_id FROM t)
SELECT w.id,w.amount,p.amount AS previous_nonnull_amount FROM w LEFT JOIN t p ON p.id=w.previous_nonnull_id ORDER BY w.id;
-- Named window reuse, and NULL ordering.
SELECT *,LAG(revenue) OVER w AS prev,LEAD(revenue) OVER w AS next FROM monthly_sales WINDOW w AS (ORDER BY sales_month) ORDER BY sales_month;
WITH t(v) AS (VALUES(NULL),(10),(20)) SELECT v,RANK() OVER(ORDER BY v NULLS LAST) AS rnk FROM t ORDER BY v NULLS LAST;
