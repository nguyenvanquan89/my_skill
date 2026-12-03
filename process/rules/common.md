# Rule: Common (always on)

Priority: required  
Applies to: all languages, all profiles

1. Do not advance to the next SDLC stage while any **required** gate for the current stage is failing.
2. Do not claim checklist completion without evidence (see `evidence.md`).
3. Do not commit secrets, credentials, private keys, or production data dumps.
4. Every behavior change must include automated tests that would fail without the change (TDD default; see `testing.md`).
5. Do not bypass lint, SAST, tests, or release controls without a recorded waiver (owner, reason, expiry).
6. Keep changes scoped to the approved acceptance criteria; no unrelated refactors in the same delivery unit unless required for safety.
7. Prefer language-agnostic process artifacts; put toolchain commands only in `adapters/`.
8. If acceptance criteria change materially mid-delivery, return to Specify and re-open downstream gates.
9. Do not leave production-blocking TODOs/FIXMEs without a tracked follow-up (owner + due date).
10. Public contracts, docs, and changelogs must be updated in the same delivery when externally visible behavior changes.
11. Stage artifacts follow `process/rules/output-quality.md` and the matching file in `process/templates/`.
