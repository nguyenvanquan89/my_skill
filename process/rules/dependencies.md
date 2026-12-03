# Rule: Dependencies & Supply Chain

Priority: required when adding/upgrading dependencies; recommended otherwise

1. New dependencies need a brief justification (why existing stack is insufficient) and a maintenance owner.
2. Prefer well-maintained packages; record license compatibility for the project.
3. Lockfiles must be committed/updated intentionally with the dependency change.
4. Do not introduce dependencies with known unresolved critical/high vulnerabilities when a safe alternative exists.
5. Avoid downloading unsigned/untrusted binaries in build or runtime paths.
