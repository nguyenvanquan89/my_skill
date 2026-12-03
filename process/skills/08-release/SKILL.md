# Skill: Release

## Goal

Ship safely with rollout controls, rollback readiness, and post-release monitoring.

## Inputs

- Passed verify gate
- Deployment topology and adapter release commands
- Migration/feature-flag plan if any

## Checklist

- [ ] required: Release notes / changelog / change summary prepared
- [ ] required: Target env config/secrets/feature flags confirmed present with safe defaults
- [ ] required: Migration plan checked (forward + rollback/compensation) and apply order recorded when needed
- [ ] required: Rollback or disable strategy defined and tested enough to be credible
- [ ] required: Staging/pre-prod deploy + smoke tests passed when environment exists
- [ ] required: Monitoring/alerts for touched flows confirmed
- [ ] required: Owner on-call/watch window identified
- [ ] required: Post-release verification steps listed and owner assigned
- [ ] recommended: Canary/staged rollout for high-risk changes
- [ ] recommended: Support/runbook note for user-visible behavior changes
- [ ] recommended: Known issues / residual risks communicated before rollout

## Outputs

- Release record (version, time, evidence, owner)
- Rollback instructions
- Watch notes + post-release verification results for the first monitoring window

## Done when

Gate `G7-release-ready` can be evaluated and, after deploy, smoke/monitor/post-release checks are recorded.
