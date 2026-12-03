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

## Guide

Hướng dẫn cài đặt, zip/share cho team, và cách dùng hàng ngày: [`GUIDE.md`](./GUIDE.md)

## Quick start in this repo

1. Open the repo in Cursor or Claude Code
2. Start with `/sdlc-orchestrate`
3. Choose profile: `greenfield` | `maintain` | `hotfix`
4. Follow stage skills; advance only when the matching gate is green

## Install / share

```bash
# Install into another project
./install/install-into-repo.sh /path/to/your-app        # Cursor + Claude + process
./install/install-into-repo.sh /path/to/your-app --cursor
./install/install-into-repo.sh /path/to/your-app --claude

# Zip to share with teammates
zip -r sdlc-kit.zip process .cursor .claude AGENTS.md CLAUDE.md install README.md GUIDE.md
```

Details: [`GUIDE.md`](./GUIDE.md) · [`install/README.md`](./install/README.md)

## Process model

`Standards → Rules → Skills → Gates → Adapters`

See [`process/README.md`](./process/README.md).

Kit self-check (templates, gates, fail-closed adapters, installer):

```bash
bash scripts/check-kit.sh
```
