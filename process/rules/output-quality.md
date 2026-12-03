# Rule: Output Quality

Priority: required  
Applies to: all stages, all profiles

1. Stage output is the filled file in `process/templates/`, not a pasted checklist and not a one-line status.
2. Every required section is present. If a section does not apply, write `N/A` and the reason in that section.
3. Acceptance criteria, tests, and findings cite stable IDs. Later stages reuse those IDs; they do not invent a second naming scheme.
4. Write observable statements: actor, condition, and result. Reject "works correctly", "handle errors", "fast", "secure", "as usual", and "TBD" with no owner.
5. Do not leave a decision the next stage must invent. Unknowns are owned open questions, not silent defaults.
6. Evidence names the command, the scope, and the result, or an artifact path. Adapter output that contains `UNCONFIGURED` is a failed check.
7. Do not mark a stage done while any required template section is empty or any required gate check for the active profile is failing.
