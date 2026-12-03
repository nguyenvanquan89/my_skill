# Gates

Stage-exit predicates. A stage may advance only when all `required` checks for the active profile pass.

## Gate sequence

1. `G1-spec-ready`
2. `G2-design-ready`
3. `G3-tests-defined`
4. `G4-implementation-green`
5. `G5-review-approved`
6. `G6-nfr-verified`
7. `G7-release-ready`

## Check types

- `artifact` — required document/output exists and satisfies assert
- `command_evidence` — adapter command exits 0 and the output is a real scan or test result. Exit non-zero fails the check. Output containing `UNCONFIGURED` is a fail even if someone later wraps the command.
- `review` — independent human/agent review sign-off

## Profiles

Checks with `profiles: [...]` apply only to those profiles. Checks without `profiles` apply to all.
