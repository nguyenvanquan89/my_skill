---
description: Mandatory SDLC quality rules for all coding work
---

# SDLC common rules

Follow `process/rules/common.md` and `process/rules/nfr-mandatory.md`.

Hard requirements:

1. Do not advance SDLC stages while required gates fail (`process/gates/`).
2. Do not claim checklist completion without evidence.
3. Do not commit secrets or production data dumps.
4. Behavior changes use TDD by default (failing test first).
5. No bypass of lint/SAST/tests/release controls without recorded waiver (owner, reason, expiry).
6. Keep scope to approved acceptance criteria.
7. Toolchain specifics belong in `process/adapters/`, not in process rules/skills.

For delivery work, start with skill `sdlc-orchestrate` and read `process/README.md`.
