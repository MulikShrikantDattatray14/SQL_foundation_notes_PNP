# Chapter 7 — Mastery checklist

Mark concepts only after explaining and solving related queries independently.

## JOIN fundamentals

- [ ] INNER JOIN
- [ ] LEFT JOIN
- [ ] RIGHT JOIN
- [ ] FULL OUTER JOIN
- [ ] CROSS JOIN distinction
- [ ] Aliases and qualified columns
- [ ] Primary/foreign key join conditions
- [ ] One-to-many expansion
- [ ] DISTINCT semantics

## Two-table questions

- [ ] Anti-join using LEFT JOIN
- [ ] NULL right-side key
- [ ] NOT EXISTS alternative
- [ ] Top customers by purchase count
- [ ] GROUP BY identity and name
- [ ] ORDER BY DESC and LIMIT
- [ ] Tie handling
- [ ] Purchase count versus spending

## Multiple tables and brand analysis

- [ ] Inspect schema and keys
- [ ] Eight e-commerce tables
- [ ] Order-line grain
- [ ] Customer-order-product join path
- [ ] Remove unnecessary tables
- [ ] February half-open range
- [ ] STRFTIME month/year
- [ ] Order-line count versus quantity versus distinct orders
- [ ] Top brands query
- [ ] Brand-product grain

## Suppliers and optimisation

- [ ] Supplier relationship path
- [ ] Country-only join fanout
- [ ] Same-country filter
- [ ] Count distinct orders per supplier
- [ ] Mixed-supplier orders
- [ ] Supplier association versus confirmed delivery
- [ ] GROUP BY versus DISTINCT
- [ ] Optimisation and query plan
- [ ] WHERE versus SELECT

## Outer join chains

- [ ] Fulfillment LEFT JOIN
- [ ] Choose preserved input
- [ ] Previous joined result as left input
- [ ] Earlier INNER JOIN removes rows
- [ ] ON versus WHERE filter
- [ ] COUNT(*) versus COUNT(right key)

## Retention and dates

- [ ] Exactly once May–October query
- [ ] Half-open six-month interval
- [ ] WHERE versus HAVING
- [ ] COUNT = 1 versus >= 1
- [ ] MAX date versus current date
- [ ] Dynamic date bounds
- [ ] Date storage and month-end edge cases
- [ ] Solve five questions independently

[Interactive checklist](Flashcards.html#mastery) · [Notes](Notes.md) · [Index](../README.md)
