# Output quality hardening

Profile: `maintain`  
Risk: `medium` — kit text is what every later agent emits; false-green scans and thin artifacts propagate.

## Acceptance criteria

| ID | Statement | Verification |
| --- | --- | --- |
| AC-1 | Each stage has a required template, and tool wrappers name that template plus the stage rules | `scripts/check-kit.sh` |
| AC-2 | G1 requires actors/journey, UI constraints, and owned questions; G2 requires TDD seams and threat notes; G4 requires docs/contracts | `scripts/check-kit.sh` |
| AC-3 | Unconfigured secret, SAST, audit, and CI commands exit 1 with `UNCONFIGURED` | `scripts/check-kit.sh` and a sample command |
| AC-4 | Go format check fails when `gofmt -l` lists files | `scripts/check-kit.sh` |
| AC-5 | Installer rejects a missing directory before `cd`, and merges `process/` without deleting project-added files | installer smoke in a temp directory |

## Evidence

`bash scripts/check-kit.sh` exits 0. Installer smoke: missing directory exits 1 before `cd`; `--process-only` keeps `process/adapters/extra/note.txt`, overwrites a same-named `adapter.yml`, and does not copy `AGENTS.md`. Parsed Go `format.command` exits 1 on an unformatted file and 0 after `gofmt -w`. Unconfigured `secrets.command` exits 1 and prints `UNCONFIGURED`.
