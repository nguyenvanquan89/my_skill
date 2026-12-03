# Rule: Coding Conventions

Priority: required  
Applies to: Implement + Refactor stages (all languages/profiles)

1. Follow `process/standards/coding-standards.md` plus the target repo’s local style/lint config.
2. Run and pass project lint/format checks before claiming implementation complete (or record waiver with owner/reason/expiry).
3. Naming, layering, and error-handling must match surrounding code unless the design explicitly changes the convention.
4. Do not mix unrelated style-only churn with behavior changes in the same delivery unit.
5. No dead code, commented-out blocks, or debug prints in the final diff without justification.
6. Public/contract surfaces changed by the implementation must remain consistent with approved design and docs.
7. Prefer small, reviewable functions/modules; extract when complexity hides behavior or testability.
