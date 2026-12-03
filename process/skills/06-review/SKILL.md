# Skill: Review

## Goal

Independently assess correctness, risk, security, and observability of the change.

## Inputs

- Spec, design, test evidence, implementation diff
- NFR rules and quality-attribute standard

## Checklist

- [ ] required: Reviewer is not the sole implementer for the same change unit
- [ ] required: AC coverage verified against tests and code
- [ ] required: Contract/compatibility risks checked
- [ ] required: Security review of the diff against OWASP-oriented risks (SQL/HTML/command injection, XSS, authn/authz, validation, secrets, SSRF, unsafe deserialization as applicable)
- [ ] required: Logging/tracing/metrics/PII redaction checked for touched flows
- [ ] required: Error handling, timeouts, retries, and failure modes checked
- [ ] required: Missing/weak tests for changed paths flagged or confirmed absent
- [ ] required: Case-class coverage reviewed (normal/abnormal/edge/error flow/exception, with N/A reasons)
- [ ] required: Coding standards/conventions reviewed (naming of vars/functions/classes, package structure, file splitting, clean/maintainable/extensible structure, design system, lint)
- [ ] required: Complexity ≤ 12, nesting ≤ 2, and no query-in-loop (N+1) verified for new/changed code
- [ ] required: Docs/changelog/contract updates checked when externally visible behavior changed
- [ ] recommended: Performance/concurrency/regression risk noted
- [ ] recommended: Dependency/license/vulnerability review for new or upgraded packages
- [ ] recommended: Migration/backfill safety reviewed when data changes
- [ ] recommended: Feature-flag defaults and kill-switch reviewed
- [ ] recommended: Accessibility of touched UI interactions reviewed
- [ ] recommended: Test quality reviewed (assertions meaningful, not tautological/flaky)

## Outputs

- Review decision: approve / request changes
- Findings list with severity
- Evidence of approval when approved

## Done when

Gate `G5-review-approved` can be evaluated.
