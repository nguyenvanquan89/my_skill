# Skill: Refactor

## Goal

Improve structure and clarity without changing externally observable behavior, while tightening conformance to coding standards.

## Inputs

- Green implementation
- Test suite as safety net
- `process/standards/coding-standards.md`
- `process/rules/coding-conventions.md`

## Checklist

- [ ] required: Behavior-preserving intent only (no feature additions)
- [ ] required: Full relevant test suite remains green after refactor
- [ ] required: Names/modules clarify domain meaning
- [ ] required: No unintended public contract/signature changes
- [ ] required: Diff stays reviewable (no unrelated drive-by rewrites)
- [ ] required: Lint/format still pass after refactor
- [ ] required: Complexity/duplication reduced without violating layering conventions
- [ ] required: New/changed functions stay at cyclomatic complexity **≤ 12**
- [ ] required: Control-flow nesting stays **≤ 2**; no new query-in-loop (N+1)
- [ ] required: Package/file placement still correct after moves/splits
- [ ] required: Secure-coding posture preserved (no new injection/XSS/raw-query risks)
- [ ] required: Error-handling and resource-cleanup paths remain correct
- [ ] required: Output follows `process/templates/refactor.md` and `process/rules/output-quality.md`
- [ ] recommended: Dead code from the change removed
- [ ] recommended: Hot-path refactors include before/after measurement note
- [ ] recommended: Comments kept only where they add non-obvious intent

## Outputs

- Filled `process/templates/refactor.md`
- Refactored diff
- Green test + lint/format evidence after refactor

## Done when

Tests remain green, conventions still hold, and the change is ready for independent review (`G4` still holds; proceed to review skill).
