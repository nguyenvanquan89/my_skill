# Verify: <change-id>

Review: <path to filled review template>  
Recommendation: `go` or `no-go`

## Evidence by check

Fill one row per check. Link the command output or artifact. `UNCONFIGURED` adapter output is `fail`.

| Check | Result | Evidence |
| --- | --- | --- |
| ci-green | | command or CI URL, scope, result |
| case-class-still-green | | matrix path; open gaps are blockers |
| sast-policy | | adapter `sast.command` output |
| dependency-policy | | audit output, or N/A: deps unchanged |
| security-negatives-reverified | | test names, or N/A: not security-sensitive |
| observability-verification | | happy path + one failure path log/trace |
| migration-dry-run | | dry-run output, or N/A: no data change |
| no-blocker-defects | | |
| no-known-flaky | | |
| regression-scope | | maintain/hotfix scope executed, or N/A: <profile> |
| uat-evidence | | exploratory notes, or N/A: <reason> |

## Residual risks

Carried into release, with owner.
