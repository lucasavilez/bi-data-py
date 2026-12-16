# Layered Postgres warehouse with a star-schema marts layer

The flagship project runs on a single local PostgreSQL database (in Docker) organised in three schemas: raw, staging and marts, with the marts shaped as a star schema. Transformations are written first as plain SQL, then moved to dbt-core once the SQL fundamentals are solid.

We chose this because Postgres is free, reproducible and the most common relational database in job postings, a star schema is what Power BI models best, and dbt is the de facto tool in Analytics Engineer roles. Starting with plain SQL means the refactor to dbt teaches why dbt exists.

## Considered Options

- **One flat table for analysis:** fast to build, but teaches no modeling and scales poorly in Power BI.
- **A cloud warehouse (BigQuery, Snowflake):** realistic, but adds accounts, costs and network setup before the fundamentals are learned. Kept as an optional later phase.
- **Starting directly with dbt:** skips the step that explains what dbt automates.

## Consequences

- Every fact table must declare its grain.
- Moving to a cloud warehouse later means porting SQL dialect differences and the dbt adapter.
