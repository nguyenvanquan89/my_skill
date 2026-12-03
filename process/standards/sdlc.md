# SDLC Standard

Aligned with common industry practice (requirements engineering, architecture review, secure SDLC, staged testing, CI/CD, operations feedback).

## Stages

1. **Specify** — problem, scope, acceptance criteria, NFRs
2. **Design** — architecture/change design, contracts, risks
3. **TDD Red** — failing tests that encode acceptance behavior
4. **Implement Green** — minimal code to pass tests
5. **Refactor** — improve structure without behavior change
6. **Review** — independent correctness, security, observability review
7. **Verify / QA** — regression + NFR verification
8. **Release** — controlled deploy, rollback, monitoring

## Invariants

- Quality is enforced at every stage, not only at the end
- Each stage has inputs, checklist, outputs, and a gate
- Evidence is required; self-declaration without proof is invalid
- Language/tool details belong in adapters, not in this standard
- Material AC changes invalidate downstream stage completions until re-gated
- Secure SDLC, observability, and data protection are first-class—not optional add-ons
