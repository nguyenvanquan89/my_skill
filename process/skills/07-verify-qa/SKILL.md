# Skill: Verify / QA

## Goal

Validate the integrated change against functional regression and mandatory NFRs before release.

## Inputs

- Approved review
- Test suites and adapter verification commands
- NFR acceptance thresholds from spec

## Checklist

- [ ] required: Required automated suites green in CI (unit/integration/contract as applicable)
- [ ] required: Regression scope for maintain/hotfix executed
- [ ] required: Security checks required by adapter/gate policy executed
- [ ] required: Dependency vulnerability policy checked when deps changed
- [ ] required: Observability verification for touched happy path + one failure path (log/trace; metrics if specified)
- [ ] required: No open blocker/critical defects
- [ ] required (data/migration changes): Migration dry-run or equivalent safety check recorded
- [ ] recommended: Exploratory/UAT evidence for user-facing changes
- [ ] recommended: Performance smoke against stated budget when relevant
- [ ] recommended: Accessibility smoke for touched UI flows
- [ ] recommended: Compatibility check for versioned public APIs/clients

## Outputs

- QA report with evidence links
- Residual risk list
- Go/no-go recommendation

## Done when

Gate `G6-nfr-verified` can be evaluated.
