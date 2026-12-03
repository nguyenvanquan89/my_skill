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
- [ ] required: Languages detected; matching adapters loaded
- [ ] required: Common + NFR rules loaded
- [ ] required: Change-management rule loaded when profile/risk requires it
- [ ] required: Current stage skill identified
- [ ] required: Current gate evaluated with evidence
- [ ] required: Next stage blocked until required gate checks pass
- [ ] recommended: Publish a short stage status summary after each gate

## Outputs

- Orchestration record: profile, adapters, stage, gate results, blockers
- Pointer to next skill to execute

## Done when

Gate for the active stage is decided (pass/fail) and the next allowed action is explicit.
