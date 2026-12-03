# Implement: <change-id>

Red evidence: <path to filled tdd-red template>  
Design: <path>

## Scope

AC IDs implemented in this diff. Anything outside that list is out of this change.

## Green evidence

| Check | Command | Result |
| --- | --- | --- |
| tests | `<adapter test.command>` | pass — <summary> |
| lint / format | `<adapter lint.command>` | pass or waiver (owner, reason, expiry) |
| secrets | `<adapter secrets.command>` | pass, or fail if output contains UNCONFIGURED |

`UNCONFIGURED` is not a pass. Replace the adapter command with the repo scanner, then re-run.

## Contracts

Behavior vs design contracts (API, event, schema). Docs/changelog/contract files updated, hotfix deferral (owner + due date), or `N/A: no externally visible behavior change`.

## Structure attestation

| Function or unit | Complexity (≤ 12) | Max nesting (≤ 2) | Query inside a loop? |
| --- | --- | --- | --- |
| | | | no |

## Secure coding

| Risk | Mitigation or N/A reason |
| --- | --- |
| SQL / NoSQL injection | |
| HTML / XSS | |
| command / template injection | |
| authn / authz | |
| untrusted input validation | |
| secrets in source or logs | |

## NFR hooks

Logging, tracing, metrics, timeouts, retries, idempotency, and resource cleanup actually added. Point at the symbol. `N/A: <reason>` only when design said the hook does not apply.

## Follow-ups

Production-blocking TODO/FIXME with owner and due date, or `none`.

## Gate evidence

| Check | Result | Proof |
| --- | --- | --- |
| tests-green | | |
| lint-clean | | |
| no-secrets | | |
| scope-respected | | |
| naming-structure | | |
| clean-maintainable-extensible | | |
| complexity-limit | | |
| nesting-limit | | |
| no-query-in-loop | | |
| design-system | | |
| injection-owasp | | |
| nfr-hooks-present | | |
| resilience-hooks | | |
| no-blocking-todos | | |
| docs-contracts | | |
