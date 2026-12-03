# Claude Code — SDLC kit

Use the process framework in `process/` for new features and maintenance work.

## Always follow

- `process/rules/common.md`
- `process/rules/nfr-mandatory.md`
- `process/rules/evidence.md`
- `process/rules/testing.md`
- `process/rules/output-quality.md` (`process/templates/` is the stage artifact shape)
- Stage rules as applicable: `requirements-quality`, `design-quality`, `coding-conventions`, `secure-coding`, `review-quality`, `release-safety`
- `process/rules/change-management.md` for `maintain`, large changes, or hotfixes on shared/production paths
- `process/rules/dependencies.md` when adding/upgrading dependencies
- `process/rules/data-privacy.md` when touching sensitive/PII/customer data

## Workflow

1. Choose profile: `greenfield` | `maintain` | `hotfix`
2. Start with `/sdlc-orchestrate` (or skill `sdlc-orchestrate`)
3. Execute stage skills in order; evaluate the matching gate before advancing
4. Load `process/adapters/<lang>/adapter.yml` for concrete test/lint/sast/smoke commands
5. Carry quality constraints end-to-end: case classes, complexity ≤ 12, nesting ≤ 2, no N+1, OWASP/injection, design system

## Stage map

| Stage | Skill | Gate |
| --- | --- | --- |
| Orchestrate | `sdlc-orchestrate` | — |
| Specify | `sdlc-specify` | `G1-spec-ready` |
| Design | `sdlc-design` | `G2-design-ready` |
| TDD Red | `sdlc-tdd-red` | `G3-tests-defined` |
| Implement | `sdlc-implement` | `G4-implementation-green` |
| Refactor | `sdlc-refactor` | G4 still holds |
| Review | `sdlc-review` | `G5-review-approved` |
| Verify | `sdlc-verify` | `G6-nfr-verified` |
| Release | `sdlc-release` | `G7-release-ready` |

Canonical checklists live in `process/skills/*/SKILL.md`. Tool wrappers under `.claude/skills/` point to those files — treat `process/` as source of truth.

## Subagents

Prefer specialized agents in `.claude/agents/` when stages need independent context (especially review vs implement).
