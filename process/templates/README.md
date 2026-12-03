# Stage output templates

Fill the template for the active stage. Do not submit a checklist copy.

| Stage | Template |
| --- | --- |
| Specify | `specify.md` |
| Design | `design.md` |
| TDD Red | `tdd-red.md` |
| Implement | `implement.md` |
| Refactor | `refactor.md` |
| Review | `review.md` |
| Verify | `verify.md` |
| Release | `release.md` |

Rules: `process/rules/output-quality.md`. Store the filled artifact under `docs/changes/<id>/` or the issue/PR body.

The gate table at the bottom of each template must be filled. `pass` needs a pointer to the section or command output that proves it. `N/A` needs a reason. Profile-only checks are `N/A` on other profiles.
