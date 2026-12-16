# Project overview

## Vision

Build a hands-on, end-to-end analytics project and a public portfolio site that together move me from a Power BI-focused BI Analyst toward a versatile Analytics Engineer / Data Analyst, targeting remote roles worldwide.

## Objectives

- Become strong in SQL, data modeling / ETL, and Python for analytics, in that priority order.
- Understand how SQL and Python complement each other in real workflows.
- Produce proof a recruiter can read without talking to me: written case studies, a documented flagship project, and a site that presents them.

## Constraints

- About 8-10 hours a week; target of 4-6 months before applying, with a first presentable version (README plus one finished case study) in 6-8 weeks.
- Windows machine. Postgres runs locally in Docker. Power BI Desktop runs on the same machine.
- All public content is in English. No employer data or code.
- Power BI Pro license lasts about one year and belongs to an employer.

## Scope

**In scope**
- One flagship project built on the Olist dataset plus a synthetic marketing-spend source and one public API, with raw / staging / marts layers and a star schema (see ADR 0001).
- Two small case studies: one SQL-only, one Python analysis.
- Plain SQL first, then dbt-core with tests and docs.
- A Power BI semantic model and dashboard on the marts, with screenshots and a short video.
- A Makefile and GitHub Actions CI.
- The portfolio site: Astro, Tailwind and MDX, deployed early and extended each phase.

**Optional, cut first if time runs short**
- A small scikit-learn use (for example RFM segmentation).
- An orchestrator (Prefect or Dagster).
- Metabase or Tableau demos.
- A cloud warehouse.
- A live Power BI embed.

**Out of scope**
- NoSQL sources, Airbyte-style ingestion tools, and ML as a pillar.

## How we work

- I write the core SQL and Python. Claude gives exercises with acceptance criteria, reviews solutions, and discusses alternatives.
- Claude writes boilerplate (Docker setup, scaffolding, site plumbing) and explains what, why, alternatives and best practices for each.
- Claude walks through prerequisites and installation step by step (Git, Docker, Postgres, Python environment, dbt, Node and Astro, and so on) whenever a phase needs them.

## Roadmap

| Phase | Duration | Focus |
| --- | --- | --- |
| 0 | 1-2 weeks | Tooling setup with guided installs, plus a baseline SQL and Python diagnostic |
| 1 | 4-5 weeks | SQL foundations, finishing with the SQL-only case study |
| 2 | 3-4 weeks | Flagship raw layer: Python loaders, API and synthetic sources, first full load |
| 3 | 4-5 weeks | Staging and marts in plain SQL, then migration to dbt with tests |
| 4 | 3 weeks | Python analysis case study on the marts |
| 5 | 3 weeks | Power BI layer on the star schema, screenshots and video |
| 6 | 2-3 weeks | Daily batches, backfills, Makefile and CI |
| 7 | optional | Small scikit-learn use |

The portfolio site gets a minimal deployed skeleton in week 3-4, then one new case study published per phase. Phase 3 is the main risk, so its time is protected first.

## Python libraries by phase

- **Phases 0-1:** Python basics, virtual environments, and `pandas` plus `SQLAlchemy` for reading query results into DataFrames.
- **Phase 2:** `requests` (API source), `SQLAlchemy` (loading), `pandas`, and `Faker` plus `NumPy` for the synthetic source.
- **Phase 4:** `pandas` in depth, `NumPy`, `Matplotlib`, `Seaborn` and `Plotly`.
- **Phase 7 (optional):** `scikit-learn`.

## Repository structure

Folders are created only when their phase starts, so the repo never holds empty scaffolding.

```
bi-data-py/
├── README.md, CONTEXT.md, CLAUDE.md
├── docs/                 # PROJECT.md, adr/, agents/
├── projects/
│   └── olist-warehouse/  # flagship: ingestion/, sql/, dbt/, powerbi/, README.md
├── case-studies/
│   ├── sql-<topic>/
│   └── python-<topic>/
└── site/                 # Astro portfolio
```

Each case study and the flagship has its own README, which is the written narrative the site renders.

## Definition of done per phase

A phase is finished when it produces something a recruiter could see:

1. Working code or models, committed.
2. A written README or case-study section (context, approach, findings).
3. A short "what I learned" note, in my own words, reviewed by Claude as a check on understanding.

Milestones: Phase 1 ends with the published SQL case study, Phase 3 with a passing `dbt build`, and Phase 5 with the Power BI screenshots and video.
