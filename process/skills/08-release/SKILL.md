# Skill: Release

## Goal

Ship safely with rollout controls, rollback readiness, monitoring, and post-release verification.

## Inputs

- Passed verify gate
- Deployment topology and adapter release commands
- Migration/feature-flag plan if any
- `process/rules/release-safety.md`

## Checklist

### Pre-deploy readiness

- [ ] required: Release notes / changelog / change summary prepared
- [ ] required: Version/tag strategy confirmed
- [ ] required: Target env config/secrets/feature flags confirmed present with safe defaults
- [ ] required: Migration plan checked (forward + rollback/compensation) and apply order recorded when needed
- [ ] required (data-risk): Pre-migration backup/snapshot confirmed when destructive/irreversible risk exists (or N/A)
- [ ] required: Rollback or disable strategy defined and tested enough to be credible
- [ ] required: Staging/pre-prod deploy + smoke tests passed when environment exists
- [ ] required: Monitoring/alerts for touched flows confirmed
- [ ] required: Owner on-call/watch window identified
- [ ] required: Post-release verification steps listed and owner assigned
- [ ] required (high risk): Canary/staged rollout plan present (or waiver with owner/expiry)
- [ ] recommended: Support/runbook note for user-visible behavior changes
- [ ] recommended: Stakeholders/comms notified for user-visible or high-risk changes
- [ ] recommended: Known issues / residual risks communicated before rollout
- [ ] required: Output follows `process/templates/release.md` and `process/rules/output-quality.md`
- [ ] required: Part B (target smoke, post-release verification result, watch notes) is filled after deploy before the stage is called complete

### During / after deploy

- [ ] required: Smoke checks executed in the target environment after deploy
- [ ] required: Post-release verification results recorded within the watch window
- [ ] recommended: Security/perf checks from spec re-checked in production-like conditions when high risk

## Outputs

- Filled `process/templates/release.md` (Part A before deploy, Part B after deploy)
- Rollback instructions
- Watch notes + post-release verification results

## Done when

Gate `G7-release-ready` can be evaluated and, after deploy, smoke/monitor/post-release checks are recorded.
