# Rule: Change Management

Priority: required for `maintain` and large `greenfield` increments; required for `hotfix` on shared/production paths

1. Before coding, identify blast radius: callers, contracts, data stores, jobs, and feature flags touched.
2. For shared libraries/modules, require explicit impact analysis artifact before implementation gate opens.
3. Preserve backward compatibility unless a versioned breaking-change plan is approved.
4. Migrations must be expandable/rollback-aware (expand/contract or equivalent).
5. High-risk changes require canary/staged rollout or feature-flag strategy before full release.
