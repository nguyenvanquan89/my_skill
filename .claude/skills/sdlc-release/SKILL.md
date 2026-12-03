---
name: sdlc-release
description: >-
  Prepare safe release: rollback, smoke, monitoring, and watch ownership.
---

# SDLC Release

Canonical checklist: `process/skills/08-release/SKILL.md`
Gate: `process/gates/G7-release-ready.yml`

Rules to apply:
- `process/rules/common.md`
- `process/rules/evidence.md`
- `process/rules/output-quality.md`
- `process/rules/release-safety.md`

Also load `process/rules/change-management.md` for maintain/hotfix/shared work,
`process/rules/dependencies.md` when dependencies change, and
`process/rules/data-privacy.md` when data is sensitive.

## Instructions

1. Read the canonical skill file above and execute its checklist in order.
2. Fill `process/templates/release.md` at `docs/changes/<id>/` or in the PR body. Do not paste the checklist as the artifact.
3. Collect evidence for every required checklist item (command, scope, and result — not "tested locally").
4. Evaluate gate `G7-release-ready` in `process/gates/G7-release-ready.yml` before claiming the stage is done.
5. Use `process/adapters/<lang>/adapter.yml` for concrete commands. `UNCONFIGURED` output fails the check.
6. Do not advance while any **required** gate check fails for the active profile.

## Profiles

- `greenfield` — full checklist
- `maintain` — full checklist + impact/regression requirements
- `hotfix` — reduced non-blocking items; safety/tests/rollback still required
