# Chapter 12 — Mastery checklist

Mark only after explaining and solving independently.

## Foundations

- [ ] What is a window function?
- [ ] Why use windows for top product per category?
- [ ] Why does global LIMIT 1 fail for top per category?
- [ ] Can GROUP BY plus other SQL constructs solve top per group?
- [ ] What does OVER specify?
- [ ] What does PARTITION BY do?
- [ ] What does window ORDER BY do?
- [ ] What is a window frame?
- [ ] Does GROUP BY collapse rows?
- [ ] Does an aggregate window collapse its input rows?
- [ ] Can GROUP BY and windows coexist?
- [ ] Which SQLite version introduced windows?

## Aggregate windows

- [ ] How to repeat departmental maximum on every employee?
- [ ] How to calculate a subcategory price total?
- [ ] Does sum of listed prices necessarily equal revenue?
- [ ] How to count customers per country retaining details?
- [ ] What does COUNT(customer_id) ignore?
- [ ] What does COUNT(*) count?
- [ ] How to retain order IDs with monthly counts?
- [ ] Why not group by a unique order ID and month?
- [ ] Why use year-month instead of month?
- [ ] How are multiple partition keys combined?
- [ ] How to sum per payment and month?
- [ ] What is the reported payment 1 January total?
- [ ] What is the reported payment 1 February total?
- [ ] How to preview 200 rows in SQLite?
- [ ] How to count products per brand?
- [ ] Can several window aggregates appear in SELECT?
- [ ] What does SUM(x) OVER() calculate?
- [ ] Does OVER() on a 200-row CTE see the whole source table?
- [ ] Is PARTITION BY mandatory?
- [ ] Is ORDER BY mandatory for an overall aggregate window?

## Cumulative sums and frames

- [ ] What is a running sum?
- [ ] What is SQLite's default ordered window frame?
- [ ] What are peers?
- [ ] Does default RANGE include every current peer?
- [ ] Why do identical prices share the same running total?
- [ ] Price 3 followed by seventeen 5s: cumulative value at 5?
- [ ] After three 6s, what is cumulative total?
- [ ] After one 8, what is cumulative total?
- [ ] After ten 9s, what is cumulative total?
- [ ] Sales 100,500,400: running turnover?
- [ ] How to calculate cumulative marks ordered by ID?
- [ ] Initial marks 85,75,80,95,85: total?
- [ ] Initial ascending running totals?
- [ ] Initial descending running totals?
- [ ] Does reversing order change the final sum?
- [ ] Two ID 1 rows with 85 and 95: default running total?
- [ ] What is the next cumulative total after ID 2 mark 75?
- [ ] What does ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW mean?
- [ ] How to make row-by-row running total deterministic?
- [ ] When do default RANGE and cumulative ROWS agree?
- [ ] Does window ORDER BY guarantee final display order?
- [ ] What happens if ordered by brand rather than price?

## Partitioned running totals

- [ ] What does PARTITION BY subject ORDER BY subject do?
- [ ] What does PARTITION BY subject ORDER BY marks do?
- [ ] What are the reconstructed English marks?
- [ ] English running totals by marks?
- [ ] What are reconstructed Math marks?
- [ ] Math default RANGE running totals?
- [ ] Math deterministic ROWS running totals?
- [ ] Science marks 45 and 75: running totals?
- [ ] What is the Data Analytics subject total?
- [ ] What is the Social Science subject total?
- [ ] What is the overall extended marks total?
- [ ] Does cumulative aggregation reset at a new partition?
- [ ] Why not use ORDER BY subject within a subject partition for row-wise accumulation?
- [ ] How to get daily cumulative revenue from transaction-level rows?

## Interview and correctness

- [ ] Is a CTE mandatory to sort window output?
- [ ] Why use a CTE to filter window output?
- [ ] Where can SQLite window functions appear?
- [ ] Can SQLite use DISTINCT inside a window function?
- [ ] How does SUM treat NULL?
- [ ] How are NULL partition keys grouped?
- [ ] Why not sum repeated partition totals over all detail rows?
- [ ] What is the key difference between window order and output order?
- [ ] What was the lecture's scope?
- [ ] What topics were deferred?
- [ ] What is the interview workflow?


## Supplement — Advanced window frames

- [ ] Explain Partition, order and frame and its edge cases.
- [ ] Write the Partition, order and frame practice query.
- [ ] Predict Partition, order and frame fixture output.
- [ ] Explain Default frame and peers and its edge cases.
- [ ] Write the Default frame and peers practice query.
- [ ] Predict Default frame and peers fixture output.
- [ ] Explain ROWS versus RANGE versus GROUPS and its edge cases.
- [ ] Write the ROWS versus RANGE versus GROUPS practice query.
- [ ] Predict ROWS versus RANGE versus GROUPS fixture output.
- [ ] Explain Frame boundaries and its edge cases.
- [ ] Write the Frame boundaries practice query.
- [ ] Predict Frame boundaries fixture output.
- [ ] Explain Moving average and complete frames and its edge cases.
- [ ] Write the Moving average and complete frames practice query.
- [ ] Predict Moving average and complete frames fixture output.
- [ ] Explain Calendar-time rolling windows and its edge cases.
- [ ] Write the Calendar-time rolling windows practice query.
- [ ] Predict Calendar-time rolling windows fixture output.
- [ ] Explain Centered and forward-looking windows and its edge cases.
- [ ] Write the Centered and forward-looking windows practice query.
- [ ] Predict Centered and forward-looking windows fixture output.
- [ ] Explain EXCLUDE clause and its edge cases.
- [ ] Write the EXCLUDE clause practice query.
- [ ] Predict EXCLUDE clause fixture output.
- [ ] Explain Leave-one-out statistics and its edge cases.
- [ ] Write the Leave-one-out statistics practice query.
- [ ] Predict Leave-one-out statistics fixture output.
- [ ] Explain Named windows and chaining and its edge cases.
- [ ] Write the Named windows and chaining practice query.
- [ ] Predict Named windows and chaining fixture output.
- [ ] Explain Frame-sensitive versus frame-insensitive functions and its edge cases.
- [ ] Write the Frame-sensitive versus frame-insensitive functions practice query.
- [ ] Predict Frame-sensitive versus frame-insensitive functions fixture output.
- [ ] Explain Conditional rolling aggregates and its edge cases.
- [ ] Write the Conditional rolling aggregates practice query.
- [ ] Predict Conditional rolling aggregates fixture output.
- [ ] Explain Rolling distinct counts and its edge cases.
- [ ] Write the Rolling distinct counts practice query.
- [ ] Predict Rolling distinct counts fixture output.
- [ ] Explain Running balance and prior cumulative value and its edge cases.
- [ ] Write the Running balance and prior cumulative value practice query.
- [ ] Predict Running balance and prior cumulative value fixture output.
- [ ] Explain Filtering and reporting boundaries and its edge cases.
- [ ] Write the Filtering and reporting boundaries practice query.
- [ ] Predict Filtering and reporting boundaries fixture output.
