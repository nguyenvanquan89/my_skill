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
- [ ] required: No secrets introduced
- [ ] required: Trust-boundary validation/authorization preserved or added as designed
- [ ] required: Structured logging/tracing hooks added where the design requires
- [ ] recommended: Temporary debug code removed
- [ ] recommended: Public contracts updated in the same change when behavior changes

## Outputs

- Implementation diff
- Green test evidence
- Notes on any residual risks

## Done when

Gate `G4-implementation-green` can be evaluated.
