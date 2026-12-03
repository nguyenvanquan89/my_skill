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
- [ ] required: Security review of the diff (authn/authz, validation, secrets, injection, unsafe deserialization, etc.)
- [ ] required: Logging/tracing/PII redaction checked for touched flows
- [ ] required: Error handling and failure modes checked
- [ ] recommended: Performance/regression risk noted
- [ ] recommended: Test quality reviewed (assertions meaningful, not tautological)

## Outputs

- Review decision: approve / request changes
- Findings list with severity
- Evidence of approval when approved

## Done when

Gate `G5-review-approved` can be evaluated.
