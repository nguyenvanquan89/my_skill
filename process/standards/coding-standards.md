# Coding Standards (language-agnostic)

Baseline standards for the **Implement** and **Refactor** stages. Language/tool specifics live in `process/adapters/<lang>/` and in the target repo’s local style config (eslint/ruff/editorconfig/etc.).

## 1. Naming (variables, functions, classes)

- Names express domain meaning; avoid cryptic abbreviations unless ubiquitous in the domain
- **Variables / fields**: nouns or noun phrases; boolean names read as predicates (`isReady`, `hasAccess`)
- **Functions / methods**: verb or verb phrases describing the action (`createOrder`, `validateInput`)
- **Classes / types / components**: nouns for entities/services; avoid vague names (`Manager`, `Helper`, `Util`) unless narrowly scoped
- **Constants**: stable, SCREAMING_SNAKE or project-local constant convention; no magic business values inline
- One concept per symbol; do not reuse a name for different meanings in the same scope
- Match the casing/style of the language **and** surrounding project code (camelCase, PascalCase, snake_case, etc.)

## 2. Package / module / project structure

- Place new code in the existing package/module layer that owns the concern (UI, domain, application, infrastructure, etc.)
- Do not put business rules inside transport/UI adapters, or infrastructure details inside domain cores, unless the repo’s architecture explicitly allows it
- Public package/module APIs stay small; prefer internal packages for implementation details
- Follow the repository’s documented folder layout; if none exists, mirror the nearest feature’s structure and record the choice in the design/ADR
- Cross-feature imports go through approved boundaries/contracts—no “reach into internals” shortcuts

## 3. File splitting rules

Split into a new file/module when **any** of these is true:

- File mixes unrelated responsibilities (UI + persistence + domain in one place)
- A type/function set is reused by multiple callers and deserves a clear home
- File size/complexity makes review hard (rough guide: hard to understand in one screenful of responsibility)
- Testing requires isolating a seam (ports/adapters, pure domain logic)

Do **not** split only to create 1-line files or speculative “future” folders. Keep cohesive units together.

## 4. Clean code, maintainability, extensibility

- Single responsibility at function/class/module level
- Prefer composition over unnecessary inheritance
- Explicit dependencies (inject/pass collaborators; avoid hidden globals)
- Fail fast with clear errors; no silent catches
- Prefer immutable data where practical; localize mutation
- Extend via open seams (interfaces/strategies/plugins/feature modules) instead of editing every call site when the design calls for it
- No speculative generality outside approved AC/design (“just in case” frameworks)
- Dead code, commented-out blocks, and debug prints do not ship

## 4.1 Complexity, nesting, and query-in-loop hard limits

Default thresholds for this kit (stricter repo limits win if present):

| Rule | Limit | Required action |
| --- | --- | --- |
| Cyclomatic complexity per function/method | **≤ 12** | If **> 12**, must split/extract before merge |
| Nesting depth of `if` / `for` / `while` / `switch` / equivalent | **≤ 2** | Nesting **> 2** is not allowed; use early return, guard clauses, extraction, or polymorphism |
| Data-store / remote **query inside a loop** (N+1) | **Forbidden** by default | Batch/preload/`IN` query/join/dataloader/cache; loop may process already-fetched data only |

Notes:

- Nesting depth counts control-flow constructs inside one function/method body (not counting the function itself).
- “Query” includes SQL/NoSQL/ORM fetches, search calls, and remote service calls that fetch per-iteration entities when a batch alternative exists.
- Waivers require owner, reason, measured impact, and expiry; prefer fixing over waiving.
- Prefer tooling when available (`complexity` lint rules, ESLint `complexity`/`max-depth`, Sonar, golangci-lint, etc.).

## 5. Design system & UI consistency

When the change touches UI:

- Use the project’s design system / component library tokens and components before inventing new ones
- Do not hardcode colors/spacing/typography that already exist as design tokens
- New reusable UI primitives require explicit approval (design/ADR) and belong in the design-system location, not feature one-offs duplicated
- Accessibility of the touched interaction remains intact (name, keyboard, contrast expectations of the platform)

If the repo has no design system, stay visually/structurally consistent with adjacent screens and note the gap.

## 6. Secure coding (OWASP-oriented)

Treat all external input as untrusted (HTTP, UI forms, query params, headers, files, messages, DB-to-UI reflections).

### Injection

- **SQL/NoSQL injection**: never concatenate untrusted input into queries; use parameterized queries / bound parameters / approved query builders only
- **HTML/XSS injection**: never render untrusted HTML as raw markup; encode/escape output by context; sanitize only with an approved library when rich text is required
- **Command/OS injection**: no shell assembly from untrusted input; use argv arrays / safe APIs
- **LDAP/XPath/template injection**: use parameterized APIs / safe templating; disable unsafe eval-like features

### Broader OWASP baseline for touched code

- Broken access control: enforce authn/authz on every sensitive operation server-side
- Cryptographic failures: no custom crypto; use vetted libraries; secrets never in source
- Insecure design: follow threat notes from design for high-risk flows
- Security misconfiguration: no debug flags/default creds in production paths
- Vulnerable components: new/upgraded deps reviewed (see `rules/dependencies.md`)
- Auth failures: safe error messages; no credential leakage
- Software/data integrity: verify signed artifacts where applicable; protect CI/deploy trust
- Logging/monitoring failures: security-relevant events logged without sensitive payloads
- SSRF: validate/allowlist outbound URLs when user controls destinations

## 7. Style & formatting

- Match the repository’s formatter/linter; do not introduce a second style in the same area
- Keep imports/includes ordered per project convention
- Comments explain non-obvious intent/trade-offs, not what the code already says
- Public APIs get contract-level docs when the project expects them

## 8. Project-local conventions (override/extend)

Apply in this order:

1. Repo style config + CI lint/format/SAST gates
2. Repo `CONTRIBUTING` / coding guide / package layout / design system docs / ADRs
3. This baseline standard

Adapters enforce style/security tooling via `lint.command`, `format.command`, and `sast.command`.
