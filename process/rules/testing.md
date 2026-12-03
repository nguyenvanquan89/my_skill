# Rule: Testing Quality

Priority: required  
Applies to: all profiles (TDD default)

1. Tests must assert observable behavior tied to acceptance criteria, not private implementation details.
2. Each new/changed behavior needs at least one test that fails if the behavior is removed or broken.
3. For bug fixes (`maintain`/`hotfix`), first add a reproducing test (or equivalent failing verification) before the fix.
4. Tests must be deterministic: no wall-clock flakiness, no uncontrolled network/disk/time dependencies.
5. Do not merge known-flaky tests; quarantine with owner + fix-by date or delete/rewrite.
6. Crossing a service/module contract requires contract/integration coverage in addition to unit tests when practical.
