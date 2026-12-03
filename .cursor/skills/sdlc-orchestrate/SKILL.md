---
name: sdlc-orchestrate
description: >-
  Coordinate SDLC stages, choose profile/adapters, and enforce gates before advancing. Use for any new feature, maintain change, or hotfix delivery.
---

# SDLC Orchestrate

Canonical checklist: `process/skills/00-orchestrate/SKILL.md`

Rules to apply:
- `process/rules/common.md`
- `process/rules/nfr-mandatory.md`
- `process/rules/evidence.md`
- `process/rules/testing.md`
- `process/rules/output-quality.md`

## Instructions

1. Read the canonical skill file above and execute its checklist in order.
2. Read `process/README.md`. Record profile, risk, adapters, artifact path, and the active stage.
3. Collect evidence for every required checklist item (command, scope, and result — not "tested locally").
4. Use `process/adapters/<lang>/adapter.yml` for concrete commands. `UNCONFIGURED` output fails the check.
5. Do not advance while any **required** gate check fails for the active profile.
6. Brief the active stage to fill its file under `process/templates/` before evaluating the gate.
7. Treat adapter output containing `UNCONFIGURED` as a failed check.

## Profiles

- `greenfield` — full checklist
- `maintain` — full checklist + impact/regression requirements
- `hotfix` — reduced non-blocking items; safety/tests/rollback still required
