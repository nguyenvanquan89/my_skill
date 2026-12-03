# Refactor: <change-id>

Implement evidence: <path to filled implement template>

Behavior stays the same. Do not add acceptance criteria here.

## Intent

What structure improved (names, extraction, nesting, duplication) and which AC behavior is unchanged.

## Safety net

| Check | Command | Result |
| --- | --- | --- |
| tests | | still green |
| lint / format | | still green |

## Limits after refactor

| Function or unit | Complexity (≤ 12) | Max nesting (≤ 2) | Query inside a loop? |
| --- | --- | --- | --- |
| | | | no |

## Preserved posture

- Public signatures changed: no, or the design delta is recorded at <path>
- Injection / encoding posture: unchanged
- Package placement after moves: <paths>
- Error handling and resource cleanup: still on success and failure paths

## Notes

Dead code removed, or `N/A: <reason>`.
