# Skill: Implement Green

## Goal

Write the minimal production code needed to make the failing tests pass without expanding scope, while meeting coding standards and conventions.

## Inputs

- Red tests + AC traceability
- Design artifact
- Language adapter (build/test/lint/format commands)
- `process/standards/coding-standards.md`
- `process/rules/coding-conventions.md`
- Target repo local style/lint config (if present)

## Checklist

### Scope & correctness

- [ ] required: Implementation addresses only approved AC/design scope
- [ ] required: Previously red tests now pass
- [ ] required: Existing required regression tests still pass
- [ ] required: Behavior matches design contracts (API/events/schema)

### Coding standards & conventions

- [ ] required: Follows `process/standards/coding-standards.md` and repo-local conventions
- [ ] required: Naming is domain-clear and consistent with surrounding code
- [ ] required: Module/layer boundaries from design are respected
- [ ] required: Lint/format checks pass (`adapter lint/format`) or waived with owner+expiry
- [ ] required: No dead code, commented-out blocks, or leftover debug prints
- [ ] required: No magic business values; use named constants/config where meaningful
- [ ] required: Error/return handling follows stack + project convention (no silent swallow)

### Safety & NFRs

- [ ] required: No secrets introduced; sensitive values stay out of source/logs
- [ ] required: Trust-boundary validation/authorization preserved or added as designed
- [ ] required: Structured logging/tracing/metrics hooks added where the design requires
- [ ] required: Timeouts/retries/idempotency match design for remote/async calls
- [ ] required: Resources are closed/cleaned up (connections, files, handles) on success and failure paths
- [ ] required: No production-blocking TODO/FIXME without tracked follow-up

### Recommended

- [ ] recommended: Temporary debug code removed
- [ ] recommended: Public contracts/docs updated in the same change when behavior changes
- [ ] recommended: Feature flags wired with safe defaults when designed
- [ ] recommended: New/upgraded dependencies justified and lockfile updated intentionally
- [ ] recommended: UI changes preserve basic accessibility of the touched interaction
- [ ] recommended: Complex logic extracted for readability/testability without changing behavior intent

## Outputs

- Implementation diff
- Green test evidence
- Lint/format evidence
- Notes on residual risks / follow-ups

## Done when

Gate `G4-implementation-green` can be evaluated.
