-- Chapter 6: fresh SQLite database. Sample dates/payment IDs are synthetic.
SELECT 'Mulik' || ' ' || 'Shrikant' || ' ' || 'Dattatray';
-- CONCAT requires SQLite 3.44+: SELECT CONCAT('Mulik',' ','Shrikant',' ','Dattatray');
SELECT SUBSTR('Bangalore',1,4), SUBSTR('Bangalore',2,4);
SELECT INSTR('Bangalore','a'), INSTR('Bangalore','z');
SELECT 'Rahul' LIKE 'Rah%', SUBSTR('Rahul',1,3);
CREATE TABLE emails (email_id TEXT);
INSERT INTO emails VALUES ('abhishek@gmail.com'),('mulik.shrikant.dattatray@example.com'),('sp@rediffmail.com');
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


-- Advanced string supplement; synthetic self-contained examples.
SELECT REPLACE('AB-123-CD','-',''),REPLACE('banana','a','o'),REPLACE('abc','','x');
SELECT LENGTH('banana')-LENGTH(REPLACE('banana','a','')), (LENGTH('abcabcabc')-LENGTH(REPLACE('abcabcabc','abc','')))/NULLIF(LENGTH('abc'),0);
WITH t(id,phone) AS (VALUES(1,'98765-43210'),(2,'(98765) 43210')) SELECT id,REPLACE(REPLACE(REPLACE(REPLACE(phone,'-',''),' ',''),'(',''),')','') FROM t;
WITH t(customer,product) AS (VALUES('A','Pen'),('A','Pen'),('A','Book'),('B','Laptop'),('B',NULL)),d AS (SELECT DISTINCT customer,product FROM t WHERE product IS NOT NULL),w AS (SELECT customer,GROUP_CONCAT(product,' | ') OVER(PARTITION BY customer ORDER BY product ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS products,ROW_NUMBER() OVER(PARTITION BY customer ORDER BY product) AS rn FROM d) SELECT customer,products FROM w WHERE rn=1 ORDER BY customer;
-- SQLite 3.44+: SELECT GROUP_CONCAT(product,' | ' ORDER BY product) FROM ...;
WITH RECURSIVE input(id,s) AS (VALUES(1,'red,blue,,green,'),(2,''),(3,NULL)),split(id,pos,token,rest) AS (SELECT id,0,NULL,s||',' FROM input WHERE s IS NOT NULL UNION ALL SELECT id,pos+1,SUBSTR(rest,1,INSTR(rest,',')-1),SUBSTR(rest,INSTR(rest,',')+1) FROM split WHERE rest<>'') SELECT id,pos,token FROM split WHERE pos>0 ORDER BY id,pos;
WITH RECURSIVE input(id,s) AS (VALUES(1,'a/b/c.txt'),(2,'single'),(3,'a/')),split(id,pos,token,rest) AS (SELECT id,0,NULL,s||'/' FROM input UNION ALL SELECT id,pos+1,SUBSTR(rest,1,INSTR(rest,'/')-1),SUBSTR(rest,INSTR(rest,'/')+1) FROM split WHERE rest<>''),r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY id ORDER BY pos DESC) AS rn FROM split WHERE pos>0) SELECT id,token FROM r WHERE rn=1 ORDER BY id;
WITH RECURSIVE input(s,t) AS (VALUES('banana','ana')),p(i,s,t) AS (SELECT 1,s,t FROM input WHERE LENGTH(t)>0 AND LENGTH(s)>=LENGTH(t) UNION ALL SELECT i+1,s,t FROM p WHERE i+LENGTH(t)<=LENGTH(s)) SELECT COUNT(*) AS overlapping_matches FROM p WHERE SUBSTR(s,i,LENGTH(t))=t;
WITH RECURSIVE input(id,s) AS (VALUES(1,'AB001-C9'),(2,'abc'),(3,''),(4,NULL)),scan(id,s,pos,digits) AS (SELECT id,s,1,CASE WHEN s IS NULL THEN NULL ELSE '' END FROM input UNION ALL SELECT id,s,pos+1,digits||CASE WHEN SUBSTR(s,pos,1) GLOB '[0-9]' THEN SUBSTR(s,pos,1) ELSE '' END FROM scan WHERE pos<=LENGTH(s)) SELECT id,digits FROM scan WHERE s IS NULL OR pos>LENGTH(s) ORDER BY id;
SELECT 'AB12' GLOB '*[0-9]*','123' NOT GLOB '*[^0-9]*','50%' LIKE '%!%%' ESCAPE '!',PRINTF('%05d',42);
WITH RECURSIVE input(id,s) AS (VALUES(1,'Level'),(2,'hello'),(3,''),(4,NULL)),norm AS (SELECT id,LOWER(s) AS s FROM input),scan(id,s,pos,ok) AS (SELECT id,s,1,CASE WHEN s IS NULL THEN NULL ELSE 1 END FROM norm UNION ALL SELECT id,s,pos+1,ok AND SUBSTR(s,pos,1)=SUBSTR(s,LENGTH(s)-pos+1,1) FROM scan WHERE pos<=LENGTH(s)/2) SELECT id,ok AS palindrome FROM scan WHERE s IS NULL OR pos>LENGTH(s)/2 ORDER BY id;
WITH RECURSIVE input(side,s) AS (VALUES('A','listen'),('B','silent')),p(side,s,i) AS (SELECT side,LOWER(s),1 FROM input WHERE LENGTH(s)>0 UNION ALL SELECT side,s,i+1 FROM p WHERE i<LENGTH(s)),freq AS (SELECT side,SUBSTR(s,i,1) AS ch,COUNT(*) AS n FROM p GROUP BY side,ch),a AS (SELECT ch,n FROM freq WHERE side='A'),b AS (SELECT ch,n FROM freq WHERE side='B'),ab AS (SELECT * FROM a EXCEPT SELECT * FROM b),ba AS (SELECT * FROM b EXCEPT SELECT * FROM a) SELECT NOT EXISTS(SELECT 1 FROM ab) AND NOT EXISTS(SELECT 1 FROM ba) AS anagram;
WITH t(id,email) AS (VALUES(1,'a@EXAMPLE.com'),(2,'b@example.com'),(3,'bad'),(4,'x@@z'),(5,NULL)) SELECT LOWER(SUBSTR(email,INSTR(email,'@')+1)) AS domain,COUNT(DISTINCT id) FROM t WHERE INSTR(email,'@')>1 AND INSTR(email,'@')<LENGTH(email) AND LENGTH(email)-LENGTH(REPLACE(email,'@',''))=1 GROUP BY domain;
WITH t(s) AS (VALUES('1234567890'),('12'),(NULL)) SELECT CASE WHEN s IS NULL THEN NULL WHEN LENGTH(s)<=4 THEN '****' ELSE '****'||SUBSTR(s,-4) END AS masked FROM t;


-- Supplement — JSON and semi-structured data
-- JSON storage and versions: Version varies; validity 1.
SELECT sqlite_version(),json_valid('{"a":1}');

-- Paths and scalar extraction: 20; [1,2].
SELECT json_extract('{"a":[10,20],"b":"Pune"}','$.a[#-1]'),json_extract('{"a":1,"b":2}','$.a','$.b');

-- JSON operators and types: Text null; SQL NULL; text null; SQL NULL; integer.
SELECT '{"a":null}'->'$.a', '{"a":null}'->>'$.a',json_type('{"a":null}','$.a'),json_type('{}','$.a'),typeof(json_extract('{"a":true}','$.a'));

-- Validation and safe extraction: 1 object 10; 2 NULL NULL; 3 NULL NULL; 4 array NULL.
WITH t(id,j) AS (VALUES(1,'{"a":10}'),(2,'bad'),(3,NULL),(4,'[]')) SELECT id,CASE WHEN json_valid(j) THEN json_type(j) END AS shape,CASE WHEN json_valid(j) THEN json_extract(j,'$.a') END AS a FROM t ORDER BY id;

-- Numeric types and missingness: integer 10; text NULL; true NULL; null NULL; NULL NULL.
WITH t(j) AS (VALUES('{"a":10}'),('{"a":"bad"}'),('{"a":true}'),('{"a":null}'),('{}')) SELECT json_type(j,'$.a'),CASE WHEN json_type(j,'$.a') IN ('integer','real') THEN json_extract(j,'$.a') END FROM t;

-- Array lengths and membership: 1,3.
WITH t(id,j) AS (VALUES(1,'["SQL","SQL","Python"]'),(2,'[]'),(3,'["Spark"]')) SELECT id,json_array_length(j) FROM t WHERE EXISTS(SELECT 1 FROM json_each(t.j) e WHERE e.type='text' AND e.value='SQL');

-- JSON_EACH flattening: 101,0,Laptop,50000; 101,1,Mouse,1000.
WITH t(id,j) AS (VALUES(101,'{"orders":[{"p":"Laptop","a":50000},{"p":"Mouse","a":1000}]}')) SELECT t.id,e.key,json_extract(e.value,'$.p'),json_extract(e.value,'$.a') FROM t CROSS JOIN json_each(t.j,'$.orders') e ORDER BY t.id,e.key;

-- Preserve parents with empty arrays: 1:2; 2:0; 3:0. Invalid record should separately be flagged.
WITH t(id,j) AS (VALUES(1,'[null,10]'),(2,'[]'),(3,'bad')) SELECT t.id,COUNT(e.key) FROM t LEFT JOIN json_each(CASE WHEN json_valid(j) THEN CASE WHEN json_type(j)='array' THEN j ELSE '[]' END ELSE '[]' END) e ON 1=1 GROUP BY t.id ORDER BY t.id;

-- Nested arrays and fanout: 1,0,A,2; 1,1,B,1; 2,0,C,3.
WITH t(j) AS (VALUES('{"orders":[{"id":1,"items":[{"p":"A","q":2},{"p":"B","q":1}]},{"id":2,"items":[{"p":"C","q":3}]}]}')) SELECT json_extract(o.value,'$.id'),i.key,json_extract(i.value,'$.p'),json_extract(i.value,'$.q') FROM t CROSS JOIN json_each(t.j,'$.orders') o CROSS JOIN json_each(o.value,'$.items') i ORDER BY o.key,i.key;

-- JSON_TREE recursive traversal: $.a[0] integer 1; $.a[1] null NULL; $.b.c text x.
SELECT fullkey,type,atom FROM json_tree('{"a":[1,null],"b":{"c":"x"}}') WHERE type NOT IN ('object','array') ORDER BY fullkey;

-- JSON construction and quoting: {"a":"[1,2]"}; {"a":[1,2]}; [1,null,"x"].
SELECT json_object('a','[1,2]'),json_object('a',json('[1,2]')),json_array(1,NULL,'x');

-- JSON aggregation and round trip: 1 array of two objects (order unspecified); 2 [].
WITH c(id) AS (VALUES(1),(2)),o(id,cid,p) AS (VALUES(10,1,'A'),(11,1,'B')) SELECT c.id,json_group_array(json_object('id',o.id,'p',o.p)) FILTER(WHERE o.id IS NOT NULL) FROM c LEFT JOIN o ON c.id=o.cid GROUP BY c.id ORDER BY c.id;

-- JSON modification and merge patch: {"a":2,"b":3}; {"a":1}; {}; [10,30]; {"b":2}.
SELECT json_set('{"a":1}','$.a',2,'$.b',3),json_insert('{"a":1}','$.a',2),json_replace('{}','$.a',2),json_remove('[10,20,30]','$[1]'),json_patch('{"a":1,"b":2}','{"a":null}');

-- Practical event transformation: 1,250; invalid event 2 requires separate quarantine.
WITH raw(id,j) AS (VALUES(1,'{"items":[{"sku":"A","qty":2,"price":100},{"sku":"B","qty":1,"price":50}]}'),(2,'invalid')),safe AS (SELECT id,CASE WHEN json_valid(j) THEN j ELSE '{}' END AS j FROM raw),items AS (SELECT safe.id,e.key,CASE WHEN e.type='object' THEN e.value ELSE '{}' END AS item FROM safe CROSS JOIN json_each(CASE WHEN json_type(j,'$.items')='array' THEN json_extract(j,'$.items') ELSE '[]' END) e) SELECT id,SUM(json_extract(item,'$.qty')*json_extract(item,'$.price')) FROM items WHERE json_type(item,'$.qty')='integer' AND json_type(item,'$.price')='integer' GROUP BY id;

-- Dialect portability and indexing: Plan depends on environment; inspect index usage.
CREATE TEMP TABLE json06_index_demo(id INTEGER PRIMARY KEY,j TEXT NOT NULL CHECK(json_valid(j))); CREATE INDEX json06_customer_idx ON json06_index_demo(json_extract(j,'$.customer_id')); EXPLAIN QUERY PLAN SELECT id FROM json06_index_demo WHERE json_extract(j,'$.customer_id')=101; DROP TABLE json06_index_demo;
