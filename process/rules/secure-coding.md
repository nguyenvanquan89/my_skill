# Rule: Secure Coding (OWASP / Injection)

Priority: required  
Applies to: Implement + Refactor whenever code handles untrusted input, queries, rendering, files, or outbound calls

1. Never build SQL/NoSQL/LDAP/command/template strings by concatenating untrusted input; use parameterized/safe APIs only.
2. Never emit untrusted data into HTML/JS/UI as raw markup; context-encode or use an approved sanitizer for intentional rich text.
3. Enforce authentication and authorization on the server/trusted side for every sensitive operation touched by the change.
4. Validate and constrain untrusted input at trust boundaries (type, length, range, allowlist where appropriate).
5. Do not introduce secrets into source, logs, client bundles, or error messages.
6. For touched surfaces, address applicable OWASP Top 10 risks (injection, XSS, access control, SSRF, crypto misuse, misconfig, vulnerable deps, logging gaps).
7. Prefer framework-safe defaults; disable dangerous features (HTML raw render, dynamic eval/exec, open redirects) unless explicitly designed and reviewed.
8. Add or update negative tests for injection/authz deny paths when the change is security-sensitive.
