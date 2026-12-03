# Agent instructions

This repository provides a language-agnostic SDLC kit under `process/`.

## Mandatory behavior

1. Follow `process/rules/common.md` and `process/rules/nfr-mandatory.md` on every change.
2. Use profile `greenfield` | `maintain` | `hotfix` explicitly.
3. Work stage-by-stage using `process/skills/` and do not advance while a required check in the matching `process/gates/` file is failing.
4. Default to TDD: failing tests first, then minimal implementation, then refactor.
5. Put toolchain commands only in `process/adapters/<lang>/`; detect stack and load the matching adapter.
6. Never claim a checklist item is done without evidence.

## Entry points

- Start delivery work with skill `sdlc-orchestrate`
- Canonical process docs: `process/README.md`
- Definition of Done: `process/standards/definition-of-done.md`

## Profiles

- **greenfield** — full checklist
- **maintain** — full checklist + impact analysis / regression scope
- **hotfix** — reduced non-blocking items; safety, tests, rollback still required
