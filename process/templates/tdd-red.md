# TDD red: <change-id>

Spec: <path>  
Design: <path>

## Traceability

| AC | Test name | Case class | Expected red cause |
| --- | --- | --- | --- |
| AC-1 | | normal | fails because production behavior is absent |

One behavior per test. Assert the observable result, not a private helper.

## Case-class matrix

| AC | normal | abnormal | edge | error flow | exception |
| --- | --- | --- | --- | --- | --- |
| AC-1 | test name | test name or N/A: <reason> | | | |

## Security negatives

Deny/validation and injection or XSS tests, or `N/A: change is not security-sensitive because <reason>`.

## Bug reproduction

Maintain/hotfix bugfix: the failing test name and the defect it pins. Otherwise `N/A: not a bugfix`.

## Isolation

How fixtures avoid shared mutable state and uncontrolled time/network. Name fakes or clocks.

## Red evidence

Command (from the language adapter `test.command`), scope, and the failure summary. Paste the relevant lines, not "failed locally".

```text
<command>
<failing test names and assertion message>
```

## Gate evidence

| Check | Result | Proof |
| --- | --- | --- |
| ac-traceability | | |
| case-class-matrix | | |
| normal-cases | | |
| abnormal-cases | | |
| edge-cases | | |
| error-flow-cases | | |
| exception-cases | | |
| aaa-and-isolation | | |
| behavior-assertions | | |
| deterministic-tests | | |
| red-evidence | | |
| bug-reproduction | | |
| security-negative-test | | |
| nfr-test-sketch | | |
