# Repository instructions

## Project context

- This repository is the `dbt_pipeline` dbt project and uses the Snowflake adapter.
- Models are organized into `models/staging/` and `models/marts/`.
- Staging models are views; mart models are tables. Keep changes in the appropriate layer and follow existing project configuration.
- Use `source()` for raw inputs and `ref()` for dependencies on project models. Do not hard-code relations to other project models.
- Reusable SQL logic belongs in `macros/`. Add singular data tests under `tests/` and model/source properties and generic tests in YAML alongside their models.

## Change guidelines

- Inspect related models, macros, YAML properties, and tests before changing a data contract.
- Preserve existing model semantics unless the requested change explicitly requires a behavior change.
- Keep SQL readable and consistent with nearby files: lowercase SQL keywords, explicit column lists where practical, and clear CTEs for multi-step transformations.
- For new or changed metrics, define the calculation and sign/precision conventions explicitly, propagate the metric through dependent models, document it, and test its invariants.
- Add or update dbt tests for key constraints and business rules. Prefer singular tests in `tests/` when validating cross-column or business logic.
- Do not commit credentials, account identifiers that are not already public project configuration, compiled output, logs, or installed packages.
- Do not modify generated files under `target/`, dependency files under `dbt_packages/`, or runtime logs unless the request specifically concerns them.

## Validation

- Run the narrowest relevant dbt checks first, such as `dbt parse` and selected model/test commands.
- Run `dbt build` when the change affects model SQL and the configured Snowflake profile and credentials are available.
- Never invent credentials or replace a failed database-backed check with a claim that it passed. Clearly report checks blocked by missing profile, credentials, or warehouse access.
- Inspect the final diff and run `git diff --check` before handing off changes.
