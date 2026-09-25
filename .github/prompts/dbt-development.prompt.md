---
description: Implement or update dbt models, tests, macros, and documentation in this Snowflake project.
---

Implement the following dbt change in this repository:

${input:change:Describe the requested data or modeling change}

Before editing, inspect the relevant models, sources, macros, YAML properties, and tests. Follow `.github/copilot-instructions.md` and existing project conventions.

When implementing:

1. Keep raw-source cleanup in `models/staging/` and business transformations in `models/marts/`.
2. Use `source()` and `ref()` for relation dependencies; reuse or add macros only for genuinely reusable SQL logic.
3. Propagate changed columns through dependent models and update their YAML descriptions and tests.
4. Add focused tests for the requested business rules, including boundary cases where relevant.
5. Avoid unrelated refactors and never add credentials or generated artifacts.

Validate the change with the narrowest available dbt checks. Run `dbt parse` and `git diff --check`; run database-backed model or test commands only when the configured Snowflake profile is usable. Report exactly which checks passed or were blocked, and summarize the files changed.
