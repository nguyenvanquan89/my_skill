---
description: Change-management and blast-radius rules for maintain, hotfix, and shared-module edits
---

# Change management

Apply when profile is `maintain` or `hotfix`, or the change touches shared modules/libraries/public contracts. Follow `process/rules/change-management.md`:

1. Identify blast radius before coding.
2. Record impact analysis for shared modules before implementation gate opens.
3. Preserve backward compatibility unless a versioned breaking-change plan is approved.
4. Migrations must be expand/rollback aware.
5. High-risk changes need canary/staged rollout or feature-flag strategy.
