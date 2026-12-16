# Monorepo with the portfolio site, and web-native charts before Power BI embeds

The analytics work, the case studies, the docs and the portfolio site (in `site/`) live in this single repository. On the site, interactive charts are built web-native (Plotly) first. Power BI appears as screenshots, a recorded walkthrough and a downloadable `.pbix`, and a live embed is added only if the license and tenant settings allow it.

We chose this because one repo keeps the case-study Markdown, docs and site in sync and gives recruiters a single place to look. The Power BI Pro license comes from an employer and probably ends with that job, and "Publish to web" may be disabled by the tenant, so the site must not depend on an embed that could disappear.

## Considered Options

- **Separate repos for the analytics work and the site:** cleaner separation, but the site could not read case studies directly and docs would split.
- **Power BI embeds as the primary interactive layer:** most faithful to the BI work, but fragile and license-dependent.

## Consequences

- The repo needs clear top-level READMEs so it stays navigable as it grows.
- The `site/` folder can be moved into its own repo later if needed.
