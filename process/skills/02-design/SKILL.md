# Skill: Design

## Goal

Produce an implementable design/change plan that satisfies the spec and manages risk.

## Inputs

- Approved/ready spec artifact
- Current architecture constraints

## Checklist

- [ ] required: Chosen approach described (components, data flow, contracts)
- [ ] required: API/event/schema contracts identified for touched boundaries
- [ ] required: Security considerations mapped to trust boundaries
- [ ] required: Logging/tracing plan for touched flows
- [ ] required: Failure modes and handling strategy noted
- [ ] required (maintain): Compatibility and migration strategy stated
- [ ] recommended: ADR for non-obvious decisions
- [ ] recommended: Sequence/flow diagram for complex interactions
- [ ] recommended: Performance risks and mitigation notes

## Outputs

- Design artifact (and ADR if needed)
- Contract change list
- Test strategy outline (what levels of tests will prove AC/NFR)

## Done when

Gate `G2-design-ready` can be evaluated.
