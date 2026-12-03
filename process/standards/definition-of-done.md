# Definition of Done (DoD)

A change is done only when all required items below are true for the selected profile (`greenfield` | `maintain` | `hotfix`).

## Universal required

- [ ] Acceptance criteria are written and testable
- [ ] Automated tests covering the change exist and pass in CI
- [ ] Code review approved by an independent reviewer role
- [ ] No required gate is red
- [ ] Security checklist for the diff is completed
- [ ] Logging/tracing/metrics expectations for touched flows are met or explicitly waived
- [ ] Documentation/contracts/changelog updated when externally visible behavior changed
- [ ] No unresolved blocker/critical findings remain
- [ ] Rollback or disable strategy exists for production-bound changes
- [ ] Evidence for required checklist items is recorded

## Maintain profile additions

- [ ] Impact analysis completed for shared modules and dependents
- [ ] Regression scope identified and executed
- [ ] Compatibility/migration strategy verified when contracts or data change

## Hotfix profile exceptions

Allowed to defer non-critical docs polish and non-blocking refactors.

Still required:

- [ ] Minimal reproducing test or verification evidence
- [ ] Safety/security review of the fix
- [ ] Rollback plan
- [ ] Follow-up ticket for deferred required work (owner + due date)
