# Process changelog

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
