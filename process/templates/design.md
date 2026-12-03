# Design: <change-id>

Spec: <path to filled specify template>

## Approach

Components, data flow, and the contracts this change touches (API, event, schema). Name what stays unchanged.

## Package placement

| New or changed unit | Layer / package | Why this layer |
| --- | --- | --- |
| | | |

## Decomposition

How functions stay at cyclomatic complexity ≤ 12 and nesting ≤ 2. Name the units to extract. `N/A: <reason>` only when the change cannot add a branch.

## TDD seams

Domain vs adapter boundaries tests can hit. Or `N/A: logic is trivial because <reason>`.

## Data access

Batch, join, preload, or dataloader for each collection path. Loop bodies may use already-fetched data only. Or `N/A: no collection or remote read`.

## Persistence

Migration / storage impact, or `N/A: no storage change`.

## Trust boundaries

| Surface | Authn / authz | Validation | Query safety | Output encoding |
| --- | --- | --- | --- | --- |
| | | | | |

## Threat notes

High risk: asset, attacker capability, mitigation. Otherwise `N/A: low risk because <reason>`.

## Observability

Logs (correlation id), traces, metrics, and alert hooks for touched flows.

## Failure handling

| Dependency or fault | Timeout | Retry | Idempotency | User/caller-visible result |
| --- | --- | --- | --- | --- |
| | | | | |

## Design system

UI: screen → existing component/token. Gap called out if a component is missing. Or `N/A: no UI`.

## Test strategy

| AC | Case classes to automate | Security-negative tests |
| --- | --- | --- |
| AC-1 | | N/A: <reason> or the deny/injection case |

## Compatibility and rollout

Maintain: compatibility and migration strategy. High risk: rollout/rollback or feature flag with safe default. Otherwise `N/A: <profile or low risk>`.

## Dependencies

New or upgraded packages and why the current stack is not enough. Or `none`.

## ADR

Non-obvious decision, options, and why this one. Or `N/A: no non-obvious decision`.

## Gate evidence

| Check | Result | Proof |
| --- | --- | --- |
| approach-documented | | |
| package-placement | | |
| decomposition-plan | | |
| tdd-seams | | |
| anti-nplusone-plan | | |
| data-migration-implications | | |
| security-mapped | | |
| threat-notes | | |
| observability-plan | | |
| failure-modes | | |
| design-system-map | | |
| test-strategy | | |
| compatibility-plan | | |
| rollout-rollback-sketch | | |
| adr | | |
