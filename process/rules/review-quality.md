# Rule: Review Quality

Priority: required  
Applies to: Review stage

1. Reviewer must be independent from the sole implementer of the change unit.
2. Review against spec + design + coding standards + secure-coding + test case-class matrix—not style-only nits.
3. Any required-gate violation (complexity, nesting, N+1, injection, missing tests) is a blocking finding.
4. Approvals require recorded decision and residual risks; “LGTM” without checklist coverage is invalid evidence.
5. Request-changes must cite concrete violated rule/checklist item IDs when possible.
