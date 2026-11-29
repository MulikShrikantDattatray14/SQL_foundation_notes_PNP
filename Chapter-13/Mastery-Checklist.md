# Chapter 13 — Mastery checklist

Mark only after explaining and solving independently.

## Ranking foundations

- [ ] What are the three ranking functions taught?
- [ ] Do ranking functions take a column argument?
- [ ] What does PARTITION BY do for ranking?
- [ ] What does DESC do for ranking numeric values?
- [ ] What does ASC do?
- [ ] Does ranking collapse rows?
- [ ] Does window ORDER BY guarantee final output order?
- [ ] Why aggregate orders before ranking monthly payments?
- [ ] How to extract year-month in SQLite?
- [ ] Does grouping by month automatically generate all twelve months?
- [ ] What are the classroom payment 1 top three months?
- [ ] What is the reported payment 1 February amount?
- [ ] What are the classroom payment 2 top three months?
- [ ] Why use a CTE before ranking monthly totals?

## Ranking and ties

- [ ] What does RANK do with equal order keys?
- [ ] Does RANK skip ranks after ties?
- [ ] What is RANK for 98,78,78,45,45?
- [ ] What RANK does a following 35 receive?
- [ ] How is RANK calculated for descending non-NULL marks?
- [ ] What does DENSE_RANK do with ties?
- [ ] What is DENSE_RANK for 98,78,78,45,45?
- [ ] What DENSE_RANK does a following 35 receive?
- [ ] How is DENSE_RANK calculated for descending non-NULL marks?
- [ ] What does ROW_NUMBER assign?
- [ ] What is ROW_NUMBER for five rows?
- [ ] Is tied ROW_NUMBER assignment deterministic without a tie-breaker?
- [ ] How can tied rows be numbered deterministically?
- [ ] Should a unique key be added to RANK when marks ties must survive?
- [ ] If all marks are equal, what are RANK and DENSE_RANK?
- [ ] If all ordering keys are unique, how do the three functions compare?
- [ ] Does ROW_NUMBER permanently create a primary key?
- [ ] Which ranking function is best universally?

## Top-N and dialect differences

- [ ] Which function selects exactly N available rows per partition?
- [ ] Which function selects top N distinct value levels?
- [ ] Which function expresses competition positions?
- [ ] Can RANK&lt;=N return more than N rows?
- [ ] Can RANK&lt;=N return fewer than N rows even with at least N input rows?
- [ ] Can DENSE_RANK&lt;=N return more than N rows?
- [ ] How to find second-highest distinct salary?
- [ ] Can RANK=2 be absent when first place is tied?
- [ ] How to preserve all maximum-value ties?
- [ ] Can SQLite filter a window function directly in WHERE?
- [ ] Does SQL Server require ranking window ORDER BY?
- [ ] Does SQLite support ROW_NUMBER() OVER()?
- [ ] What is SQLite RANK() OVER() without ordering?
- [ ] What is SQLite DENSE_RANK() OVER() without ordering?
- [ ] Does SQLite prohibit ORDER BY inside a CTE?

## Cumulative sum interview

- [ ] What is the intended original mark sequence?
- [ ] What are its cumulative sums?
- [ ] Why does sorting jumbled IDs change intermediate totals?
- [ ] Does changing order change the final integer sum?
- [ ] What classroom trick assigns arbitrary row numbers?
- [ ] What alternative constant does the instructor mention?
- [ ] Why does the trick satisfy SQL Server ordering syntax?
- [ ] Does constant ordering guarantee original scan or insertion order?
- [ ] Do SQL tables possess an inherent logical order?
- [ ] Can a missing original sequence reliably be reconstructed?
- [ ] How to preserve ingestion order?
- [ ] Does SQLite rowid always represent original business order?
- [ ] How to use row numbers for deterministic cumulative sum?
- [ ] Is row numbering necessary when a sequence already exists?
- [ ] Why use final ORDER BY rn?

## Last-N interview and practice

- [ ] What is the second classroom interview question?
- [ ] Was a complete instructor solution present?
- [ ] What must be established before selecting last rows?
- [ ] What fixed range selects the last ten of exactly 100 numbered rows?
- [ ] Why is hardcoding 91–100 fragile?
- [ ] What window expression gives total input count?
- [ ] What dynamic predicate retrieves last N numbered rows?
- [ ] For 100 rows and N=10, which positions qualify?
- [ ] For 7 rows and N=10, how many qualify?
- [ ] For empty input, how many qualify?
- [ ] How can reverse numbering retrieve last N?
- [ ] Why does COUNT(*) OVER(ORDER BY key) differ from OVER()?
- [ ] How to avoid exposing helper columns?
- [ ] What is the overall ranking interview framework?


## Supplement — Advanced ranking and deduplication

- [ ] Explain Top-N tie policy and its edge cases.
- [ ] Write the Top-N tie policy practice query.
- [ ] Predict Top-N tie policy fixture output.
- [ ] Explain Top N with boundary ties and its edge cases.
- [ ] Write the Top N with boundary ties practice query.
- [ ] Predict Top N with boundary ties fixture output.
- [ ] Explain Top percentage and minimum group size and its edge cases.
- [ ] Write the Top percentage and minimum group size practice query.
- [ ] Predict Top percentage and minimum group size fixture output.
- [ ] Explain Multiple ranking dimensions and its edge cases.
- [ ] Write the Multiple ranking dimensions practice query.
- [ ] Predict Multiple ranking dimensions fixture output.
- [ ] Explain Rank aggregate metrics before filtering and its edge cases.
- [ ] Write the Rank aggregate metrics before filtering practice query.
- [ ] Predict Rank aggregate metrics before filtering fixture output.
- [ ] Explain Duplicate classification and its edge cases.
- [ ] Write the Duplicate classification practice query.
- [ ] Predict Duplicate classification fixture output.
- [ ] Explain Flag all duplicate records versus excess records and its edge cases.
- [ ] Write the Flag all duplicate records versus excess records practice query.
- [ ] Predict Flag all duplicate records versus excess records fixture output.
- [ ] Explain Deterministic survivor selection and its edge cases.
- [ ] Write the Deterministic survivor selection practice query.
- [ ] Predict Deterministic survivor selection fixture output.
- [ ] Explain Latest and earliest records and its edge cases.
- [ ] Write the Latest and earliest records practice query.
- [ ] Predict Latest and earliest records fixture output.
- [ ] Explain Latest record versus latest qualifying record and its edge cases.
- [ ] Write the Latest record versus latest qualifying record practice query.
- [ ] Predict Latest record versus latest qualifying record fixture output.
- [ ] Explain Retrieve first and last attributes together and its edge cases.
- [ ] Write the Retrieve first and last attributes together practice query.
- [ ] Predict Retrieve first and last attributes together fixture output.
- [ ] Explain Safe duplicate deletion and its edge cases.
- [ ] Write the Safe duplicate deletion practice query.
- [ ] Predict Safe duplicate deletion fixture output.
- [ ] Explain Prevent duplicate keys and its edge cases.
- [ ] Write the Prevent duplicate keys practice query.
- [ ] Predict Prevent duplicate keys fixture output.
- [ ] Explain Rank gaps and adjacent distinct levels and its edge cases.
- [ ] Write the Rank gaps and adjacent distinct levels practice query.
- [ ] Predict Rank gaps and adjacent distinct levels fixture output.
- [ ] Explain Deduplication versus reconciliation and its edge cases.
- [ ] Write the Deduplication versus reconciliation practice query.
- [ ] Predict Deduplication versus reconciliation fixture output.


## Supplement — Pagination and sampling

- [ ] Explain LIMIT and OFFSET and edge cases.
- [ ] Write the LIMIT and OFFSET practice query.
- [ ] Predict LIMIT and OFFSET fixture output.
- [ ] Explain Deep offset and page counts and edge cases.
- [ ] Write the Deep offset and page counts practice query.
- [ ] Predict Deep offset and page counts fixture output.
- [ ] Explain ROW_NUMBER pagination and edge cases.
- [ ] Write the ROW_NUMBER pagination practice query.
- [ ] Predict ROW_NUMBER pagination fixture output.
- [ ] Explain Keyset pagination and edge cases.
- [ ] Write the Keyset pagination practice query.
- [ ] Predict Keyset pagination fixture output.
- [ ] Explain Composite cursor and ties and edge cases.
- [ ] Write the Composite cursor and ties practice query.
- [ ] Predict Composite cursor and ties fixture output.
- [ ] Explain Mixed direction and nullable keys and edge cases.
- [ ] Write the Mixed direction and nullable keys practice query.
- [ ] Predict Mixed direction and nullable keys fixture output.
- [ ] Explain Previous page and has_more and edge cases.
- [ ] Write the Previous page and has_more practice query.
- [ ] Predict Previous page and has_more fixture output.
- [ ] Explain Concurrent changes and cursor contract and edge cases.
- [ ] Write the Concurrent changes and cursor contract practice query.
- [ ] Predict Concurrent changes and cursor contract fixture output.
- [ ] Explain Batch processing and checkpoints and edge cases.
- [ ] Write the Batch processing and checkpoints practice query.
- [ ] Predict Batch processing and checkpoints fixture output.
- [ ] Explain Random fixed-size sample and edge cases.
- [ ] Write the Random fixed-size sample practice query.
- [ ] Predict Random fixed-size sample fixture output.
- [ ] Explain Approximate Bernoulli sample and edge cases.
- [ ] Write the Approximate Bernoulli sample practice query.
- [ ] Predict Approximate Bernoulli sample fixture output.
- [ ] Explain Deterministic sampling and buckets and edge cases.
- [ ] Write the Deterministic sampling and buckets practice query.
- [ ] Predict Deterministic sampling and buckets fixture output.
- [ ] Explain Stratified fixed-count sampling and edge cases.
- [ ] Write the Stratified fixed-count sampling practice query.
- [ ] Predict Stratified fixed-count sampling fixture output.
- [ ] Explain Weighted sampling concept and edge cases.
- [ ] Write the Weighted sampling concept practice query.
- [ ] Predict Weighted sampling concept fixture output.
- [ ] Explain Sampling bias and validation and edge cases.
- [ ] Write the Sampling bias and validation practice query.
- [ ] Predict Sampling bias and validation fixture output.
- [ ] Explain Index and pagination plan and edge cases.
- [ ] Write the Index and pagination plan practice query.
- [ ] Predict Index and pagination plan fixture output.
