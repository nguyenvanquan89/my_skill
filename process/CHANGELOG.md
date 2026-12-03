# Process changelog

## 1.1.4

- Hard coding limits: cyclomatic complexity **≤ 12** (must split if higher), control-flow nesting **≤ 2**, **no query-in-loop / N+1**
- Enforced in coding standards, coding-conventions rule, Implement/Refactor checklists, and gate G4

## 1.1.3

- Expanded coding standards: naming (vars/functions/classes), package structure, file-splitting rules, clean/maintainable/extensible code, design-system compliance
- Added `rules/secure-coding.md` for SQL/HTML/command injection and OWASP-oriented controls
- Implement checklist + gate G4 now require naming/structure, clean code, design system, and injection/OWASP evidence

## 1.1.2

- Added language-agnostic `standards/coding-standards.md` and `rules/coding-conventions.md`
- Expanded Implement/Refactor checklists for naming, layering, lint/format, dead/debug code, error-handling conventions
- Gate `G4` now requires coding-standards review evidence
- Review skill checks coding conventions explicitly

## 1.1.1

- Explicit test case-class taxonomy: **normal**, **abnormal**, **edge**, **error flow**, **exception**
- Required AC × case-class coverage matrix in TDD Red skill + gate `G3`
- Spec/Design updated to list and plan these case classes upstream

## 1.1.0

Quality hardening across rules, skills, gates, and standards:

- Added rules: `evidence`, `testing`, `dependencies`, `data-privacy`
- Strengthened common/NFR rules (AC churn, metrics, resilience, accessibility, docs/contracts)
- Expanded stage checklists: verification methods, data classes, threat/rollout design, negative security tests, resource cleanup, migration dry-run, env/flag readiness, post-release verification
- Aligned gates G1–G7 with the new required checks
- Adapters document optional `deps.audit.command`
