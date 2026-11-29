-- Chapter 9. Fresh SQLite database. Synthetic examples; not original classroom data.
CREATE TABLE owners(owner_id INTEGER PRIMARY KEY,city TEXT);
INSERT INTO owners VALUES (101,'Southfield'),(102,'Kalamazoo'),(103,'Detroit'),(104,'Farmington Hills'),(105,'Grand Rapids'),(106,'Lansing');
CREATE TABLE pets(pet_id INTEGER PRIMARY KEY,name TEXT,kind TEXT,gender TEXT,age INTEGER,owner_id INTEGER REFERENCES owners(owner_id));
INSERT INTO pets VALUES (1,'Angel','Dog','Female',3,101),(2,'Crockett','Dog','Male',5,102),(3,'Bella','Cat','Female',2,103),(4,'Bruno','Dog','Male',4,104),(5,'Charlie','Dog','Male',6,105),(6,'Luna','Cat','Female',2,106);
CREATE TABLE procedures_details(procedure_code TEXT PRIMARY KEY,procedure_subcode TEXT,procedure_type TEXT,price INTEGER);
INSERT INTO procedures_details VALUES ('1A2','A','Vaccination',500),('3A4','A','Vaccination',700),('5B6','B','Dental Cleaning',1200),('7C8','B','Dental Examination',800);
CREATE TABLE procedures_history(history_id INTEGER PRIMARY KEY,pet_id INTEGER REFERENCES pets(pet_id),procedure_code TEXT REFERENCES procedures_details(procedure_code));
INSERT INTO procedures_history VALUES (1,1,'1A2'),(2,2,'3A4'),(3,4,'1A2'),(4,5,'3A4'),(5,2,'1A2'),(6,3,'1A2'),(7,6,'5B6');
SELECT name,kind,gender FROM pets WHERE kind='Dog';
WITH dogs AS (SELECT name,kind,gender FROM pets WHERE kind='Dog') SELECT * FROM dogs;
WITH dogs AS (SELECT name,kind,gender FROM pets WHERE kind='Dog') SELECT * FROM dogs WHERE name LIKE 'A%';
WITH dogs AS (SELECT name,kind,gender FROM pets WHERE kind='Dog') SELECT name FROM dogs WHERE name LIKE 'A%';
WITH dogs AS (SELECT name,kind,gender FROM pets WHERE kind='Dog'),
 selected_names AS (SELECT * FROM dogs WHERE name LIKE 'A%' OR name LIKE 'B%' OR name LIKE 'C%'),
 long_names AS (SELECT * FROM selected_names WHERE LENGTH(name)>7)
SELECT * FROM long_names; -- Crockett
SELECT name,kind,gender FROM pets WHERE kind='Dog' AND (name LIKE 'A%' OR name LIKE 'B%' OR name LIKE 'C%') AND LENGTH(name)>7;
WITH procedure_totals AS (
 SELECT procedure_subcode,SUBSTR(procedure_type,1,4) AS four_characters,SUM(price) AS total_price
 FROM procedures_details GROUP BY procedure_subcode,SUBSTR(procedure_type,1,4)
) SELECT * FROM procedure_totals;
WITH procedure_totals(subcode,prefix,total_price) AS (
 SELECT procedure_subcode,SUBSTR(procedure_type,1,4),SUM(price)
 FROM procedures_details GROUP BY procedure_subcode,SUBSTR(procedure_type,1,4)
) SELECT * FROM procedure_totals;
WITH expensive_procedures AS (
 SELECT * FROM procedures_details ORDER BY price DESC,procedure_code LIMIT 2
) SELECT * FROM expensive_procedures ORDER BY price DESC,procedure_code;
EXPLAIN QUERY PLAN WITH dogs AS (SELECT * FROM pets WHERE kind='Dog') SELECT * FROM dogs WHERE age>3;
CREATE TEMP TABLE selected_pets AS SELECT * FROM pets WHERE kind='Dog';
SELECT * FROM selected_pets WHERE age>3;
SELECT * FROM selected_pets WHERE name LIKE 'A%';
DROP TABLE selected_pets;
WITH dogs AS (SELECT * FROM pets WHERE kind='Dog'),
 selected_procedures AS (SELECT * FROM procedures_history WHERE procedure_code IN ('1A2','3A4'))
SELECT D.pet_id,D.name,D.owner_id,H.procedure_code FROM dogs D JOIN selected_procedures H ON D.pet_id=H.pet_id;
WITH dogs AS (SELECT * FROM pets WHERE kind='Dog'),
 selected_procedures AS (SELECT * FROM procedures_history WHERE procedure_code IN ('1A2','3A4')),
 eligible_pets AS (SELECT DISTINCT D.pet_id,D.owner_id FROM dogs D JOIN selected_procedures H ON D.pet_id=H.pet_id)
SELECT E.pet_id,O.city FROM eligible_pets E JOIN owners O ON E.owner_id=O.owner_id ORDER BY E.pet_id;
WITH dogs AS (SELECT * FROM pets WHERE kind='Dog'),
 selected_procedures AS (SELECT * FROM procedures_history WHERE procedure_code IN ('1A2','3A4'))
SELECT pet_id FROM dogs UNION SELECT pet_id FROM selected_procedures ORDER BY pet_id;
CREATE TABLE customers(customer_id INTEGER PRIMARY KEY,first_name TEXT,state TEXT,country TEXT);
INSERT INTO customers VALUES (1,'Alice','CA','USA'),(2,'John','MI','USA'),(3,'Bruno','Berlin','Germany'),(4,'Bella','Bavaria','Germany'),(5,'Ben','ON','Canada'),(6,'John','MI','USA'),(7,'Neha','MH','India');
CREATE TABLE orders(order_id INTEGER PRIMARY KEY,customer_id INTEGER REFERENCES customers(customer_id),order_date TEXT,total_order_amount INTEGER);
INSERT INTO orders VALUES (101,1,'2021-02-01',12000),(102,2,'2021-03-15',20000),(103,2,'2021-01-05',16000),(104,3,'2021-04-10',5000),(105,4,'2021-02-12',8000),(106,5,'2021-01-10',9000),(107,6,'2021-05-01',17000),(108,6,'2021-06-01',15120);
SELECT * FROM customers LIMIT 5;
SELECT * FROM orders LIMIT 5;
SELECT * FROM customers ORDER BY first_name DESC,customer_id LIMIT 5;
PRAGMA table_info(customers);
PRAGMA foreign_key_list(orders);
WITH selected_customers AS (SELECT * FROM customers WHERE first_name LIKE 'A%'),
 large_orders AS (SELECT * FROM orders WHERE total_order_amount>15120)
SELECT C.customer_id,C.first_name,O.order_id,O.total_order_amount FROM selected_customers C JOIN large_orders O ON C.customer_id=O.customer_id;
WITH selected_customers AS (SELECT * FROM customers WHERE first_name LIKE 'J%'),
 large_orders AS (SELECT * FROM orders WHERE total_order_amount>15120)
SELECT C.customer_id,C.first_name,O.order_id,O.total_order_amount FROM selected_customers C JOIN large_orders O ON C.customer_id=O.customer_id;
SELECT * FROM (SELECT * FROM customers WHERE first_name LIKE 'B%') C;
SELECT * FROM (SELECT * FROM customers WHERE first_name LIKE 'B%') C WHERE C.country='Germany';
SELECT * FROM (SELECT * FROM (SELECT * FROM customers WHERE first_name LIKE 'B%') C WHERE C.country='Germany') B;
-- Direct JOIN solution
SELECT C.customer_id,C.first_name,C.state,MIN(O.order_date) AS first_order_date
FROM customers C JOIN orders O ON C.customer_id=O.customer_id
GROUP BY C.customer_id,C.first_name,C.state ORDER BY C.customer_id;
-- Classroom derived-table approach; preserve customer identity
SELECT J.customer_id,J.first_name,J.state,MIN(J.order_date) AS first_order_date
FROM (SELECT C.customer_id,C.first_name,C.state,O.order_date
 FROM (SELECT customer_id,first_name,state FROM customers) C
 JOIN (SELECT customer_id,order_date FROM orders) O ON C.customer_id=O.customer_id) J
GROUP BY J.customer_id,J.first_name,J.state ORDER BY J.customer_id;
-- Pre-aggregate; expected same six purchasing customers
WITH first_orders AS (SELECT customer_id,MIN(order_date) AS first_order_date FROM orders GROUP BY customer_id)
SELECT C.customer_id,C.first_name,C.state,F.first_order_date FROM customers C JOIN first_orders F ON C.customer_id=F.customer_id ORDER BY C.customer_id;
-- All customers; Neha has NULL date
WITH first_orders AS (SELECT customer_id,MIN(order_date) AS first_order_date FROM orders GROUP BY customer_id)
SELECT C.customer_id,C.first_name,C.state,F.first_order_date FROM customers C LEFT JOIN first_orders F ON C.customer_id=F.customer_id ORDER BY C.customer_id;


-- Supplement — Advanced subqueries and recursive CTEs
-- Scalar and row-value subqueries: IDs 1,5; company average 69.
WITH e(id,d,s) AS (VALUES(1,'IT',90),(2,'IT',60),(3,'IT',75),(4,'HR',50),(5,'HR',70)) SELECT id,d,s,(SELECT AVG(s) FROM e) AS company_avg FROM e WHERE (d,s) IN (SELECT d,MAX(s) FROM e GROUP BY d) ORDER BY id;

-- Uncorrelated versus correlated: IDs 1,5.
WITH e(id,d,s) AS (VALUES(1,'IT',90),(2,'IT',60),(3,'IT',75),(4,'HR',50),(5,'HR',70)) SELECT a.id,a.s FROM e a WHERE a.s>(SELECT AVG(b.s) FROM e b WHERE b.d=a.d) ORDER BY a.id;

-- Rewrite correlated aggregate: IDs 1,5.
WITH e(id,d,s) AS (VALUES(1,'IT',90),(2,'IT',60),(3,'IT',75),(4,'HR',50),(5,'HR',70)),g AS (SELECT d,AVG(s) AS av FROM e GROUP BY d) SELECT e.id FROM e JOIN g ON e.d=g.d WHERE e.s>g.av ORDER BY e.id;

-- EXISTS and correlated anti-joins: 2,3.
WITH c(id) AS (VALUES(1),(2),(3)),o(cid) AS (VALUES(1),(1),(NULL)) SELECT id FROM c WHERE NOT EXISTS(SELECT 1 FROM o WHERE o.cid=c.id) ORDER BY id;

-- ANY/SOME and ALL with three-valued logic: 5: NULL,0; 20:1,NULL; NULL:NULL,NULL.
WITH t(v) AS (VALUES(10),(NULL)),x(n) AS (VALUES(5),(20),(NULL)) SELECT n,CASE WHEN EXISTS(SELECT 1 FROM t WHERE n>v) THEN 1 WHEN EXISTS(SELECT 1 FROM t WHERE (n>v) IS NULL) THEN NULL ELSE 0 END AS gt_any,CASE WHEN EXISTS(SELECT 1 FROM t WHERE (n>v) IS FALSE) THEN 0 WHEN EXISTS(SELECT 1 FROM t WHERE (n>v) IS NULL) THEN NULL ELSE 1 END AS gt_all FROM x;

-- Nth distinct value using correlation: ID 3,90.
WITH e(id,s) AS (VALUES(1,100),(2,100),(3,90),(4,80),(5,NULL)) SELECT a.id,a.s FROM e a WHERE a.s IS NOT NULL AND (SELECT COUNT(DISTINCT b.s) FROM e b WHERE b.s>a.s)=1;

-- Recursive CTE fundamentals: 1,2,3,4,5.
WITH RECURSIVE seq(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM seq WHERE n<5) SELECT n FROM seq ORDER BY n;

-- Parameterized number series: 2,5,8.
WITH RECURSIVE bounds(lo,hi,step) AS (VALUES(2,9,3)),seq(n) AS (SELECT lo FROM bounds WHERE step>0 AND lo<=hi UNION ALL SELECT n+step FROM seq CROSS JOIN bounds WHERE n+step<=hi) SELECT n FROM seq ORDER BY n;

-- Hierarchy depth and ancestor paths: 3:0,2:1,1:2.
WITH RECURSIVE e(id,manager) AS (VALUES(1,NULL),(2,1),(3,2)),a(id,manager,depth,path) AS (SELECT id,manager,0,PRINTF('/%d/',id) FROM e WHERE id=3 UNION ALL SELECT e.id,e.manager,a.depth+1,a.path||e.id||'/' FROM a JOIN e ON e.id=a.manager WHERE INSTR(a.path,PRINTF('/%d/',e.id))=0 AND a.depth<100) SELECT id,depth FROM a ORDER BY depth;

-- Graph reachability and cycle handling: 1,2,3,4.
WITH RECURSIVE edges(a,b) AS (VALUES(1,2),(2,3),(3,1),(2,4)),reach(node) AS (SELECT 1 UNION SELECT e.b FROM reach r JOIN edges e ON e.a=r.node) SELECT node FROM reach ORDER BY node;

-- Recursive state calculations: 0:1,1:1,2:2,3:6,4:24,5:120.
WITH RECURSIVE f(n,fact) AS (SELECT 0,1 UNION ALL SELECT n+1,fact*(n+1) FROM f WHERE n<5) SELECT * FROM f ORDER BY n;

-- Logical SQL execution order: IT,150.
WITH e(d,s) AS (VALUES('IT',90),('IT',60),('HR',50),('HR',70),('HR',NULL)),g AS (SELECT d,SUM(s) AS total FROM e WHERE s IS NOT NULL GROUP BY d HAVING SUM(s)>100),r AS (SELECT *,DENSE_RANK() OVER(ORDER BY total DESC) AS rn FROM g) SELECT d,total FROM r WHERE rn=1;

-- Subquery in SELECT versus JOIN: 1:2,30; 2:0,NULL.
WITH c(id) AS (VALUES(1),(2)),o(cid,amount) AS (VALUES(1,10),(1,20)) SELECT id,(SELECT COUNT(*) FROM o WHERE cid=c.id) AS n,(SELECT SUM(amount) FROM o WHERE cid=c.id) AS total FROM c ORDER BY id;

-- Relational division and nested correlation: 1.
WITH c(id) AS (VALUES(1),(2)),req(p) AS (VALUES('A'),('B')),buy(id,p) AS (VALUES(1,'A'),(1,'B'),(2,'A')) SELECT c.id FROM c WHERE NOT EXISTS(SELECT 1 FROM req r WHERE NOT EXISTS(SELECT 1 FROM buy b WHERE b.id=c.id AND b.p=r.p));
