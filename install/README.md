# Install packs

Ready-to-use wiring for **Cursor** and **Claude Code** on top of the canonical `process/` kit.

Full team guide (Vietnamese): [`../GUIDE.md`](../GUIDE.md)

## What gets installed

| Target | Paths |
| --- | --- |
| Shared process (source of truth) | `process/` |
| Cursor | `AGENTS.md`, `.cursor/rules/`, `.cursor/skills/` |
| Claude Code | `CLAUDE.md`, `.claude/rules/`, `.claude/skills/`, `.claude/agents/` |

## Share with teammates

### Preferred: commit into the project repo

Install once into the product repository, commit the files, then teammates only need to clone/pull.

### Quick share: zip

From this kit repo root:

```bash
zip -r sdlc-kit.zip process .cursor .claude AGENTS.md CLAUDE.md install README.md GUIDE.md
```

Include at least: `process/`, `.cursor/`, `.claude/`, `AGENTS.md`, `CLAUDE.md`, `install/`.  
Do not include `.git/`, secrets, or build artifacts.

## Install into another repository

From this repo root:

```bash
# Cursor + Claude + process
./install/install-into-repo.sh /path/to/your-app

# Cursor only
./install/install-into-repo.sh /path/to/your-app --cursor

# Claude Code only
./install/install-into-repo.sh /path/to/your-app --claude

# process/ only
./install/install-into-repo.sh /path/to/your-app --process-only
```

Or unzip `sdlc-kit.zip`, then run the same installer from the extracted folder.

The script copies files (does not delete existing unrelated rules/skills). Existing same-named files are overwritten. `process/` is merged, so files the project added under `process/` stay; a same-named `adapter.yml` is overwritten and should be reviewed.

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

## Daily usage

1. Open the **project repo** (with kit installed) in Cursor or Claude Code
2. Start with `/sdlc-orchestrate`
3. Choose profile: `greenfield` | `maintain` | `hotfix`
4. Run stage skills in order; advance only when required gate checks pass with evidence
5. Use `process/adapters/<lang>/adapter.yml` for concrete test/lint/sast/smoke commands

## After install in a product repo

1. Keep `process/` as the checklist/gate source of truth
2. Override only `process/adapters/<lang>/adapter.yml` (or add a repo-local adapter) to match real CI commands
3. Choose profile per change: `greenfield` | `maintain` | `hotfix`
4. Prefer committing the installed kit so every member shares the same version
