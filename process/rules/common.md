# Rule: Common (always on)

Priority: required  
Applies to: all languages, all profiles

1. Do not advance to the next SDLC stage while any **required** gate for the current stage is failing.
2. Do not claim checklist completion without evidence (test output, review approval, signed artifact, CI link, or equivalent).
3. Do not commit secrets, credentials, private keys, or production data dumps.
4. Every behavior change must include automated tests that would fail without the change (TDD default).
5. Do not bypass lint, SAST, tests, or release controls without a recorded waiver (owner, reason, expiry).
6. Keep changes scoped to the approved acceptance criteria; no unrelated refactors in the same delivery unit unless required for safety.
7. Prefer language-agnostic process artifacts; put toolchain commands only in `adapters/`.
