# Rule: Data & Privacy

Priority: required when the change touches user/customer data, logs, exports, analytics, or storage

1. Identify data classes touched (public, internal, confidential, PII/sensitive).
2. Collect/store/process only data required for the AC; document retention if new data is persisted.
3. Mask/redact sensitive fields in logs, traces, errors, and support tooling.
4. Access to sensitive data must be authorized and auditable.
5. Exports, backups, and test fixtures must not contain unsanitized production PII unless explicitly approved.
