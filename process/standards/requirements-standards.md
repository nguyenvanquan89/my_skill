# Requirements Standards

Baseline for the **Specify** stage so later design/test/coding gates have unambiguous inputs.

## Must define

- Problem statement and primary actors/journeys
- Clear in-scope / out-of-scope
- Measurable acceptance criteria with verification method each
- Case classes for critical paths: normal, abnormal, edge, error flow, exception
- NFR bar: security, privacy/data class, logging/tracing/metrics, reliability, performance
- Security expectations for touched surfaces (authn/authz, untrusted inputs, sensitive outputs)
- Compatibility expectations for maintain changes
- Impact/blast-radius hypotheses for maintain/hotfix

## Quality bar

- AC are testable without guessing
- Ambiguities become owned open questions—not silent assumptions
- UI changes state design-system / accessibility expectations when known
- High-volume or list/search flows state scale assumptions (so design can forbid N+1)
