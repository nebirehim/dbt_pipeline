---
name: dbt-development
description: Develop, debug, and validate dbt models, tests, macros, and source definitions in this Snowflake dbt project. Use when changing the analytics pipeline or its data quality checks.
---

# dbt development

Use this skill for changes to the dbt project in this repository.

## Workflow

1. Read `.github/copilot-instructions.md` and inspect the affected model lineage, source definitions, macros, YAML properties, and tests.
2. Confirm the intended grain, business meaning, null behavior, units, and sign conventions before changing a model. Preserve existing behavior outside the requested change.
3. Make the transformation in the correct layer:
   - `models/staging/` for source renaming, type cleanup, and other light normalization.
   - `models/marts/` for joins, aggregations, and business-facing models.
   - `macros/` for reusable SQL expressions or patterns.
4. Use `source()` for declared external sources and `ref()` for project models. Follow the materialization configuration in `dbt_project.yml`.
5. Update dependent models whenever a changed or new column is part of their output contract. Add useful YAML descriptions and generic tests near the model, and add singular business-rule tests under `tests/`.
6. Validate with `dbt parse` and `git diff --check`. Run the narrowest relevant `dbt test`, `dbt run`, or `dbt build` when Snowflake access is configured. Report unavailable credentials or warehouse access as blockers rather than implying database validation succeeded.
7. Review the final diff for unintended changes, generated files, logs, and secrets.

## Model and test conventions

- Keep SQL readable, use explicit output columns, and match the lowercase SQL style of neighboring files.
- Preserve model grain and avoid changing join cardinality unintentionally.
- For derived metrics, make formulas and decimal precision explicit and test their relationship to source measures.
- Use generic tests for reusable column-level guarantees such as `unique`, `not_null`, `accepted_values`, and `relationships`.
- Use singular SQL tests for business invariants, cross-column checks, and edge cases; a passing test returns zero rows.
- Do not add project-specific assumptions, dependencies, seeds, or schema changes that the request does not require.
