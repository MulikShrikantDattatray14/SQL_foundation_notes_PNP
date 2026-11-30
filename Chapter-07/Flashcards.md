# Chapter 7 — Interview revision flashcards

Recall before revealing each answer.

<details>
<summary>1. What does JOIN do?</summary>

Combines related rows from tables using a matching condition.

</details>

<details>
<summary>2. What does INNER JOIN preserve?</summary>

Only matching row pairs.

</details>

<details>
<summary>3. What does LEFT JOIN preserve?</summary>

All left rows, plus matching right rows; unmatched right columns become NULL.

</details>

<details>
<summary>4. What does RIGHT JOIN preserve?</summary>

All right rows, plus matching left rows.

</details>

<details>
<summary>5. What does FULL OUTER JOIN preserve?</summary>

Matches and unmatched rows from both sides.

</details>

<details>
<summary>6. What does CROSS JOIN produce without a matching restriction?</summary>

Cartesian combinations.

</details>

<details>
<summary>7. When did SQLite add RIGHT and FULL OUTER JOIN?</summary>

Version 3.39.0.

</details>

<details>
<summary>8. What is ON used for?</summary>

Specifying the matching condition.

</details>

<details>
<summary>9. What does JOIN without an explicit type usually mean?</summary>

INNER JOIN.

</details>

<details>
<summary>10. Why use table aliases?</summary>

To shorten references and qualify ambiguous column names.

</details>

<details>
<summary>11. What is the SQLite alternative to SQL Server string +?</summary>

The || concatenation operator.

</details>

<details>
<summary>12. Why can a customer appear multiple times after joining orders?</summary>

One customer may have multiple matching orders.

</details>

<details>
<summary>13. Is one-to-many expansion an unrestricted CROSS JOIN?</summary>

No.

</details>

<details>
<summary>14. Does DISTINCT apply only to the first selected column?</summary>

No; it applies to the complete selected combination.

</details>

<details>
<summary>15. How do you find customers who never ordered?</summary>

LEFT JOIN orders and filter WHERE O.order_id IS NULL.

</details>

<details>
<summary>16. Why use a non-null right-side key for an anti-join?</summary>

Its NULL in the joined result indicates absence of a match.

</details>

<details>
<summary>17. Can INNER JOIN directly preserve customers with no orders?</summary>

No.

</details>

<details>
<summary>18. Can FULL OUTER JOIN solve the anti-join question?</summary>

Yes, with appropriate filters; LEFT JOIN is simpler.

</details>

<details>
<summary>19. What is the alternative existence-based anti-join?</summary>

WHERE NOT EXISTS a matching order.

</details>

<details>
<summary>20. Why is grouping by customer name alone risky?</summary>

Different customers may share a name.

</details>

<details>
<summary>21. How do you identify top customers by purchase frequency?</summary>

Group by customer identity, count orders, sort descending, LIMIT 10.

</details>

<details>
<summary>22. What is the SQLite equivalent of TOP 10?</summary>

LIMIT 10 at the end of the query.

</details>

<details>
<summary>23. Does LIMIT 10 include all tied records?</summary>

No; it returns at most ten rows.

</details>

<details>
<summary>24. How do you make top-N tie ordering deterministic?</summary>

Add a stable secondary ORDER BY key.

</details>

<details>
<summary>25. How do you identify top customers by spending?</summary>

SUM of an order-level amount instead of COUNT.

</details>

<details>
<summary>26. Why does the instructor recommend writing JOIN conditions first?</summary>

To establish the required relationship path before choosing outputs.

</details>

<details>
<summary>27. How do you preview one row of a SQLite table?</summary>

SELECT * FROM table_name LIMIT 1.

</details>

<details>
<summary>28. How do you inspect columns in SQLite?</summary>

PRAGMA table_info(table_name).

</details>

<details>
<summary>29. How do you inspect declared foreign keys?</summary>

PRAGMA foreign_key_list(table_name).

</details>

<details>
<summary>30. What is the orderdetails table's grain?</summary>

One order line in the practice schema.

</details>

<details>
<summary>31. What connects customers to orders?</summary>

customer_id.

</details>

<details>
<summary>32. What connects orders to orderdetails?</summary>

order_id.

</details>

<details>
<summary>33. What connects orderdetails to products?</summary>

product_id.

</details>

<details>
<summary>34. Which table stores brand in the practice schema?</summary>

products.

</details>

<details>
<summary>35. Which three tables suffice for February brand ranking?</summary>

orders, orderdetails and products.

</details>

<details>
<summary>36. When might customers also be necessary for brand ranking?</summary>

When customer information or customer existence is required.

</details>

<details>
<summary>37. What is the half-open date range for February 2021?</summary>

order_date >= '2021-02-01' AND order_date &lt; '2021-03-01'.

</details>

<details>
<summary>38. What is the SQLite MONTH/YEAR alternative?</summary>

STRFTIME('%m',date) and STRFTIME('%Y',date).

</details>

<details>
<summary>39. Why use an exclusive next-month boundary?</summary>

It includes timestamps throughout the final day without accidentally including the next month.

</details>

<details>
<summary>40. What does COUNT(*) measure after joining order lines?</summary>

Matching order-line rows.

</details>

<details>
<summary>41. What measures units sold?</summary>

SUM(quantity).

</details>

<details>
<summary>42. What measures orders containing a brand?</summary>

COUNT(DISTINCT order_id).

</details>

<details>
<summary>43. What happens when product_name is added to brand grouping?</summary>

The result grain becomes brand-product combinations.

</details>

<details>
<summary>44. What happens when the date filter is removed?</summary>

The query covers all available dates.

</details>

<details>
<summary>45. What is the practice join path to suppliers?</summary>

Customers → orders → orderdetails → products → suppliers.

</details>

<details>
<summary>46. Why not join customers and suppliers by country alone?</summary>

It creates unrelated same-country pairs rather than actual purchase relationships.

</details>

<details>
<summary>47. How do you filter same-country supplier associations?</summary>

WHERE C.country=S.country after joining through the actual keys.

</details>

<details>
<summary>48. Why count DISTINCT order_id per supplier?</summary>

Multiple lines from one supplier in one order must not inflate the order count.

</details>

<details>
<summary>49. Can a single order count for multiple suppliers?</summary>

Yes, when it contains products from multiple qualifying suppliers.

</details>

<details>
<summary>50. Does a supplier association prove delivery completion?</summary>

No; actual fulfillment status requires appropriate data.

</details>

<details>
<summary>51. Is SELECT DISTINCT supplier_id necessary with GROUP BY supplier_id?</summary>

Usually redundant when the output already has one row per supplier.

</details>

<details>
<summary>52. How does COUNT(DISTINCT order_id) differ from SELECT DISTINCT?</summary>

It deduplicates order IDs within the aggregate's input group.

</details>

<details>
<summary>53. Why avoid unnecessary DISTINCT?</summary>

It can add processing or temporary sorting and may hide faulty JOIN logic.

</details>

<details>
<summary>54. Should necessary distinct counts be removed for performance?</summary>

No; correctness comes first.

</details>

<details>
<summary>55. How can you inspect SQLite's query plan?</summary>

EXPLAIN QUERY PLAN followed by the query.

</details>

<details>
<summary>56. Why filter country in WHERE rather than only SELECT?</summary>

WHERE removes nonqualifying input rows; SELECT normally returns values.

</details>

<details>
<summary>57. When should you use LEFT JOIN for fulfillment?</summary>

When all order details must survive even if fulfillment records are absent.

</details>

<details>
<summary>58. Is LEFT JOIN always better than INNER JOIN?</summary>

No; choose which records must survive based on the requirement.

</details>

<details>
<summary>59. What is the left input of the second JOIN in a chain?</summary>

Conceptually the entire preceding joined result.

</details>

<details>
<summary>60. Can a later LEFT JOIN restore rows discarded by an earlier INNER JOIN?</summary>

No.

</details>

<details>
<summary>61. How do you preserve all customers across two relationships?</summary>

LEFT JOIN orders, then LEFT JOIN orderdetails on their appropriate keys.

</details>

<details>
<summary>62. Where should a right-table date restriction go to preserve unmatched left rows?</summary>

In the ON condition of the LEFT JOIN.

</details>

<details>
<summary>63. Why might WHERE on a right-side column remove unmatched rows?</summary>

NULL-extended rows do not satisfy ordinary date or equality comparisons.

</details>

<details>
<summary>64. What count returns zero for an unmatched customer?</summary>

COUNT(O.order_id), assuming non-null order keys.

</details>

<details>
<summary>65. Why can COUNT(*) return one for a customer without orders?</summary>

LEFT JOIN produces one NULL-extended result row.

</details>

<details>
<summary>66. What was the retention-offer question?</summary>

Find customers ordering exactly once during May–October 2021.

</details>

<details>
<summary>67. What date range represents May–October 2021?</summary>

From 2021-05-01 inclusive to 2021-11-01 exclusive.

</details>

<details>
<summary>68. Which clause filters individual order dates?</summary>

WHERE.

</details>

<details>
<summary>69. Which clause filters aggregate order counts?</summary>

HAVING.

</details>

<details>
<summary>70. How do you keep exactly one order per group?</summary>

HAVING COUNT(O.order_id)=1.

</details>

<details>
<summary>71. Does COUNT(order_id)>=1 mean exactly once?</summary>

No.

</details>

<details>
<summary>72. Do orders outside the target period disqualify a customer?</summary>

No, unless the business explicitly requires that.

</details>

<details>
<summary>73. How do you get the dataset's latest order date?</summary>

MAX(order_date), with consistent sortable date storage.

</details>

<details>
<summary>74. How can SQLite subtract six months from a date?</summary>

DATE(date_value,'-6 months'), subject to month-end policy.

</details>

<details>
<summary>75. What is the difference between DATE('now') and MAX(order_date)?</summary>

Current date versus the latest date actually present in the dataset.

</details>

<details>
<summary>76. Is a rolling six-month period identical to six fixed calendar months?</summary>

Not necessarily.

</details>

<details>
<summary>77. What if date columns are stored as malformed strings or integers?</summary>

Inspect storage and parse according to the actual format before date operations.

</details>

<details>
<summary>78. What does a scalar one-row CROSS JOIN do in the bounds example?</summary>

Makes the single calculated date boundary available to each input row.

</details>

<details>
<summary>79. What is the simplified logical clause sequence?</summary>

FROM/JOIN/ON, WHERE, GROUP BY, HAVING, SELECT, ORDER BY, LIMIT.

</details>

<details>
<summary>80. What is the core approach to multi-table problems?</summary>

Identify grain, needed tables, relationship keys, row preservation, filters, aggregates and verify.

</details>

<details>
<summary>81. Was the classroom assignment supplied?</summary>

No; it was announced at the end.

</details>

[Interactive version](Flashcards.html) · [Notes](Notes.md) · [Index](../README.md)


## Supplement — Advanced JOIN interview patterns

<details>
<summary>82. Explain Self joins and its key edge cases.</summary>

Use separate aliases for roles of the same table. LEFT JOIN preserves employees without managers. For unordered pairs use a.id&lt;b.id to avoid self and mirrored pairs.

</details>

<details>
<summary>83. Write the Self joins practice query independently.</summary>

WITH e(id,name,manager,salary) AS (VALUES(1,'Amit',NULL,150000),(2,'Rahul',1,90000),(3,'Priya',1,100000),(4,'Neha',2,60000),(5,'Karan',2,95000)) SELECT a.name,b.name FROM e a JOIN e b ON a.manager=b.id WHERE a.salary>b.salary;

</details>

<details>
<summary>84. Predict Self joins fixture output.</summary>

One row (Karan, Rahul): employee Karan, manager Rahul; only Karan earns more than his manager.

</details>

<details>
<summary>85. Explain Unique pairs and market basket and its key edge cases.</summary>

Deduplicate order-product grain before self joining on order_id and product_id inequality. Count distinct shared orders, not raw line pairs.

</details>

<details>
<summary>86. Write the Unique pairs and market basket practice query independently.</summary>

WITH lines(o,p) AS (VALUES(1,'A'),(1,'A'),(1,'B'),(2,'A'),(2,'B'),(2,'C')),d AS (SELECT DISTINCT o,p FROM lines) SELECT a.p,b.p,COUNT(*) FROM d a JOIN d b ON a.o=b.o AND a.p&lt;b.p GROUP BY a.p,b.p ORDER BY a.p,b.p;

</details>

<details>
<summary>87. Predict Unique pairs and market basket fixture output.</summary>

A B 2; A C 1; B C 1.

</details>

<details>
<summary>88. Explain Semi join and its key edge cases.</summary>

EXISTS returns each qualifying left input row once, regardless of right multiplicity. It does not deduplicate the left table. SQLite has no SEMI JOIN keyword.

</details>

<details>
<summary>89. Write the Semi join practice query independently.</summary>

WITH c(id) AS (VALUES(1),(2),(3)),o(cid) AS (VALUES(1),(1),(3),(NULL)) SELECT id FROM c WHERE EXISTS(SELECT 1 FROM o WHERE cid=c.id) ORDER BY id;

</details>

<details>
<summary>90. Predict Semi join fixture output.</summary>

1,3.

</details>

<details>
<summary>91. Explain Anti join and its key edge cases.</summary>

NOT EXISTS tests absence. LEFT JOIN plus non-NULL matched identifier IS NULL is equivalent for matching semantics. NOT IN nullable trap covered in Chapter 5. Restrict qualifying right rows inside ON/subquery.

</details>

<details>
<summary>92. Write the Anti join practice query independently.</summary>

WITH c(id) AS (VALUES(1),(2),(3)),o(cid,status) AS (VALUES(1,'paid'),(2,'pending'),(NULL,'paid')) SELECT id FROM c WHERE NOT EXISTS(SELECT 1 FROM o WHERE cid=c.id AND status='paid') ORDER BY id;

</details>

<details>
<summary>93. Predict Anti join fixture output.</summary>

2,3.

</details>

<details>
<summary>94. Explain Non-equi range join and its key edge cases.</summary>

Join by inequalities rather than only equality. Use disjoint half-open bands [low,high), and explicit NULL upper bound for open-ended band. LEFT JOIN exposes uncovered values; overlaps cause multiple matches.

</details>

<details>
<summary>95. Write the Non-equi range join practice query independently.</summary>

WITH p(id,price) AS (VALUES(1,99),(2,100),(3,500),(4,NULL)),b(label,lo,hi) AS (VALUES('low',0,100),('mid',100,500),('high',500,NULL)) SELECT p.id,b.label FROM p LEFT JOIN b ON p.price>=b.lo AND (p.price&lt;b.hi OR b.hi IS NULL) ORDER BY p.id;

</details>

<details>
<summary>96. Predict Non-equi range join fixture output.</summary>

low,mid,high,NULL.

</details>

<details>
<summary>97. Explain Temporal joins and its key edge cases.</summary>

Match business key and validity range: event >= valid_from AND (event &lt; valid_to OR valid_to IS NULL). Assumes normalized timestamps and nonoverlapping valid ranges. As-of latest effective version, interval overlap, merging and concurrency are already in Chapter 16.

</details>

<details>
<summary>98. Write the Temporal joins practice query independently.</summary>

WITH e(id,k,ts) AS (VALUES(1,'A','2026-01-01'),(2,'A','2026-02-01'),(3,'B','2026-02-01')),h(k,v,start,end) AS (VALUES('A','old','2026-01-01','2026-02-01'),('A','new','2026-02-01',NULL)) SELECT e.id,h.v FROM e LEFT JOIN h ON e.k=h.k AND e.ts>=h.start AND (e.ts&lt;h.end OR h.end IS NULL) ORDER BY e.id;

</details>

<details>
<summary>99. Predict Temporal joins fixture output.</summary>

old,new,NULL.

</details>

<details>
<summary>100. Explain Nearest match and its key edge cases.</summary>

Join candidate observations, rank absolute distance per left ID, resolve ties with deterministic business rule. For nearest time use JULIANDAY or integer epoch at appropriate precision; filter candidates if tolerance required. LEFT JOIN preserves no candidates.

</details>

<details>
<summary>101. Write the Nearest match practice query independently.</summary>

WITH a(id,x) AS (VALUES(1,10),(2,20)),b(id,x) AS (VALUES(1,8),(2,12),(3,21)),r AS (SELECT a.id AS aid,b.id AS bid,ROW_NUMBER() OVER(PARTITION BY a.id ORDER BY ABS(a.x-b.x),b.id) AS rn FROM a LEFT JOIN b ON ABS(a.x-b.x)&lt;=3) SELECT aid,bid FROM r WHERE rn=1 ORDER BY aid;

</details>

<details>
<summary>102. Predict Nearest match fixture output.</summary>

(1,1),(2,3).

</details>