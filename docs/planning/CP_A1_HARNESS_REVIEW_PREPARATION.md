# CP-A1 — Harness paper consistency review
2026-12-02; 64042c982d3de3c947fb9bbf6c216ae538838d1c. Self-review preparation, NOT independent QA or approval. Source DEV06.2A WP01–07, ARQ-062/075/092. No executable work or provider refresh.
| Finding | Severity for trial | Required resolution |
|---|---|---|
| HCI1 digest vectors symbolic, not independent expected hashes | blocking | independent calculation and exact byte/digest verification before trial |
| h_intent race loser retains pending command after shared draft consumed | blocking | explicitly distinguish pending-but-stale from retryable; require current authorized scope + matching draft and revisions + authoritative absence before retry; no automatic restage |
| O10–15 preflight tests do not prove transaction constraints | blocking | separately seed staged valid intents, mutate context at deterministic boundary, verify in-transaction revalidation and all-or-none tuple |
| h_actual current flag and h_set pointer cyclic FK | blocking | exact disposable schema, deferred FK/unique partial index and semantic exact-one check; test failed commit rollback |
| h_projection source_rev and staged operation revision ownership | open | fixture-only counters, do not freeze production revision design |
| F03 arbitrary WAL corruption not necessarily unrecoverable | blocking | provider-specific committed required page/expected recovery oracle; distinguish verified rollback from accepted corruption |
| A4 fixture externally seeded; finish not tested | scope limit | do not infer finish transaction or timer policy |
| T1 caps/allowlist, config, graph, lab, reviewer identity unset | blocking | future scoped authority after actual approved evidence; no acquisition now |
Independent reviewer checklist: compare WP01 tuple fields and FKs, WP02 baseline/delta and negative fixtures, WP03 exact bytes/digest and replay identity, WP04 actual supported provider settings, WP05 fault instrumentation, WP06 provenance and advisory disposition, WP07 exact limits/custody and permissions. Reviewer must be independent of implementation and oracle generation; none assigned. No additional gate IDs; all existing gates unchanged. No H0–H2 repeat. CP-A2 remains paper only and pending.
