# Rule: Design Quality

Priority: required  
Applies to: Design stage (all profiles)

1. Design must enable coding hard limits: complexity ≤ 12, nesting ≤ 2, no query-in-loop.
2. Data-access design for collections/lists must specify batch/join/preload strategy—not per-item queries.
3. Trust-boundary controls (authz, validation, parameterized queries, output encoding) must be explicit for touched surfaces.
4. New code placement (package/module/layer) must be stated and match repo structure.
5. UI designs must map to design-system components/tokens when a design system exists.
6. Test strategy must cover AC case classes and security-negative paths for security-sensitive changes.
7. High-risk changes require rollout/rollback or feature-flag sketch before implementation.
