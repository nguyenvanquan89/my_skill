# Rule: Mandatory NFRs

Priority: required  
Applies to: all profiles unless a time-boxed waiver exists

1. Security controls at trust boundaries are not optional for touched endpoints/commands.
2. Errors must be handled intentionally; do not swallow exceptions without log + rationale.
3. User/request flows touched by the change must emit structured logs with a correlation id.
4. Cross-service or critical async paths touched by the change must preserve or add tracing context.
5. Do not log secrets, tokens, passwords, or raw sensitive PII.
6. Performance-sensitive paths need a stated budget or measurement note when behavior/load characteristics change.
