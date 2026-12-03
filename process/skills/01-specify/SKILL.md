# Skill: Specify

## Goal

Turn a request into testable requirements with clear scope and NFRs.

## Inputs

- Business/user problem statement
- Existing system context (for maintain/hotfix)

## Checklist

- [ ] required: Actors and primary user journey identified
- [ ] required: In-scope and out-of-scope listed
- [ ] required: Acceptance criteria are measurable and unambiguous
- [ ] required: Each AC has a verification method (test/metric/manual check)
- [ ] required: Critical-path cases listed by class where relevant: normal, abnormal, edge, error flow, exception
- [ ] required: NFRs stated (security, logging, tracing, metrics, reliability, performance as applicable) with thresholds or qualitative bar
- [ ] required: Data classes touched identified (including PII/sensitive if any)
- [ ] required (maintain/hotfix): Impact hypotheses / likely blast radius noted
- [ ] required (maintain): Backward-compatibility expectation stated for touched contracts
- [ ] recommended: Examples/fixtures that clarify expected behavior
- [ ] recommended: Dependencies and assumptions listed
- [ ] recommended: Accessibility expectations for UI-facing changes
- [ ] recommended: Success metric / business outcome for the change
- [ ] recommended: Spec owner / stakeholder acknowledgment recorded

## Outputs

- Spec artifact: problem, scope, AC (+ verification method), NFR, case-class notes, data classes
- Open questions (if any) with owners

## Done when

Gate `G1-spec-ready` can be evaluated.
