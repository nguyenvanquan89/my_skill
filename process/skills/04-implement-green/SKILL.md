# Skill: Implement Green

## Goal

Write the minimal production code needed to make the failing tests pass without expanding scope.

## Inputs

- Red tests + AC traceability
- Design artifact
- Language adapter (build/test commands)

## Checklist

- [ ] required: Implementation addresses only approved AC/design scope
- [ ] required: Previously red tests now pass
- [ ] required: Existing required regression tests still pass
- [ ] required: No secrets introduced; sensitive values stay out of source/logs
- [ ] required: Trust-boundary validation/authorization preserved or added as designed
- [ ] required: Structured logging/tracing/metrics hooks added where the design requires
- [ ] required: Timeouts/retries/idempotency match design for remote/async calls
- [ ] required: Resources are closed/cleaned up (connections, files, handles) on success and failure paths
- [ ] required: No production-blocking TODO/FIXME without tracked follow-up
- [ ] recommended: Temporary debug code removed
- [ ] recommended: Public contracts/docs updated in the same change when behavior changes
- [ ] recommended: Feature flags wired with safe defaults when designed
- [ ] recommended: New/upgraded dependencies justified and lockfile updated intentionally
- [ ] recommended: UI changes preserve basic accessibility of the touched interaction

## Outputs

- Implementation diff
- Green test evidence
- Notes on residual risks / follow-ups

## Done when

Gate `G4-implementation-green` can be evaluated.
