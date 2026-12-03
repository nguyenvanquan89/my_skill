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
- [ ] required: Observability verification for touched happy path + one failure path
- [ ] required: No open blocker/critical defects
- [ ] recommended: Exploratory/UAT evidence for user-facing changes
- [ ] recommended: Performance smoke against stated budget when relevant

## Outputs

- QA report with evidence links
- Residual risk list
- Go/no-go recommendation

## Done when

Gate `G6-nfr-verified` can be evaluated.
