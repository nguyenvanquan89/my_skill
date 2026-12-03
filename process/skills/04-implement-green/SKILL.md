# Skill: Implement Green

## Goal

Write the minimal production code needed to make the failing tests pass without expanding scope, while meeting coding standards, structure conventions, clean-code expectations, and secure-coding requirements.

## Inputs

- Red tests + AC traceability
- Design artifact
- Language adapter (build/test/lint/format/sast commands)
- `process/standards/coding-standards.md`
- `process/rules/coding-conventions.md`
- `process/rules/secure-coding.md`
- Target repo local style/package/design-system docs (if present)

## Checklist

### Scope & correctness

- [ ] required: Implementation addresses only approved AC/design scope
- [ ] required: Previously red tests now pass
- [ ] required: Existing required regression tests still pass
- [ ] required: Behavior matches design contracts (API/events/schema)

### Naming, structure, clean code

- [ ] required: Variable / function / class (or equivalent) names follow coding standards and project casing
- [ ] required: Code placed in the correct package/module/folder layer of the project
- [ ] required: Files split when responsibilities diverge or review/testability suffers; no speculative micro-files
- [ ] required: Clean-code baseline met (SRP-focused units, explicit dependencies, readable control flow)
- [ ] required: Code remains maintainable (clear names, localized complexity, no dead/debug code)
- [ ] required: Every new/changed function/method has cyclomatic complexity **≤ 12** (else split/extract)
- [ ] required: Control-flow nesting (`if`/`for`/`while`/equivalent) **≤ 2** levels
- [ ] required: No query/remote fetch inside loops (no N+1); use batch/preload/join/dataloader
- [ ] required: Extension seams follow design (no hard-wired change that forces edits across unrelated call sites when a seam was planned)
- [ ] required: Lint/format checks pass (`adapter lint/format`) or waived with owner+expiry
- [ ] required: No magic business values; use named constants/config where meaningful
- [ ] required: Error/return handling follows stack + project convention (no silent swallow)

### Design system (UI)

- [ ] required (UI): Uses project design-system components/tokens before inventing new visuals
- [ ] required (UI): No duplicate one-off primitives that already exist in the design system
- [ ] recommended (UI): Accessibility of touched interaction preserved

### Secure coding (OWASP / injection)

- [ ] required: No SQL/NoSQL injection risk — parameterized/safe queries only
- [ ] required: No HTML/XSS injection risk — encode/escape or approved sanitizer only
- [ ] required: No command/template/LDAP injection via string concatenation of untrusted input
- [ ] required: Authn/authz enforced on sensitive operations server-side / trusted side
- [ ] required: Untrusted input validated at trust boundaries
- [ ] required: Applicable OWASP risks for the touched surface reviewed and mitigated (or N/A + reason)
- [ ] required: No secrets introduced; sensitive values stay out of source/logs/errors
- [ ] required (security-sensitive): Negative tests cover deny/injection/validation failure paths

### Safety & NFRs

- [ ] required: Structured logging/tracing/metrics hooks added where the design requires
- [ ] required: Timeouts/retries/idempotency match design for remote/async calls
- [ ] required: Resources are closed/cleaned up on success and failure paths
- [ ] required: No production-blocking TODO/FIXME without tracked follow-up
- [ ] required: Output follows `process/templates/implement.md` and `process/rules/output-quality.md`
- [ ] required: Public contracts/docs/changelog updated when externally visible behavior changes (hotfix may defer non-critical polish only with owner + due date; otherwise N/A)

### Recommended

- [ ] recommended: Temporary debug code removed
- [ ] recommended: Feature flags wired with safe defaults when designed
- [ ] recommended: New/upgraded dependencies justified and lockfile updated intentionally
- [ ] recommended: SAST/adapter security scan clean for touched areas

## Outputs

- Filled `process/templates/implement.md`
- Implementation diff
- Green test evidence
- Lint/format evidence
- Secure-coding notes (mitigations or N/A reasons)
- Notes on residual risks / follow-ups

## Done when

Gate `G4-implementation-green` can be evaluated.
