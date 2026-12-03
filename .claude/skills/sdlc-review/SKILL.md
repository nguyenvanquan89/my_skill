---
name: sdlc-review
description: >-
  Independently review correctness, security, observability, and regression risk before verify/release.
---

# SDLC Review

Canonical checklist: `process/skills/06-review/SKILL.md`
Gate: `process/gates/G5-review-approved.yml`

Rules to apply:
- `process/rules/common.md`
- `process/rules/evidence.md`
- `process/rules/output-quality.md`
- `process/rules/review-quality.md`
- `process/rules/secure-coding.md`
- `process/rules/testing.md`

Also load `process/rules/change-management.md` for maintain/hotfix/shared work,
`process/rules/dependencies.md` when dependencies change, and
`process/rules/data-privacy.md` when data is sensitive.

## Instructions

1. Read the canonical skill file above and execute its checklist in order.
2. Fill `process/templates/review.md` at `docs/changes/<id>/` or in the PR body. Do not paste the checklist as the artifact.
3. Collect evidence for every required checklist item (command, scope, and result — not "tested locally").
4. Evaluate gate `G5-review-approved` in `process/gates/G5-review-approved.yml` before claiming the stage is done.
5. Use `process/adapters/<lang>/adapter.yml` for concrete commands. `UNCONFIGURED` output fails the check.
6. Do not advance while any **required** gate check fails for the active profile.

## Profiles

- `greenfield` — full checklist
- `maintain` — full checklist + impact/regression requirements
- `hotfix` — reduced non-blocking items; safety/tests/rollback still required
