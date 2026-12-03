# Design Standards

Baseline for the **Design** stage so implementation can meet coding hard limits and secure-coding rules.

## Must define

- Components, data flow, and touched contracts
- Package/module placement for new code (aligned with repo structure)
- Trust-boundary security controls (authn/authz, validation, encoding, parameterized data access)
- Observability plan (logs/traces/metrics/alerts as needed)
- Failure handling (timeouts, retries, idempotency, degradation)
- Data access plan that **avoids query-in-loop / N+1** (batch, join, preload, dataloader)
- Decomposition plan so functions can stay ≤ complexity 12 and nesting ≤ 2
- UI mapping to design-system components/tokens when UI is in scope
- Test strategy covering AC case classes and security-negative paths
- Rollout/rollback or feature-flag sketch for high risk

## Quality bar

- A competent implementer can code without inventing architecture mid-flight
- Design does not force violations of coding hard limits to “make it work”
- Seams exist for TDD (pure domain vs adapters) where complexity warrants it
