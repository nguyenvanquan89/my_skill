# Quality Attributes (NFR Baseline)

Non-functional requirements that apply across languages and stacks.

## Security

- Authenticate and authorize every sensitive operation
- Validate and sanitize untrusted input at trust boundaries
- Never commit secrets; use secret managers / env injection
- Prefer least privilege for service identities
- Record threat assumptions for high-risk changes
- Review new/upgraded dependencies for known high/critical issues

## Reliability

- Define failure behavior (timeouts, retries, idempotency where needed)
- Avoid silent error swallowing
- Provide rollback or feature-flag disable path for risky releases
- Make concurrent access and duplicate-request behavior explicit

## Observability

- Structured logs with correlation/request id
- Trace important request paths across service boundaries
- Metrics for success/error rate and latency on critical flows
- Alerts mapped to user-visible or data-integrity failures

## Performance & scalability

- State expected load and latency budgets for critical paths
- Avoid unbounded work (N+1, unrestricted fan-out, sync over-fetch)
- Measure before optimizing; keep evidence for material changes

## Data & privacy

- Classify data touched by the change
- Minimize collection/retention; redact sensitive fields in telemetry
- Keep fixtures and exports free of unsanitized production PII

## Usability & accessibility

- Touched UI flows remain operable by keyboard and expose accessible names where the platform expects them
- User-visible errors are actionable and non-leaky (no internal secrets/stack traces to end users)

## Maintainability

- Clear module boundaries and stable contracts
- Tests protect behavior, not implementation trivia
- Document decisions that future maintainers cannot infer from code
