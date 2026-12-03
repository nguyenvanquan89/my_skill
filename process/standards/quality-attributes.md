# Quality Attributes (NFR Baseline)

Non-functional requirements that apply across languages and stacks.

## Security

- Authenticate and authorize every sensitive operation
- Validate and sanitize untrusted input at trust boundaries
- Never commit secrets; use secret managers / env injection
- Prefer least privilege for service identities
- Record threat assumptions for high-risk changes

## Reliability

- Define failure behavior (timeouts, retries, idempotency where needed)
- Avoid silent error swallowing
- Provide rollback or feature-flag disable path for risky releases

## Observability

- Structured logs with correlation/request id
- Trace important request paths across service boundaries
- Metrics for success/error rate and latency on critical flows
- Alerts mapped to user-visible or data-integrity failures

## Performance & scalability

- State expected load and latency budgets for critical paths
- Avoid unbounded work (N+1, unrestricted fan-out, sync over-fetch)
- Measure before optimizing; keep evidence for material changes

## Maintainability

- Clear module boundaries and stable contracts
- Tests protect behavior, not implementation trivia
- Document decisions that future maintainers cannot infer from code
