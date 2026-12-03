# Skill: Release

## Goal

Ship safely with rollout controls, rollback readiness, and post-release monitoring.

## Inputs

- Passed verify gate
- Deployment topology and adapter release commands
- Migration/feature-flag plan if any

## Checklist

- [ ] required: Release notes / change summary prepared
- [ ] required: Migration plan checked (forward + rollback/compensation)
- [ ] required: Rollback or disable strategy defined
- [ ] required: Staging/pre-prod deploy + smoke tests passed when environment exists
- [ ] required: Monitoring/alerts for touched flows confirmed
- [ ] required: Owner on-call/watch window identified
- [ ] recommended: Canary/staged rollout for high-risk changes
- [ ] recommended: Post-release verification checklist attached

## Outputs

- Release record (version, time, evidence, owner)
- Rollback instructions
- Watch notes for the first monitoring window

## Done when

Gate `G7-release-ready` can be evaluated and, after deploy, smoke/monitor checks are recorded.
