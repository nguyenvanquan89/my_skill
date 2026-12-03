# Skill: Design

## Goal

Produce an implementable design that satisfies the spec and enables coding hard limits, secure coding, and testability.

## Inputs

- Approved/ready spec artifact
- Current architecture constraints
- `process/standards/design-standards.md`
- `process/rules/design-quality.md`
- Coding hard limits from `process/standards/coding-standards.md` (§4.1)
- `process/rules/secure-coding.md`

## Checklist

### Architecture & placement

- [ ] required: Chosen approach described (components, data flow, contracts)
- [ ] required: API/event/schema contracts identified for touched boundaries
- [ ] required: Package/module/layer placement for new code stated (matches repo structure)
- [ ] required: Decomposition plan so implementers can keep complexity ≤ 12 and nesting ≤ 2
- [ ] required: Seams for TDD identified when logic is non-trivial (domain vs adapters)

### Data access & performance

- [ ] required: Data-access plan avoids query-in-loop / N+1 (batch/join/preload/dataloader)
- [ ] required: Persistence/migration implications stated when storage changes (or N/A)
- [ ] recommended: Caching/pagination/capacity notes for high-volume paths
- [ ] recommended: Concurrency/race considerations for shared state

### Security & observability

- [ ] required: Trust-boundary controls mapped (authn/authz, validation, parameterized queries, output encoding/XSS prevention)
- [ ] required: Observability plan for touched flows (logs, traces, metrics, alert hooks if critical)
- [ ] required: Failure modes and handling strategy noted (timeouts, retries, idempotency, degradation)
- [ ] required (high risk): Lightweight threat notes recorded

### UI / design system

- [ ] required (UI): Screens/flows mapped to design-system components/tokens (or gap explicitly raised)
- [ ] recommended (UI): Accessibility approach for touched interactions noted

### Delivery & test strategy

- [ ] required: Test strategy outlines proofs for AC case classes + security-negative paths when security-sensitive
- [ ] required (maintain): Compatibility and migration strategy stated
- [ ] required (high risk): Rollout/rollback or feature-flag strategy sketched
- [ ] recommended: ADR for non-obvious decisions
- [ ] recommended: Sequence/flow diagram for complex interactions
- [ ] recommended: New dependency candidates justified (or explicitly none)
- [ ] required: Output follows `process/templates/design.md` and `process/rules/output-quality.md`

## Outputs

- Filled `process/templates/design.md`
- Design artifact (and ADR if needed)
- Contract change list
- Package/placement + decomposition notes
- Data-access plan (anti-N+1)
- Observability + failure-handling + security control plan
- Test strategy (case classes + security negatives)
- Rollout/rollback sketch when required

## Done when

Gate `G2-design-ready` can be evaluated.
