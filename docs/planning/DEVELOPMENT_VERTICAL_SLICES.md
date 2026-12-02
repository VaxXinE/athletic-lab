# Vertical slices and integration seams v1.0
2026-12-02; pinned owner-approved sign-off 11ed96f7fc7f1ba8010ad0bd2e81a2284349d128. Planning only; proposal labels are scheduling identifiers, not new product requirements, test cases or routes. Source authority: Master PRD v0.8, Master System Architecture v1.0 / ARD-008, TF12 owner scope, approved UX01–08. H0–H2 DEFERRED BY OWNER / H0 NOT ADMITTED / H1,H2 NOT AUTHORIZED, NOT RUN. EG01/02 NOT PASSED; EG03 NOT READY; both encrypted providers HOLD. 20 TF,14 EB,10 DD,6 EC,R17 OPEN. 950 planned product checks, zero executed. No production implementation, scaffolding, acquisition, installation, host remediation, feasibility experiment, CI/build/signing, spend or technical freeze authorized. No actual private data. Zero incremental cash budget for this planning task only; future labor, review, devices and distribution feasibility unconfirmed.

VS identifiers are new planning labels only; preserve original WP, requirements and tests. Each future vertical slice joins UI, VM, application commands/queries, pure domain and infrastructure ports only after applicable gates. Enablers explicitly labeled; no claim every item is independently releasable. Existing WP dependencies authoritative: partial activities do not enter dependent WP early. VS04 catalog content work can follow VS01 while VS02/03 proceed only after independent authorization; private catalog UI depends on VS02 and full shell integration. VS09 and VS10 both required before integrated QA; no optional selection waiver. 
| Slice | Type | Prerequisite slices | Existing WP | Scope links |
|---|---|---|---|---|
| VS00 — Design and evidence entry | Planning / gate, not a runnable slice | None (documentary only) | WP00, WP01, WP02, WP03 | Cross-cutting |
| VS01 — Repository and typed foundations | Enabler | VS00 | WP04, WP05 | F17 |
| VS02 — Protected store and safe app root | Enabler + safe-root journey | VS01 | WP06, WP09 | F12, F13, F16, F17 |
| VS03 — Portable backup and recovery core | Enabler; early interoperability critical path | VS02 | WP07 | F13, F14, F16 |
| VS04 — Reviewed exercise library and gear rules | Vertical capability + content enabler | VS01 | WP08 | F02, F03, F06, F15 |
| VS05 — Onboard, prepare and plan | Vertical journey | VS02, VS04 | WP09, WP10 | F01, F02, F04, F12 |
| VS06 — Start, log, stop and resume workout | Vertical journey | VS05 | WP10 | F05, F06, F07, F12, F13 |
| VS07 — Adaptive decisions, sport and recovery | Vertical journey | VS06 | WP11 | F08, F09, F10 |
| VS08 — Comparable progress and correction | Vertical journey | VS06, VS07 | WP12 | F11, F13 |
| VS09 — Approved optional training and progress slices | Vertical extensions, included scope not discretionary removal | VS06, VS07, VS08 | WP14 | F18a, F18b, F19, F20a, F20b, F21a, F23a, F23b |
| VS10 — Protected data management and backup UX | Vertical journey | VS03, VS05, VS08 | WP13 | F13, F14, F15, F16 |
| VS11 — Integrated synthetic alpha | Integration milestone | VS09, VS10 | WP15 | F12, F17 |
| VS12 — Protected pilot and signed personal release | Promotion gates, not current permission | VS11 | WP16, WP17 | F17 |
| VS13 — Maintenance and sunset | Operational lifecycle | VS12 | WP18 | F15, F17 |
## VS00 — Design and evidence entry
**Current status:** Planning delivered; executable entry BLOCKED.
**Prerequisite:** Original design/entry authority; TF01–20 applicable FZ; TF19/R17; independent evidence; original EG entry. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Retain owner-approved UX/architecture, reconcile scope and evidence. Preserve H0–H2 deferral; no diagnostics now. Prepare exact authorization/entry decision only when owner requests.
**Contexts:** Cross-cutting / enabler; no new context.
**Future acceptance / exit:** Current documentary sign-off recorded; executable exit remains blocked until original entry/freeze rules and separate authority are met.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS01 — Repository and typed foundations
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS00; TF01/02/06/07/10/15/19; applicable FZ. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Admitted toolchain and reviewed repository safeguards; typed value objects, time, units, unknown/N/A, identity, operation and revision vocabulary; pure domain boundaries; test fixtures.
**Contexts:** Cross-cutting / enabler; no new context.
**Future acceptance / exit:** Explicitly approved repo/build route, dependency lock evidence, no secrets, boundary tests and deterministic fixtures; no app code before entry.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS02 — Protected store and safe app root
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS01; TF03–06/08–10/16; applicable FZ. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Co-design key/native proof and encrypted generation, migration and transaction receipts; safe root only, actual app lock optional, mandatory sensitive step-up. WP09 safe-root portion only; full shell waits VS04/05.
**Contexts:** boot, locked, recovery, maintenance, security, public-help.
**Future acceptance / exit:** Provider and native evidence, atomic receipt/fault/migration tests; root never constructs private data before authorization; no automatic reset; generic maintenance/recovery.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS03 — Portable backup and recovery core
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS02; TF03–09; FV05/CV-009; applicable FZ. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Bounded authenticated wire, staging, snapshot, readback/receipt, replacement and rollback/barrier; independent cross-platform oracle; protected native file ports.
**Contexts:** Cross-cutting / enabler; no new context.
**Future acceptance / exit:** Cross-platform exact roundtrip and fault cases, wrong phrase/tamper reject before activation, preserve original; verification vs receipt distinct. UI integration later VS10.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS04 — Reviewed exercise library and gear rules
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS01; TF06/07/11/17; reviewer/rights; applicable FZ/PIL. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Stable variant/version/profile mapping, exact reviewed offline content and static media/text, gear/board compatibility oracle, quarantine/retired historical guide. Read-only UI integration depends VS02 as well; no private UI before protected root.
**Contexts:** catalog, guide.
**Future acceptance / exit:** No unsafe/unreviewed prescription; provenance and exact guide identity; ≥60 qualified-reviewed including all used seed/regression variants before real guidance/release; catalog tests.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS05 — Onboard, prepare and plan
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS02, VS04; TF04/06/07/10–12; reviewed seed; applicable FZ. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Verified empty onboarding, local profile/limitations, equipment constraints, reviewed v0.3 seed and explicit initial plan, five-tab shell, ordinary eligible start entry, core reschedule/substitute. No calendar promotion.
**Contexts:** setup-profile, setup-gear, setup-plan, home, readiness, program, plan-detail, cycle-review, plan-edit, profile, equipment, preferences, help-credits.
**Future acceptance / exit:** Unknown stays unknown; no duplicate profile, no plaintext durable draft, plan preview not start, readiness guard, accessible labels and offline help. Cycle and plan changes coordinate later adaptive service; no stub approval treated complete.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS06 — Start, log, stop and resume workout
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS05; TF05/06/07/10/11; timer/draft/receipt; applicable FZ. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** One active/paused session, immutable target and explicit actual, all reviewed modes including board and warmup/cooldown, RIR/form, side partial, skip/reduce, explicit same-intent receipt reconcile, timer and interruptions.
**Contexts:** train, active, set-entry, rest, session-actions, summary.
**Future acceptance / exit:** Ordinary eligible start ≤3 observed interactions, stop independent of persistence, no duplicate actual under retry or lost response, no fabricated elapsed/side; fault and lifecycle/device cases.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS07 — Adaptive decisions, sport and recovery
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS06; TF06/07/11/12; DD/EC, qualified domain review. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** L0/L1/L2/L3, explain exact scope, explicit approval and fresh revalidation, sport time/exposure and recovery, gated landing/power capability; no forced jumps or calendar increase.
**Contexts:** decision-review, sport-schedule, sport-log, goals.
**Future acceptance / exit:** Unknown/context conflict holds escalation, stop/reduce remains, accepted ≠ applied, stale denied, caps and eligibility tested against independent deterministic/domain oracle.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS08 — Comparable progress and correction
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS06, VS07; TF06/07/11/13/14; metric and revision oracle. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Effective actual vs immutable target, mode/side/units/coverage, honest comparable history and muscle roles, correction invalidates projection and future evidence.
**Contexts:** progress, metric-detail, history, history-detail, correct-actual.
**Future acceptance / exit:** Independent metric math, no mixed units, unknown ≠ zero, no stale deleted record or projection as mutation authority; query budgets and correction/revision tests.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS09 — Approved optional training and progress slices
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS06, VS07, VS08; TF06/07/08/11/12/13; relevant core. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Observed PR, optional manual mass/jump trend, controlled future editor/muscle priorities, opt-in foreground cues, optional structured skip/tempo/ROM, comparable period reports. Reuse core contexts and ports.
**Contexts:** measurements.
**Future acceptance / exit:** All eight included slices independently traced and verified; optional user input decline does not block core, no forced max test, no background notification, no CSV/heatmap activation.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS10 — Protected data management and backup UX
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS03, VS05, VS08; TF03–09/10; FV05; native and lifecycle contracts. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Native step-up before protected preview/export and separate activation, exact scope, written-unverified and reminder, no merge, paused restore, deletion/reset/rotation and cleanup-safe status. Key rotation and standalone verify/recovery held until exact contract resolved.
**Contexts:** backup, export, import, restore-preview, key-rotation, data-management, deletion-preview, reset-confirm.
**Future acceptance / exit:** Readback/receipt, stale proof, wrong phrase, resource pressure, lost response and cleanup boundaries verified; old private views hidden, no below-floor rollback, external files remain; native device interoperability.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS11 — Integrated synthetic alpha
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS09, VS10; Applicable TF14–16/19; all relevant FZ and original integration criteria. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Integrate all Must and included slices, independent case review, actual user-flow/accessibility and device tests with synthetic data, PB budgets, redacted evidence; no real athlete data.
**Contexts:** Cross-cutting / enabler; no new context.
**Future acceptance / exit:** Applicable planned tests on appropriate platforms with evidence, full safety negatives, no scope downgrade; both-platform stable parity remains mandatory.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS12 — Protected pilot and signed personal release
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS11; Applicable PIL/REL; TF16–20; G01–10. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Separate pilot readiness and signed RC/release approvals; independent qualified content/security review, actual device/install/renewal route, supply chain and provenance, signed digest.
**Contexts:** Cross-cutting / enabler; no new context.
**Future acceptance / exit:** All applicable pilot gates before real data; G01–10 independently evidenced before stable; no unresolved high/critical exploitable or safety risks; explicit owner promotion, cost feasibility.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## VS13 — Maintenance and sunset
**Current status:** BLOCKED / NOT STARTED.
**Prerequisite:** VS12; TF17/18/20, G10. TF references are selected, not exhaustive; actual gate applicability independently reconciled.
**Scope:** Manual authentic update, migration/regression/incident recovery, support/renewal, data access and sunset plan.
**Contexts:** Cross-cutting / enabler; no new context.
**Future acceptance / exit:** Responsible maintainers and tested continuity/rollback, update and renewal evidence, no silent network or lost data.
**Evidence links:** inherited [journey/slice crosswalk](DEVELOPMENT_TRACEABILITY.md), [acceptance](DEVELOPMENT_ACCEPTANCE_CRITERIA.md), [WP backlog](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). Do not treat this prose as a new case or executed evidence. Roles and actual estimates TBD.

## Critical path (dependency reasoning, not measured schedule)
VS00 → VS01 → VS02 → VS05 → VS06 → VS07 → VS08 → VS09/VS10 → VS11 → VS12 → VS13. VS04 reviewed content joins VS05 and VS03 backup interoperability joins VS10. No numerical critical-path duration established; VS03 and VS04 can become schedule-limiting because of native evidence and independent reviewer availability. Stop rather than substituting unsafe mock or unreviewed capability. 
