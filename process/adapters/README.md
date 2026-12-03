# Language Adapters

Adapters map language-agnostic gates to concrete toolchain commands.

## Contract

Each adapter directory should provide `adapter.yml` with keys referenced by gates:

- `test.command`
- `lint.command`
- `secrets.command`
- `sast.command`
- `ci.status`
- `smoke.command`
- optional: `coverage.command`, `format.command`, `build.command`, `deps.audit.command`

`secrets.command`, `sast.command`, `deps.audit.command`, and `ci.status` ship as fail-closed placeholders (`UNCONFIGURED`, exit 1). Replace them with the repository's real scanner and CI status command before treating G4/G6 as green. A placeholder that exits 0 is not evidence.

## Rules

- Do not put stage checklists here
- Prefer project-local commands when a repo already standardizes them
- Values below are starter defaults; override per repository
