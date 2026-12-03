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

## Rules

- Do not put stage checklists here
- Prefer project-local commands when a repo already standardizes them
- Values below are starter defaults; override per repository
