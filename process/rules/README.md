# Rules

Short mandatory constraints loaded by the orchestrator and every stage agent.

- `common.md` — always on
- `nfr-mandatory.md` — always on
- `evidence.md` — always on (what counts as proof)
- `testing.md` — always on (TDD / test quality / case classes)
- `coding-conventions.md` — required for Implement/Refactor (naming, package structure, file split, clean code, design system)
- `secure-coding.md` — required when handling untrusted input/queries/rendering (OWASP / injection)
- `change-management.md` — required for maintain/large changes/hotfixes on shared paths
- `dependencies.md` — required when adding/upgrading dependencies
- `data-privacy.md` — required when touching sensitive/PII/customer data

Keep rules brief. Put procedures and long checklists in skills. Coding baseline details live in `../standards/coding-standards.md`.
