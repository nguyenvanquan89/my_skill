# Skill: TDD Red

## Goal

Encode acceptance behavior as automated tests that fail for the right reason before implementation, including case-class and security-negative coverage demanded by spec/design.

## Inputs

- Spec acceptance criteria (with IDs)
- Design/test strategy + seams
- Language adapter (test runner conventions)
- `process/rules/testing.md`

## Case classes (required taxonomy)

For every in-scope behavior/AC, plan and implement tests across these classes (use N/A + reason when a class does not apply):

| Class | Meaning | Examples |
| --- | --- | --- |
| **normal** | Happy path, valid input/state | Create success, read success, authorized happy flow |
| **abnormal** | Unusual but still valid | Optional fields omitted, alternate branch, retryable degraded dependency within SLA |
| **edge** | Boundaries/limits | Empty string, 0/1/max length, min/max int, last page, DST/timezone boundary |
| **error flow** | Expected domain/business failure | Validation 400, authz 403, not found 404, conflict 409, invariant violation |
| **exception** | Unexpected technical failure | Timeout, downstream 500, connection reset, panic/error propagation with safe handling |

## Checklist

### Traceability & structure

- [ ] required: Tests map 1:1 to acceptance criteria IDs (traceable names)
- [ ] required: Case-class coverage matrix recorded (AC × {normal, abnormal, edge, error flow, exception})
- [ ] required: Tests follow Arrange–Act–Assert (or project equivalent) and stay focused on one behavior each
- [ ] required: Assertions check observable behavior, not private implementation details
- [ ] required: Tests are deterministic (no flaky sleeps/network without control)
- [ ] required: Fixtures are isolated; no order-dependent shared mutable state

### Case coverage

- [ ] required: **normal** cases covered for each in-scope AC
- [ ] required: **edge** cases covered for inputs/limits that matter to the AC
- [ ] required: **error flow** cases covered for expected domain rejections on critical paths
- [ ] required: **exception** cases covered when the design specifies failure handling for technical faults (otherwise N/A + reason)
- [ ] required: **abnormal** cases covered when alternate valid branches exist (otherwise N/A + reason)
- [ ] required: Tests fail before implementation (red) with expected failure cause
- [ ] required (bugfix): Failing reproduction exists before the fix

### Security & contracts

- [ ] required (security-sensitive): Deny/negative authz or validation **error flow** tests included
- [ ] required (security-sensitive): Injection/XSS-related negative tests included when inputs are rendered or queried (or N/A + reason)
- [ ] recommended: Contract/integration tests for crossed boundaries
- [ ] recommended: Tests that would fail if an N+1/query-in-loop design regresses (batch expectation) when scale-sensitive
- [ ] recommended: NFR-oriented checks sketched (log/trace/metric assertions) where practical
- [ ] recommended: Fixtures free of unsanitized production PII
- [ ] required: Output follows `process/templates/tdd-red.md` and `process/rules/output-quality.md`

## Outputs

- Filled `process/templates/tdd-red.md`, including the red command output
- Failing test suite for the change
- Traceability map: AC ID → tests
- Case-class coverage matrix (AC × case class)
- Evidence of red run (CI/local command output)

## Done when

Gate `G3-tests-defined` can be evaluated.
