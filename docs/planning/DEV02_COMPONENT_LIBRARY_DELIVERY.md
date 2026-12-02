# DEV02 — Graphite & Volt component library (nonproduction)
2026-12-02; authorized e0a11d08727edee48f6c11e897e8c0b2d881b6c0. [Approval](DEV02_OWNER_AUTHORIZATION.md). Original DEV01 source preserved except profile gallery entry and local trial documentation. No production gate passed. H0–H2 owner-assumed/unverified/deferred, no repeat diagnostics. EG01/02 not passed, EG03 not ready, both providers HOLD, all 20 TF/14 EB/10 DD/6 EC/R17 OPEN, 950 planned product checks, zero executed.
## Coverage against exact UX05 families
18 of 26 families have an existing or new representative source specimen (2 existing, 1 extended use, 15 new specimens); eight explicitly deferred, not dropped. No family is claimed production-complete. [UX05 contract](../ux/UX05_COMPONENT_AND_STATE_SPEC.md) governs unimplemented states and behaviors.
| Family | Status | Source | Limit |
|---|---|---|---|
| Shell | Existing | AppShell | Five preview branches only; safe root/persistent resume DEV03+ |
| Top bar | Existing | AppShell / AppBar | Preview title/theme menu; contextual routing pending |
| Primary action | New specimen | LabAction | Ready/busy/unavailable; caller owns deduplication |
| Secondary action | New specimen | LabAction | Outlined; focus, unavailable reason |
| Status message | Extended use | PreviewNotice / LabStateSurface | Icon+text, generic state only |
| Input | New specimen | LabInput | Caller focus/error/controller; syntax demo only |
| Selection | New specimen | LabSelection | Nullable selection; wrapped choices |
| Section list | New specimen | LabSectionList | Small fixture list; lazy loading pending |
| Session card | New specimen | LabSessionCard | View only; guarded start/resume pending |
| Exercise focus | New specimen | LabExerciseFocus | Target/previous distinct; guide/navigation pending |
| Set entry | New specimen | LabSetEntry | Caller-supplied fields; no receipt or mode registry |
| Session overview | New specimen | LabSessionOverview | Read-only status roster; selection pending |
| Timer | New specimen | LabTimer | Known/uncertain display and callbacks, no clock/cues |
| Safety stop | New specimen | LabSafetyStop | Independent gallery stop; actual session shell pending |
| Decision delta | New specimen | LabDecisionDelta | Explicit 3 choices, stale accept disabled; no applied state |
| Metric card | New specimen | LabMetricCard | Explicit coverage/context/unknown |
| Chart/table | New specimen | LabCountChart | Count-only bounded fixture bars, unknown gap + exact values |
| History revision | Deferred | — | Revision semantics and actual history later |
| Guide panel | Deferred | — | Qualified content and exact variants later |
| Sport log | Deferred | — | Reviewed sport facts later |
| Protected action panel | Deferred | — | Native proof gate; no imitation |
| Backup receipt | Deferred | — | Durable readback/receipt evidence |
| Restore review | Deferred | — | Separate proof and replacement contract |
| Destructive review | Deferred | — | Scope/commit/cleanup gate; reversible gallery dialog is not this family |
| State surface | New specimen | LabStateSurface | 17 generic specimen states; no safe-root claim or private data |
| Help content | Deferred | — | Full offline help and content review later |
## Interaction and architecture
SDK-only, same sandbox/dev01. 6 source files + barrel (actions, fields, states, training cards, metrics, barrel; count 6 total), gallery inside profile feature, route is reviewer-only and not a new IA context. Profile → Buka component gallery; choose theme in shell first. Four categories, only synthetic inputs. Caller owns validation, lifecycle, command and persistence; no actual session, data, native proof, crypto, store, networking, credentials or receipt. No new dependency. No fake native prompt. Dialog is reversible gallery reset only. Timer is a presentation of externally supplied seconds, not countdown; unknown is not zero. Stale sample cannot accept, no apply operation. Stop simulation independently available in gallery bottom bar even busy. 17 generic presentation states not equivalent to UX05 20 full behavior contracts. Missing: actual accessibility screen reader, focus order/traversal, text scaling, device contrast, keyboard, safety stop on real workout, full error/replay/receipt, reviewed modes and history, guide/sport/protected families. No production identity or data use.
## QA
Prior DEV01 local addendum records six tests passing and analyzer clean on baseline, not rerun. Assistant environment no Flutter/Dart SDK (PATH and common local locations checked), no install. 44 limited textual assertions passed, including 36 import/export checks against known baseline/new files, exact family order, unchanged SDK manifest, preservation of profile text, shell and tests, selected prohibited patterns and 13 new test declarations. These do not prove Dart syntax/types, layout, accessibility or runtime security. New 13 widget tests authored (10 library, 3 gallery), NOT RUN. Total 19 authored sandbox tests; all 19 need regression on new revision. Tests cover action availability, stop, input, selection, timer uncertainty/known zero, stale proposal, chart gaps, state specimens both themes, cancel dialog, gallery focus/stop/back. No product test execution. Use [local trial](../../sandbox/dev01/README.md) with existing cached SDK. No cost, acquisition, CI, signing, host changes or freeze. Review source/API compatibility and run analyzer + tests before claiming runtime validation. No new test IDs in original product ledger.


2026-12-02: [Owner approval](DEV03_OWNER_AUTHORIZATION.md) recorded with SDK verification pending; DEV03 separately authorized.
