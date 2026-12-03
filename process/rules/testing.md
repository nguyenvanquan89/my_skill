# Rule: Testing Quality

Priority: required  
Applies to: all profiles (TDD default)

1. Tests must assert observable behavior tied to acceptance criteria, not private implementation details.
2. Each new/changed behavior needs at least one test that fails if the behavior is removed or broken.
3. For bug fixes (`maintain`/`hotfix`), first add a reproducing test (or equivalent failing verification) before the fix.
4. Tests must be deterministic: no wall-clock flakiness, no uncontrolled network/disk/time dependencies.
5. Do not merge known-flaky tests; quarantine with owner + fix-by date or delete/rewrite.
6. Crossing a service/module contract requires contract/integration coverage in addition to unit tests when practical.
7. For each in-scope behavior, cover these case classes when applicable (mark N/A with reason if not applicable):
   - **normal** — expected happy path with valid input/state
   - **abnormal** — unusual but valid conditions (partial data, alternate branch, degraded dependency still within contract)
   - **edge** — boundaries/limits (empty, min/max, off-by-one, first/last, timezone/locale boundaries)
   - **error flow** — business/domain rejection paths (validation fail, authz deny, not-found, conflict) with expected user/API outcome
   - **exception** — unexpected technical failures (timeout, downstream 5xx, disk/network fault) with safe handling/degradation
