# my_skill

Language-agnostic software development process framework for coding agents, with ready-to-use installs for **Cursor** and **Claude Code**.

## Layout

| Path | Purpose |
| --- | --- |
| `process/` | Canonical standards, rules, stage skills, gates, language adapters |
| `.cursor/` | Cursor project rules + skills |
| `AGENTS.md` | Cursor/agent entry instructions |
| `.claude/` | Claude Code rules, skills, subagents |
| `CLAUDE.md` | Claude Code entry instructions |
| `install/` | Copy this kit into another repository |

## Quick start in this repo

1. Open the repo in Cursor or Claude Code
2. Start with `/sdlc-orchestrate`
3. Choose profile: `greenfield` | `maintain` | `hotfix`
4. Follow stage skills; advance only when the matching gate is green

## Install into another project

```bash
./install/install-into-repo.sh /path/to/your-app        # Cursor + Claude + process
./install/install-into-repo.sh /path/to/your-app --cursor
./install/install-into-repo.sh /path/to/your-app --claude
```

Details: [`install/README.md`](./install/README.md)

## Process model

`Standards → Rules → Skills → Gates → Adapters`

See [`process/README.md`](./process/README.md).
