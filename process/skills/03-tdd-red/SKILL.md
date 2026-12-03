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
- [ ] required: Assertions check observable behavior, not private implementation details
- [ ] required (bugfix): Failing reproduction exists before the fix
- [ ] required (security-sensitive): At least one deny/negative authz or validation test included
- [ ] recommended: Contract/integration tests for crossed boundaries
- [ ] recommended: NFR-oriented checks sketched (log/trace/metric assertions) where practical
- [ ] recommended: Fixtures are minimal, readable, and free of unsanitized production PII

## Outputs

- Failing test suite for the change
- Traceability map: AC → tests
- Evidence of red run (CI/local command output)

## Done when

Gate `G3-tests-defined` can be evaluated.
