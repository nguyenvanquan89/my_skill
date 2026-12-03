---
name: sdlc-review
description: >-
  Independently review correctness, security, observability, and regression risk before verify/release.
---
# SDLC Review

Canonical checklist: `process/skills/06-review/SKILL.md`
Gate: `process/gates/G5-review-approved.yml`
Rules to apply: `process/rules/common.md`, `process/rules/nfr-mandatory.md` (and change-management when maintain/hotfix/shared).

## Instructions

1. Read the canonical skill file above and execute its checklist in order.
2. Produce the skill outputs as artifacts in the working notes or repo docs as appropriate.
3. Collect evidence for every required checklist item (commands, diffs, approvals, links).
4. Evaluate gate `G5-review-approved` in `process/gates/G5-review-approved.yml` before claiming the stage is done.
5. Detect languages and use `process/adapters/<lang>/adapter.yml` for concrete commands.
6. Do not advance to the next stage while any **required** gate check fails for the active profile.

## Profiles

- `greenfield` — full checklist
- `maintain` — full checklist + impact/regression requirements
- `hotfix` — reduced non-blocking items; safety/tests/rollback still required
