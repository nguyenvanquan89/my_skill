# Software Development Process Framework

Language-agnostic SDLC framework for coding agents and human teams.

## Layers

| Layer | Path | Role |
| --- | --- | --- |
| Standards | `standards/` | Industry-aligned principles (WHAT at policy level) |
| Rules | `rules/` | Short mandatory constraints by stage/trigger (requirements, design, coding, review, release, …) |
| Skills | `skills/` | Stage procedures + checklists (HOW) |
| Gates | `gates/` | Stage-exit predicates + evidence (PROOF) |
| Adapters | `adapters/` | Language/toolchain mappings only |
| Templates | `templates/` | Required shape of each stage's output |

Current version: see `VERSION`. Coding hard limits are enforced in Implement, but Specify/Design must enable them and Review/Verify must re-check them.

## Operating model

```text
Orchestrator
  -> load stage skill
  -> apply common rules
  -> produce artifacts
  -> evaluate gates (+ language adapter)
  -> pass only then open next stage
```

## Profiles

- `greenfield` — full checklist
- `maintain` — full checklist + mandatory impact analysis
- `hotfix` — reduced checklist; safety/NFR/regression gates still required

Set profile in the change request or orchestrator context.

## Required vs recommended

Checklist items and gate checks are marked:

- `required` — must pass to advance
- `recommended` — should pass; track exceptions with owner + expiry

## Quick start for agents

1. Read `rules/common.md` and `rules/output-quality.md`
2. Start at `skills/00-orchestrate/SKILL.md`
3. Fill `templates/` for the active stage before calling its gate green
4. Detect repo languages and load matching `adapters/<lang>/`
5. Advance only when the current gate in `gates/` is green
