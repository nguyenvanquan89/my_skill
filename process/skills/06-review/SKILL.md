# Skill: Review

## Goal

Independently assess correctness, design conformance, security, test adequacy, and coding hard-limit compliance.

## Inputs

- Spec, design, test evidence, implementation diff
- `process/rules/review-quality.md`
- Coding/secure-coding/testing rules and standards

## Checklist

### Independence & AC/design conformance

- [ ] required: Reviewer is not the sole implementer for the same change unit
- [ ] required: AC coverage verified against tests and code (including AC IDs)
- [ ] required: Implementation matches approved design (or approved design delta recorded)
- [ ] required: Contract/compatibility risks checked

### Security & privacy

- [ ] required: Security review against OWASP-oriented risks (SQL/HTML/command injection, XSS, authn/authz, validation, secrets, SSRF, unsafe deserialization as applicable)
- [ ] required: Logging/tracing/metrics/PII redaction checked for touched flows

### Tests

- [ ] required: Case-class coverage reviewed (normal/abnormal/edge/error flow/exception, with N/A reasons)
- [ ] required: Missing/weak tests for changed paths flagged or confirmed absent
- [ ] required: Test quality reviewed (meaningful assertions, not tautological/flaky, deterministic)

### Coding hard limits & maintainability

- [ ] required: Naming, package structure, file splitting, design-system use reviewed
- [ ] required: Clean/maintainable/extensible structure reviewed
- [ ] required: Complexity ≤ 12, nesting ≤ 2, and no query-in-loop (N+1) verified for new/changed code
- [ ] required: Error handling, timeouts, retries, and failure modes checked
- [ ] required: Docs/changelog/contract updates checked when externally visible behavior changed

### Risk extras

- [ ] recommended: Performance/concurrency/regression risk noted
- [ ] recommended: Dependency/license/vulnerability review for new or upgraded packages
- [ ] recommended: Migration/backfill safety reviewed when data changes
- [ ] recommended: Feature-flag defaults and kill-switch reviewed
- [ ] recommended: Accessibility of touched UI interactions reviewed
- [ ] required: Output follows `process/templates/review.md` and `process/rules/output-quality.md`

## Outputs

- Filled `process/templates/review.md` (decision, findings with rule IDs, residual risks)
- Findings list with severity and cited rule/checklist item when possible
- Evidence of approval when approved
- Residual risks

## Done when

Gate `G5-review-approved` can be evaluated.
