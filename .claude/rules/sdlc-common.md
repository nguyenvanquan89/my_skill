---
description: Mandatory SDLC quality rules for all delivery work
---

# SDLC common rules

Follow these process rules on every change:

- `process/rules/common.md`
- `process/rules/nfr-mandatory.md`
- `process/rules/evidence.md`
- `process/rules/testing.md`
- `process/rules/output-quality.md` (fill `process/templates/` for the active stage)
- `process/rules/requirements-quality.md` during Specify
- `process/rules/design-quality.md` during Design
- `process/rules/coding-conventions.md` during Implement/Refactor (with `process/standards/coding-standards.md`)
- `process/rules/secure-coding.md` when handling untrusted input, queries, or rendering
- `process/rules/review-quality.md` during Review
- `process/rules/release-safety.md` during Release
- `process/rules/change-management.md` when maintain/hotfix/shared
- `process/rules/dependencies.md` when adding/upgrading dependencies
- `process/rules/data-privacy.md` when touching sensitive/PII/customer data

Hard requirements:

1. Do not advance SDLC stages while required gates fail (`process/gates/`).
2. Do not claim checklist completion without evidence.
3. Do not commit secrets or production data dumps.
4. Behavior changes use TDD by default (failing test first; bug fixes reproduce first).
5. No bypass of lint/SAST/tests/release controls without recorded waiver (owner, reason, expiry).
6. Keep scope to approved acceptance criteria; material AC changes restart Specify and stale downstream gates.
7. Toolchain specifics belong in `process/adapters/`, not in process rules/skills.
8. Update docs/contracts/changelog when externally visible behavior changes.
9. Carry coding hard limits (complexity ≤ 12, nesting ≤ 2, no N+1) and OWASP/injection constraints from Design through Review/Verify.

For delivery work, start with skill `sdlc-orchestrate` and read `process/README.md`.
