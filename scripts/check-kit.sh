#!/usr/bin/env bash
# Consistency checks for kit output quality. Fails closed on known gaps.
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
failures=0

fail() {
  echo "FAIL: $*" >&2
  failures=$((failures + 1))
}

severity_of() {
  local file="$1"
  local id="$2"
  awk -v id="$id" '
    $0 ~ "^[[:space:]]*- id: " id "$" { found = 1; next }
    found && $0 ~ "^[[:space:]]*severity:" { print $2; exit }
    found && $0 ~ "^[[:space:]]*- id:" { exit }
  ' "$file"
}

require_severity() {
  local file="$1"
  local id="$2"
  local want="$3"
  local got
  got=$(severity_of "$file" "$id")
  if [[ "$got" != "$want" ]]; then
    fail "$file check $id severity is '${got:-missing}', want $want"
  fi
}

require_file() {
  local path="$1"
  if [[ ! -f "$ROOT/$path" ]]; then
    fail "missing $path"
  fi
}

require_contains() {
  local path="$1"
  local needle="$2"
  if [[ ! -f "$ROOT/$path" ]] || ! grep -qF -- "$needle" "$ROOT/$path"; then
    fail "$path must contain: $needle"
  fi
}

echo "check templates and output-quality rule"
for name in specify design tdd-red implement refactor review verify release; do
  require_file "process/templates/$name.md"
done
require_file "process/rules/output-quality.md"
require_contains "process/rules/common.md" "process/rules/output-quality.md"
require_contains "process/rules/README.md" "output-quality.md"
require_contains "process/skills/00-orchestrate/SKILL.md" "process/templates/"
require_contains "process/skills/04-implement-green/SKILL.md" "process/templates/implement.md"

echo "check gate coverage matches skills"
require_severity "process/gates/G1-spec-ready.yml" "actors-journey" "required"
require_severity "process/gates/G1-spec-ready.yml" "ui-constraints" "required"
require_severity "process/gates/G1-spec-ready.yml" "open-questions-owned" "required"
require_severity "process/gates/G2-design-ready.yml" "tdd-seams" "required"
require_severity "process/gates/G2-design-ready.yml" "threat-notes" "required"
require_severity "process/gates/G4-implementation-green.yml" "docs-contracts" "required"

echo "check templates cite every required gate id"
declare -A gate_template=(
  [process/gates/G1-spec-ready.yml]=process/templates/specify.md
  [process/gates/G2-design-ready.yml]=process/templates/design.md
  [process/gates/G3-tests-defined.yml]=process/templates/tdd-red.md
  [process/gates/G4-implementation-green.yml]=process/templates/implement.md
  [process/gates/G5-review-approved.yml]=process/templates/review.md
  [process/gates/G6-nfr-verified.yml]=process/templates/verify.md
  [process/gates/G7-release-ready.yml]=process/templates/release.md
)
for gate in "${!gate_template[@]}"; do
  template="${gate_template[$gate]}"
  ids=$(awk '/^checks:/{c=1; next} c && /^[^ ]/{c=0} c && $1=="-" && $2=="id:" {print $3}' "$ROOT/$gate")
  for id in $ids; do
    require_contains "$template" "$id"
  done
done

echo "check unconfigured adapter commands fail closed"
for adapter in "$ROOT"/process/adapters/*/adapter.yml; do
  rel=${adapter#"$ROOT"/}
  for key in secrets.command sast.command deps.audit.command ci.status; do
    line=$(grep -E "^[[:space:]]*${key}:" "$adapter" || true)
    if [[ -z "$line" ]]; then
      fail "$rel missing $key"
      continue
    fi
    if grep -q "echo 'Configure" <<<"$line"; then
      fail "$rel $key still uses a successful echo placeholder"
    fi
    if ! grep -q "UNCONFIGURED" <<<"$line" || ! grep -q "exit 1" <<<"$line"; then
      fail "$rel $key must print UNCONFIGURED and exit 1 until replaced"
    fi
  done
done

go_format=$(grep -E "^[[:space:]]*format.command:" "$ROOT/process/adapters/go/adapter.yml" || true)
if ! grep -q "gofmt" <<<"$go_format" || ! grep -q "NR!=0" <<<"$go_format"; then
  fail "go format.command must fail when gofmt -l finds files (gofmt piped to awk NR!=0)"
fi

echo "check installer does not wipe project-owned process files"
require_contains "install/install-into-repo.sh" "merge_tree"
require_contains "install/install-into-repo.sh" "Target directory not found"
if awk '
  /^merge_tree\(\)/ { in_fn = 1; next }
  in_fn && /^[A-Za-z_][A-Za-z0-9_]*\(\)/ { exit 0 }
  in_fn && /rm -rf/ { exit 1 }
' "$ROOT/install/install-into-repo.sh"; then
  :
else
  fail "merge_tree must not delete the destination tree"
fi
if ! awk '
  /TARGET=\$\(cd/ { seen_cd = 1 }
  /Target directory not found/ { if (!seen_cd) found = 1 }
  END { exit !found }
' "$ROOT/install/install-into-repo.sh"; then
  fail "installer must reject a missing target before cd"
fi

echo "check tool wrappers name stage rules and templates"
declare -A wrapper_needles=(
  [sdlc-orchestrate]="process/rules/output-quality.md"
  [sdlc-specify]="process/rules/requirements-quality.md"
  [sdlc-design]="process/rules/design-quality.md"
  [sdlc-tdd-red]="process/rules/testing.md"
  [sdlc-implement]="process/rules/secure-coding.md"
  [sdlc-refactor]="process/rules/coding-conventions.md"
  [sdlc-review]="process/rules/review-quality.md"
  [sdlc-verify]="process/rules/nfr-mandatory.md"
  [sdlc-release]="process/rules/release-safety.md"
)
declare -A wrapper_templates=(
  [sdlc-specify]=process/templates/specify.md
  [sdlc-design]=process/templates/design.md
  [sdlc-tdd-red]=process/templates/tdd-red.md
  [sdlc-implement]=process/templates/implement.md
  [sdlc-refactor]=process/templates/refactor.md
  [sdlc-review]=process/templates/review.md
  [sdlc-verify]=process/templates/verify.md
  [sdlc-release]=process/templates/release.md
)
for pack in .cursor .claude; do
  for skill in "${!wrapper_needles[@]}"; do
    path="$pack/skills/$skill/SKILL.md"
    require_contains "$path" "${wrapper_needles[$skill]}"
    if [[ -n "${wrapper_templates[$skill]:-}" ]]; then
      require_contains "$path" "${wrapper_templates[$skill]}"
    fi
  done
done

require_contains "AGENTS.md" "output-quality.md"
require_contains "CLAUDE.md" "output-quality.md"
require_contains ".cursor/rules/sdlc-common.mdc" "output-quality.md"
require_contains ".claude/rules/sdlc-common.md" "output-quality.md"
require_contains "process/VERSION" "1.3.0"

if [[ "$failures" -gt 0 ]]; then
  echo "$failures check(s) failed" >&2
  exit 1
fi

echo "kit consistency ok"
