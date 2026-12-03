# Agent instructions

This repository provides a language-agnostic SDLC kit under `process/`.

## Mandatory behavior

1. Follow `process/rules/` — especially `common.md`, `nfr-mandatory.md`, `evidence.md`, `testing.md`, and `output-quality.md` on every change; load stage rules (`requirements-quality`, `design-quality`, `coding-conventions`, `secure-coding`, `review-quality`, `release-safety`) when in that stage. Fill the matching `process/templates/` file; do not paste a checklist as the stage artifact.
2. Use profile `greenfield` | `maintain` | `hotfix` explicitly; record risk level.
3. Work stage-by-stage using `process/skills/` and do not advance while a required check in the matching `process/gates/` file is failing.
4. Default to TDD: failing tests first (bug fixes reproduce first), then minimal implementation, then refactor.
5. Put toolchain commands only in `process/adapters/<lang>/`; detect stack and load the matching adapter.
6. Never claim a checklist item is done without evidence.
7. If AC changes materially mid-delivery, return to Specify and re-open downstream gates.
8. Carry coding hard limits and OWASP/injection constraints from Design through Review/Verify/Release.

## Entry points

- Start delivery work with skill `sdlc-orchestrate`
- Canonical process docs: `process/README.md`
- Definition of Done: `process/standards/definition-of-done.md`

## Profiles

- **greenfield** — full checklist
- **maintain** — full checklist + impact analysis / regression scope
- **hotfix** — reduced non-blocking items; safety, tests, rollback still required
