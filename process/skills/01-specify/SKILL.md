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
- [ ] required: Error/edge cases listed for critical paths
- [ ] required: NFRs stated (security, logging, tracing, reliability, performance as applicable) with thresholds or qualitative bar
- [ ] required (maintain/hotfix): Impact hypotheses / likely blast radius noted
- [ ] recommended: Examples/fixtures that clarify expected behavior
- [ ] recommended: Dependencies and assumptions listed

## Outputs

- Spec artifact: problem, scope, AC, NFR, edge cases
- Open questions (if any) with owners

## Done when

Gate `G1-spec-ready` can be evaluated.
