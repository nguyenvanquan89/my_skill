# Rule: Coding Conventions

Priority: required  
Applies to: Implement + Refactor stages (all languages/profiles)

1. Follow `process/standards/coding-standards.md` plus the target repo’s local style/lint/package/design-system docs.
2. Run and pass project lint/format checks before claiming implementation complete (or record waiver with owner/reason/expiry).
3. Naming of variables, functions/methods, and classes/types must be domain-clear and match project casing/style.
4. New files must live in the correct package/module layer; do not invent a parallel folder structure.
5. Split files/modules when responsibilities diverge or review/testability suffers; do not create speculative micro-files.
6. Prefer clean, maintainable, extensible structure (SRP, explicit dependencies, open seams) without speculative over-engineering.
7. Cyclomatic complexity of any new/changed function/method must be **≤ 12**; if greater, split/extract before claiming the coding stage done.
8. Nesting of `if` / `for` / `while` / equivalent control flow must be **≤ 2** levels; deeper nesting is not allowed.
9. Do not perform data-store or remote **queries inside loops** (N+1); batch/preload/join/dataloader instead unless a recorded waiver exists.
10. UI changes must use the project design system/tokens/components when available; no one-off duplicates of existing primitives.
11. Do not mix unrelated style-only churn with behavior changes in the same delivery unit.
12. No dead code, commented-out blocks, or debug prints in the final diff without justification.
13. Public/contract surfaces changed by the implementation must remain consistent with approved design and docs.
