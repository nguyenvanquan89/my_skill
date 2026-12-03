# Skill: Specify

## Goal

Turn a request into testable requirements with clear scope, case classes, NFRs, and security/privacy expectations that later stages can enforce.

## Inputs

- Business/user problem statement
- Existing system context (for maintain/hotfix)
- `process/standards/requirements-standards.md`
- `process/rules/requirements-quality.md`

## Checklist

### Scope & AC

- [ ] required: Actors and primary user journey identified
- [ ] required: In-scope and out-of-scope listed
- [ ] required: Acceptance criteria are measurable and unambiguous
- [ ] required: Each AC has a stable ID and verification method (test/metric/manual check)
- [ ] required: Critical-path cases listed by class where relevant: normal, abnormal, edge, error flow, exception
- [ ] required: Ambiguities captured as open questions with owners (no silent assumptions)
- [ ] required: Output follows `process/templates/specify.md` and `process/rules/output-quality.md`

### Quality / NFR / security inputs for downstream stages

- [ ] required: NFRs stated (security, logging, tracing, metrics, reliability, performance) with thresholds or qualitative bar
- [ ] required: Security expectations for touched surfaces (authn/authz, untrusted inputs, sensitive outputs) or explicit N/A
- [ ] required: Data classes touched identified (including PII/sensitive if any)
- [ ] required: Scale assumptions for list/search/batch flows stated when relevant (to drive anti-N+1 design)
- [ ] required (UI): Design-system / UX constraints and accessibility expectations noted when known
- [ ] required (maintain/hotfix): Impact hypotheses / likely blast radius noted
- [ ] required (maintain): Backward-compatibility expectation stated for touched contracts
- [ ] recommended: Examples/fixtures that clarify expected behavior
- [ ] recommended: Dependencies and assumptions listed
- [ ] recommended: Success metric / business outcome for the change
- [ ] recommended: Spec owner / stakeholder acknowledgment recorded
- [ ] recommended: Idempotency/concurrency expectations when duplicate requests are possible

## Outputs

- Filled `process/templates/specify.md` (problem, scope, AC IDs, case classes, NFR, security, data classes, scale, owned questions)

## Done when

Gate `G1-spec-ready` can be evaluated.
