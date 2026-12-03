# Skill: Verify / QA

## Goal

Validate the integrated change against functional regression, case-class coverage, mandatory NFRs, and security expectations before release.

## Inputs

- Approved review
- Spec NFR thresholds + case-class matrix
- Test suites and adapter verification commands
- `process/rules/nfr-mandatory.md`, `process/rules/testing.md`, `process/rules/evidence.md`, `process/rules/output-quality.md`
- `process/rules/release-safety.md` for pre-release readiness inputs only

## Checklist

### Functional / regression

- [ ] required: Required automated suites green in CI (unit/integration/contract as applicable)
- [ ] required: AC case-class matrix still satisfied (or gaps filed as blockers)
- [ ] required: Regression scope for maintain/hotfix executed
- [ ] required: No open blocker/critical defects
- [ ] required: No newly introduced known-flaky tests

### Security / deps / data

- [ ] required: Security checks required by adapter/gate policy executed
- [ ] required: Dependency vulnerability policy checked when deps changed (or N/A)
- [ ] required (security-sensitive): Authz deny + injection/XSS negative paths re-verified
- [ ] required (data/migration changes): Migration dry-run or equivalent safety check recorded
- [ ] recommended: Backup/snapshot verification before destructive migrations

### NFR / UX

- [ ] required: Observability verification for touched happy path + one failure path (log/trace; metrics if specified)
- [ ] recommended: Exploratory/UAT evidence for user-facing changes
- [ ] recommended: Performance smoke against stated budget / scale assumptions
- [ ] recommended: Accessibility smoke for touched UI flows
- [ ] recommended: Compatibility check for versioned public APIs/clients
- [ ] recommended: Design-system visual consistency spot-check for UI changes
- [ ] required: Output follows `process/templates/verify.md` and `process/rules/output-quality.md`

## Outputs

- Filled `process/templates/verify.md` with one evidence row per gate check
- Residual risk list
- Go/no-go recommendation

## Done when

Gate `G6-nfr-verified` can be evaluated.
