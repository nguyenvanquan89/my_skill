# Skill: Refactor

## Goal

Improve structure and clarity without changing externally observable behavior.

## Inputs

- Green implementation
- Test suite as safety net

## Checklist

- [ ] required: Behavior-preserving intent only (no feature additions)
- [ ] required: Full relevant test suite remains green after refactor
- [ ] required: Names/modules clarify domain meaning
- [ ] required: No unintended public contract/signature changes
- [ ] required: Diff stays reviewable (no unrelated drive-by rewrites)
- [ ] recommended: Duplication reduced where it improves maintainability
- [ ] recommended: Complexity hotspots simplified
- [ ] recommended: Dead code from the change removed
- [ ] recommended: Hot-path refactors include before/after measurement note

## Outputs

- Refactored diff
- Green test evidence after refactor

## Done when

Tests remain green and the change is ready for independent review (`G4` still holds; proceed to review skill).
