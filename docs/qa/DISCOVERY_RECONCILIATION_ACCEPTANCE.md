# Discovery reconciliation acceptance — v0.8

28 additional planned cases; none executed. Preserve all 361 previous scenarios (some overlap is intentional). AT cases clarify legacy grouped requirements and cross-domain boundaries; they do not certify coverage of every old individual ID or professional review. Use synthetic data, capture version/device/actual result/evidence and reviewer.

| ID | Scenario | Expected | Trace |
|---|---|---|---|
| AT-001 | Profile optional fields absent and later edited | Unknown limitation never becomes no limitation; edit invalidates affected proposals; no account or personal upload | FR-001–010 |
| AT-002 | Switch display kg/lb if enabled; edit goal/schedule | Canonical grams/history unchanged; optional display prefs documented; goal/calendar L2 | FR-001–010 |
| AT-003 | Exact handle/collar/plate mass and shared allocation, remove gear | All feasible symmetric loads enumerated only within verified ratings; stale targets held | FR-011–018 |
| AT-004 | Reschedule, shorten time budget, decline substitution, repeat phase | No auto stacking or unsafe compression; approval for persistent plan change | FR-019–030 |
| AT-005 | Complete mixed-mode workout with warmup, optional cooldown, skip/add and summary | Each mode fields correct; actuals separate; optional cooldown can skip; add target requires policy approval | FR-031–050 |
| AT-006 | Previous set prefill then change/cancel, correct historic set | Draft never actual until confirmation; no double counts or target mutation | FR-031–050 |
| AT-007 | Board colors, support height and separate variant history | No isolation claim or body-mass tonnage; safe alternative only, new baseline | FR-051–059 |
| AT-008 | Sport logged with unknown contacts, important match moved, optional measurement declined | No invented exposure; stale escalation held; sport remains usable without measurement | FR-060–071; GOV-013–018 |
| AT-009 | Filter analytics by variant, week, side and direct/indirect; optional report omitted | No mixed-unit totals or duplicated parents; optional omissions explicit | FR-072–085 |
| AT-010 | Adjust/pause/skip timer; disable workout reminders | Rest state reconstructs; backup reminder status still in app; notifications optional | FR-086–095 |
| AT-011 | First-time owner performs onboarding and starts today's workout | After onboarding <=3 interactions to start; readiness safety not bypassed | UX-001–014 |
| AT-012 | Large text/screen reader, errors, empty views and non-color status | Core logging, safety stop, approval and backup usable; Indonesian text and accessible guide | UX-001–014 |
| AT-013 | Fresh installed signed app with network denied and then enabled | Core onboarding, guide, engine, history, backup/restore all local; no attributed outbound traffic | OFF-001–012 |
| AT-014 | Reopen after interrupted confirm, edit after revision conflict | One committed set, correct revision and stable historical target | DATA-001–015 |
| AT-015 | Verify backup preview before restore with lock on/off | Fresh native auth before private preview; separate activation step-up and confirmation; invalid files no changes | BK-001–014; SP-014 |
| AT-016 | No device credential and encrypted DB unavailable; then configure credential | No plaintext fallback or fake auth; recovery retained, step-up enrollment required | SEC-001–018; SP-008 |
| AT-017 | Measure release cold start, UI/save/engine p95, analytics, frames and media/download size | Report individual metrics, workload/device and limits; no weaker durability for speed | NFR-001–018 |
| AT-018 | Inspect modular dependency boundaries, engine line and safety branch coverage, offline history stress | Maintainability evidence, >=90% engine line and all safety boundary tests; 100k sets workload | NFR-001–018 |
| AT-019 | D1 positive minor rep attempt, D2 valid +1 and then fresh restriction | D1 hold; eligible D2 +1 within approved range; safety holds and reason codes win | TIG-001–012; GOV-001–006; TD-012 |
| AT-020 | Proposal generated, accepted then stale context; decline repeated and apply once | Acceptance distinct from application; revalidation and event version; no repeated unchanged prompts | GOV-007–012 |
| AT-021 | Batch approvals across exercises exceed +2 weekly sets, conflicting sport context | Aggregate cap and stricter constraints win; no partial automatic approval | GOV-019–024; TD-014 |
| AT-022 | Import authenticated data carrying self-modifying policy and old approval; edit actual | No executable policy import; old approval revalidated; actual revision independent | GOV-025–028; SP-029 |
| AT-023 | Reviewed seed manifest resolved to catalog IDs/versions, including warmup and regressions | All prescribed variants reviewed with rights; jogging/unmapped variant not auto-prescribed; use reviewed walk alternative | KB-019; TD-032; PS-013 |
| AT-024 | Compare timer/session planned work slots with actual hypertrophy sets | Core timed/carry/conditioning counted only in appropriate buckets; no forced 43 direct sets | TD-008; TD-016 |
| AT-025 | Erase selected health note when rollback contains copy; no secure credential during reset | Deletion precedence with explicit recovery choice; no silent key deletion; unknown safety | DL-014; DL-016; SP-036 |
| AT-026 | Sensitive backup preview/export step-up expired or backgrounded; file provider readback unavailable | Private preview concealed, reauth required, unverified write no success receipt | SP-014; DL-026 |
| AT-027 | Review old evidence citation and proposed numerical thresholds | No unsupported individual claim; source ID and scope trace; changes require explicit approval | TD-028; KB-011 |
| AT-028 | Check release readiness report with open content/device/security gates | Discovery approval not release/architecture execution authorization; no claim tests passed | PS-012; PS-027 |
