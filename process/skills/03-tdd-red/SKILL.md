# Skill: TDD Red

## Goal

Encode acceptance behavior as automated tests that fail for the right reason before implementation.

## Inputs

- Spec acceptance criteria
- Design/test strategy
- Language adapter (test runner conventions)

## Checklist

- [ ] required: Tests map 1:1 to acceptance criteria (traceable IDs/names)
- [ ] required: Happy path covered
- [ ] required: Important boundary/error cases covered
- [ ] required: Tests fail before implementation (red) with expected failure cause
- [ ] required: Tests are deterministic (no flaky sleeps/network without control)
- [ ] recommended: NFR-oriented checks sketched (authz deny, log/trace assertions) where practical
- [ ] recommended: Fixtures are minimal and readable

## Outputs

- Failing test suite for the change
- Traceability map: AC → tests
- Evidence of red run (CI/local command output)

## Done when

Gate `G3-tests-defined` can be evaluated.
