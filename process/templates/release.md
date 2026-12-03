# Release: <change-id>

Verify: <path to filled verify template>  
This file has two parts. Part A can pass G7 before deploy. The release stage is complete only after Part B is filled.

## Part A — ready to deploy

| Check | Result | Evidence |
| --- | --- | --- |
| changelog-ready | | path to notes |
| version-tag-ready | | version or tag |
| env-config-ready | | flags/secrets confirmed, safe defaults (no secret values) |
| rollback-plan | | steps that disable or revert |
| migration-safety | | forward + rollback order, or N/A: no migration |
| pre-migration-backup | | snapshot id, or N/A: no destructive data risk |
| preprod-smoke | | command output, or waiver (owner, reason, expiry) |
| monitoring-ready | | alerts for touched flows |
| release-owner | | owner and watch window |
| post-release-verification | | steps and owner (results go in Part B) |
| canary-plan | | staged plan, waiver, or N/A: low risk because <reason> |

## Part B — after deploy

Leave this section unfilled until deploy. Do not call the release stage done while it is empty.

| Check | Result | Evidence |
| --- | --- | --- |
| target-smoke | | command, environment, result |
| post-release-verification-result | | what was checked, when, owner |
| watch-notes | | anomalies or `none` |
