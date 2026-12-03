# Skill: Orchestrate

## Goal

Coordinate the SDLC stages, enforce rules, select profile/adapters, and open the next stage only when the current gate passes—with coding hard limits and security constraints visible from Specify/Design onward.

## Inputs

- Change request / issue / goal statement
- Profile: `greenfield` | `maintain` | `hotfix`
- Repository languages/tooling signals
- Current stage and existing artifacts

## Checklist

- [ ] required: Profile selected and recorded
- [ ] required: Risk level noted (`low` | `medium` | `high`) with brief rationale
- [ ] required: Languages detected; matching adapters loaded
- [ ] required: Always-on rules loaded (common, NFR, evidence, testing, output-quality)
- [ ] required: Stage-specific rules loaded before entering the stage:
  - Specify → requirements-quality
  - Design → design-quality (+ secure-coding constraints)
  - Implement/Refactor → coding-conventions + coding-standards + secure-coding
  - Review → review-quality
  - Release → release-safety
- [ ] required: Change-management / dependencies / data-privacy rules loaded when triggered
- [ ] required: Quality constraints briefed into stage handoff (case classes; complexity ≤ 12; nesting ≤ 2; no N+1; OWASP/injection; design system when UI)
- [ ] required: Artifact location for this change recorded (issue/PR/`docs/changes/<id>/`)
- [ ] required: Current stage skill identified and its `process/templates/` file filled (no checklist paste)
- [ ] required: Current gate evaluated with evidence
- [ ] required: Next stage blocked until required gate checks pass
- [ ] required: If AC/design changed materially, downstream completed stages marked stale and re-run
- [ ] recommended: Publish a short stage status summary after each gate

## Outputs

- Orchestration record: profile, risk, adapters, artifact location, stage, gate results, blockers, constraint brief
- Pointer to the filled `process/templates/` artifact for the active stage
- Pointer to next skill to execute

## Done when

Gate for the active stage is decided (pass/fail) and the next allowed action is explicit.
