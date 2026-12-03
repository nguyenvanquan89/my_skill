# Install packs

Ready-to-use wiring for **Cursor** and **Claude Code** on top of the canonical `process/` kit.

## What gets installed

| Target | Paths |
| --- | --- |
| Shared process (source of truth) | `process/` |
| Cursor | `AGENTS.md`, `.cursor/rules/`, `.cursor/skills/` |
| Claude Code | `CLAUDE.md`, `.claude/rules/`, `.claude/skills/`, `.claude/agents/` |

## Install into another repository

From this repo root:

```bash
# Cursor + Claude + process
./install/install-into-repo.sh /path/to/your-app

# Cursor only
./install/install-into-repo.sh /path/to/your-app --cursor

# Claude Code only
./install/install-into-repo.sh /path/to/your-app --claude
```

The script copies files (does not delete existing unrelated rules/skills). Existing same-named files are overwritten.

## Use without copying (this repo)

Open this repository in Cursor or Claude Code. Project rules/skills/agents load automatically.

### Cursor

- Rules under `.cursor/rules/` apply automatically
- Invoke `/sdlc-orchestrate` or ask the agent to start SDLC delivery
- Stage skills: `/sdlc-specify`, `/sdlc-design`, `/sdlc-tdd-red`, `/sdlc-implement`, `/sdlc-refactor`, `/sdlc-review`, `/sdlc-verify`, `/sdlc-release`

### Claude Code

- `CLAUDE.md` + `.claude/rules/` load at session start
- Skills: `/sdlc-orchestrate`, … same names as Cursor
- Subagents under `.claude/agents/` for isolated stage work

## After install in a product repo

1. Keep `process/` as the checklist/gate source of truth
2. Override only `process/adapters/<lang>/adapter.yml` (or add a repo-local adapter) to match real CI commands
3. Choose profile per change: `greenfield` | `maintain` | `hotfix`
