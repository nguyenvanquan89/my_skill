# Skill: Orchestrate

## Goal

Coordinate the SDLC stages, enforce rules, select profile/adapters, and open the next stage only when the current gate passes.

## Inputs

- Change request / issue / goal statement
- Profile: `greenfield` | `maintain` | `hotfix`
- Repository languages/tooling signals
- Current stage and existing artifacts

## Checklist

- [ ] required: Profile selected and recorded
- [ ] required: Risk level noted (`low` | `medium` | `high`) with brief rationale
- [ ] required: Languages detected; matching adapters loaded
- [ ] required: Common + NFR + evidence + testing rules loaded
- [ ] required: Coding-conventions + coding-standards (+ secure-coding when input/query/render touched) loaded before Implement/Refactor
- [ ] required: Change-management / dependencies / data-privacy rules loaded when triggered
- [ ] required: Artifact location for this change recorded (issue/PR/`docs/changes/<id>/`)
- [ ] required: Current stage skill identified
- [ ] required: Current gate evaluated with evidence
- [ ] required: Next stage blocked until required gate checks pass
- [ ] required: If AC/design changed materially, downstream completed stages marked stale and re-run
- [ ] recommended: Publish a short stage status summary after each gate

## Outputs

- Orchestration record: profile, risk, adapters, artifact location, stage, gate results, blockers
- Pointer to next skill to execute

## Done when

Gate for the active stage is decided (pass/fail) and the next allowed action is explicit.
