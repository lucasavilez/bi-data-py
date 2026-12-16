# Phase 1: SQL foundations (4-5 weeks)

Goal: be comfortable writing analytical SQL on your own, ending with a published SQL-only case study.

| Week | Focus |
| --- | --- |
| 1 | NULL, CASE, dates and text, join types (including the anti-join), filtering at two levels |
| 2 | CTEs, EXISTS, correlated subqueries, set operations (UNION) |
| 3 | Window functions: ROW_NUMBER, RANK, LAG/LEAD, running totals, NTILE. Redo diagnostic task 8 alone |
| 4 | Analytical patterns: cohorts, retention, funnel, month-over-month growth, top-N per group |
| 5 | SQL-only case study in `case-studies/sql-<topic>/`, with a written README |

In parallel, every week: 1-2 hours of Python basics, 3-5 interview-style SQL exercises, and the week delivered as a pull request.

Each week ends with committed SQL, a short written summary, and a "what I learned" note in your own words.

Open decision (week 1): dataset for the case study. Recommended: the Olist dataset, loaded by hand with `COPY` into its own schema.
