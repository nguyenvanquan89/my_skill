# Coding Standards (language-agnostic)

Baseline standards for the **Implement** and **Refactor** stages. Language/tool specifics live in `process/adapters/<lang>/` and in the target repo’s local style config (eslint/ruff/editorconfig/etc.).

## 1. Readability & naming

- Names express domain meaning (what/why), not implementation noise
- Prefer clear names over abbreviations unless the abbreviation is ubiquitous in the domain
- One concept per symbol; avoid overloaded meanings
- Keep functions/methods focused on a single responsibility

## 2. Structure & design

- Respect existing module boundaries and layering from the design/architecture
- Depend on abstractions/contracts at trust boundaries; avoid leaking infra details upward
- Prefer composition over unnecessary inheritance
- Keep cyclomatic complexity reviewable; extract when branches obscure intent
- No speculative generality (“just in case”) outside approved AC/design

## 3. Correctness & safety

- Validate untrusted input at trust boundaries
- Handle all relevant failure paths intentionally (return/error/exception policy of the stack)
- Avoid silent catches; log + contextualize when absorbing an error is deliberate
- Prefer immutable data where practical; make mutation explicit and localized
- No magic numbers/strings for business-significant values—use named constants/config
- Avoid TODOs that block production behavior without a tracked follow-up

## 4. Concurrency & IO

- Document shared-state assumptions
- Use timeouts on remote/IO calls
- Make retries idempotent or explicitly safe
- Close/dispose resources on all paths

## 5. Observability & privacy

- Use structured logs with correlation ids on touched request flows
- Do not log secrets or raw sensitive PII
- Emit metrics for critical success/failure paths when required by design

## 6. Style & formatting

- Match the repository’s formatter/linter; do not introduce a second style in the same area
- Keep imports/includes ordered per project convention
- Comments explain non-obvious intent/trade-offs, not what the code already says
- Public APIs get contract-level docs when the project expects them

## 7. Project-local conventions (override/extend)

If the target repo has local coding guides, follow them in this order:

1. Repo style config + CI lint/format gates
2. Repo `CONTRIBUTING` / coding guide / ADR constraints
3. This baseline standard

Adapters enforce style mechanically via `lint.command` / `format.command`.
