---
name: sdlc-specify
description: >-
  Write testable requirements, scope, acceptance criteria, and NFRs. Use at the start of a change before design/code.
---

# SDLC Specify

Canonical checklist: `process/skills/01-specify/SKILL.md`
Gate: `process/gates/G1-spec-ready.yml`

Rules to apply:
- `process/rules/common.md`
- `process/rules/nfr-mandatory.md`
- `process/rules/evidence.md`
- `process/rules/output-quality.md`
- `process/rules/requirements-quality.md`
- `process/standards/requirements-standards.md`

Also load `process/rules/change-management.md` for maintain/hotfix/shared work,
`process/rules/dependencies.md` when dependencies change, and
`process/rules/data-privacy.md` when data is sensitive.

## Instructions

1. Read the canonical skill file above and execute its checklist in order.
2. Fill `process/templates/specify.md` at `docs/changes/<id>/` or in the PR body. Do not paste the checklist as the artifact.
3. Collect evidence for every required checklist item (command, scope, and result — not "tested locally").
4. Evaluate gate `G1-spec-ready` in `process/gates/G1-spec-ready.yml` before claiming the stage is done.
5. Use `process/adapters/<lang>/adapter.yml` for concrete commands. `UNCONFIGURED` output fails the check.
6. Do not advance while any **required** gate check fails for the active profile.

## Profiles

- `greenfield` — full checklist
- `maintain` — full checklist + impact/regression requirements
- `hotfix` — reduced non-blocking items; safety/tests/rollback still required
