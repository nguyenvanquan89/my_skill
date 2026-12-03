---
name: sdlc-orchestrate
description: >-
  Coordinate SDLC stages, choose profile/adapters, and enforce gates before advancing. Use for any new feature, maintain change, or hotfix delivery.
---
# SDLC Orchestrate

Canonical checklist: `process/skills/00-orchestrate/SKILL.md`

## Instructions

1. Read `process/README.md` and `process/skills/00-orchestrate/SKILL.md`.
2. Select and record profile: `greenfield` | `maintain` | `hotfix`.
3. Detect repository languages and load matching `process/adapters/<lang>/adapter.yml`.
4. Load mandatory rules from `process/rules/`.
5. Identify the current stage; open only that stage skill.
6. After each stage, evaluate the corresponding file in `process/gates/` with evidence.
7. Block advancement until all **required** checks for the active profile pass.
8. Publish a short status: profile, adapter(s), stage, gate result, blockers, next skill.

## Stage order

specify → design → tdd-red → implement → refactor → review → verify → release
