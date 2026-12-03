# Skill: Design

## Goal

Produce an implementable design/change plan that satisfies the spec and manages risk.

## Inputs

- Approved/ready spec artifact
- Current architecture constraints

## Checklist

- [ ] required: Chosen approach described (components, data flow, contracts)
- [ ] required: API/event/schema contracts identified for touched boundaries
- [ ] required: Security considerations mapped to trust boundaries (authn/authz, validation, threat notes for high risk)
- [ ] required: Observability plan for touched flows (logs, traces, metrics, alert hooks if critical)
- [ ] required: Failure modes and handling strategy noted (timeouts, retries, idempotency, degradation)
- [ ] required: Data persistence/migration implications stated when storage changes
- [ ] required (maintain): Compatibility and migration strategy stated
- [ ] required (high risk): Rollout/rollback or feature-flag strategy sketched
- [ ] recommended: ADR for non-obvious decisions
- [ ] recommended: Sequence/flow diagram for complex interactions
- [ ] recommended: Performance/capacity risks and mitigation notes
- [ ] recommended: New dependency candidates justified (or explicitly none)
- [ ] recommended: Concurrency/race considerations for shared state

## Outputs

- Design artifact (and ADR if needed)
- Contract change list
- Observability + failure-handling plan
- Test strategy outline (unit/integration/contract/NFR proofs + case classes: normal/abnormal/edge/error flow/exception)

## Done when

Gate `G2-design-ready` can be evaluated.
