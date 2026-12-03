# Spec: <change-id>

Profile: `greenfield` | `maintain` | `hotfix`  
Risk: `low` | `medium` | `high` — <one-sentence rationale>

## Problem

Who is blocked, and what observable outcome changes. One paragraph.

## Actors and primary journey

- Actor:
- Steps (numbered, user-visible or caller-visible):

## Scope

### In scope

-

### Out of scope

-

## Acceptance criteria

Write each row so a test can fail. Include the condition and the observable result.

| ID | Statement | Verification |
| --- | --- | --- |
| AC-1 | When <condition>, <actor> gets <observable result> | automated test / metric / manual check |

## Case classes

| AC | normal | abnormal | edge | error flow | exception |
| --- | --- | --- | --- | --- | --- |
| AC-1 | | N/A: <reason> | | | N/A: <reason> |

## NFR

| Attribute | Bar |
| --- | --- |
| security | |
| logging | correlation id on <flow> |
| tracing | |
| metrics | |
| reliability | timeout / retry / idempotency, or N/A: <reason> |
| performance | budget, or N/A: <reason> |

## Security expectations

Touched surface, authn/authz, untrusted inputs, sensitive outputs. Or `N/A: <reason>`.

## Data classes

| Data | Class (public / internal / PII / secret) | Handling |
| --- | --- | --- |
| | | |

## Scale assumptions

Volumes for list/search/batch flows, or `N/A: not a collection flow`.

## UI constraints

Design-system components/tokens and accessibility bar, or `N/A: no UI`.

## Impact

Maintain/hotfix: callers, contracts, data, jobs, flags. Other profiles: `N/A: <profile>`.

## Compatibility

Maintain: backward-compatible, or a versioned breaking plan. Other profiles: `N/A: <profile>`.

## Open questions

| Question | Owner | Blocking | Resolution or deferral |
| --- | --- | --- | --- |
| none | | | |

Blocking rows must be resolved before G1 passes.

## Examples

Input → expected output for any AC that is easy to misread. Or `N/A: <reason>`.

## Gate evidence

| Check | Result | Proof |
| --- | --- | --- |
| actors-journey | | |
| scope-defined | | |
| ac-measurable | | |
| ac-verification-method | | |
| case-classes | | |
| nfr-stated | | |
| security-expectations | | |
| data-classes | | |
| scale-assumptions | | |
| ui-constraints | | |
| impact-hypotheses | | |
| compatibility-expectation | | |
| open-questions-owned | | |
