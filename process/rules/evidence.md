# Rule: Evidence

Priority: required  
Applies to: all profiles

1. A checklist item is complete only with evidence attached or linked (command output, CI URL, review record, artifact path, screenshot, or signed note).
2. Evidence must be reproducible by another engineer/agent from the recorded command or artifact.
3. “Looks good” / “tested locally” without command, scope, and result is not evidence.
4. Waivers require owner, reason, risk, and expiry date; expired waivers reopen the gate.
5. Prefer storing stage artifacts under a consistent place agreed by the team (for example `docs/changes/<id>/` or the issue/PR body).
