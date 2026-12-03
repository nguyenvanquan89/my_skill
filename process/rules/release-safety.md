# Rule: Release Safety

Priority: required  
Applies to: Release stage (and Verify inputs to release)

1. No production release while G6 required checks are red.
2. Rollback/disable path must exist and be credible before rollout starts.
3. Migrations require forward + rollback/compensation plan and pre-change backup/snapshot when data can be destroyed/corrupted.
4. Target env config/secrets/flags must be confirmed before deploy.
5. Post-release verification owner and window are mandatory; silent “deploy and leave” is not allowed.
6. High-risk changes default to canary/staged rollout unless explicitly waived.
