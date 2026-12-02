# UX08 — Developer handoff and provisional design exit
2026-12-02; approved UX07 baseline d70f551495b49841b3c3fb4a7b91ff817089013b; approved Master PRD v0.8 / Master System Architecture v1.0 / ARD-008 conditional baseline retained. This packet is a design input, not implementation authorization or freeze. UX01–UX08 delivered, UX08 owner review pending. No new requirement or route IDs. [UX06 trace](UX06_TRACEABILITY_AND_REVIEW.md), [UX05 tokens](UX05_DESIGN_TOKENS.json), [UX03 state acceptance](UX03_STATE_ACCESSIBILITY_AND_ACCEPTANCE.md), [UX08 audit](UX08_USABILITY_ACCESSIBILITY_AUDIT.md), [Master architecture](../architecture/MASTER_SYSTEM_ARCHITECTURE.md), [TF register](../architecture/TECHNICAL_FREEZE_REGISTER.md), [verification](../qa/MASTER_VERIFICATION_PLAN.md).
## Feature module handoff
Primary mapping for design implementation planning, not sole ownership or API contract. Cross-module actions stay coordinated via application use cases.
| Existing module | UX context mapping | Responsibility boundary |
|---|---|---|
| M01 | setup-profile, readiness, measurements | Facts/readiness/manual observations |
| M02 | setup-gear, equipment | Verified inventory/solver constraints |
| M03 | catalog, guide | Reviewed offline exact content |
| M04 | setup-plan, program, plan-detail, cycle-review, plan-edit | Approved targets, schedule and plan revision |
| M05 | train, active, set-entry, rest, session-actions, summary | Session/actual/draft/timer ownership |
| M06 | sport-schedule, sport-log | Sport/recovery/exposure facts |
| M07 | decision-review, goals | Pure evaluation, approval and revalidation; no direct store |
| M08 | progress, metric-detail, history, history-detail, correct-actual | Read-only comparable projections; correction through guarded command |
| M09 | backup, export, import, restore-preview, data-management, deletion-preview, reset-confirm, maintenance, recovery | Serialized protected data lifecycle, receipt and generation; safe recovery |
| M10 | locked, security, key-rotation | Native authorization/key ports and scoped proof |
| M11 | boot, public-help, home, profile, preferences, help-credits | Root navigation/bootstrap/preferences/help; no UI authorization |
All 45 unique IA contexts mapped; 21 UX03 journeys and 51 UC (UC51 deferred) inherited, 17 Must and 8 included slices unchanged; four deferred slices remain inactive. Context count is not a route count. Home and onboarding are coordinated across module boundaries. Exact component/scope/UC trace remains UX05/UX06 authority, not changed.
## Presentation-to-application contract
- Flutter-first feature modular monolith, scoped immutable VM and explicit events as approved design direction. Riverpod/go_router remain candidate only, TF02/10 unresolved. UI sends intents, never writes DB, decides authorization, implements training rules or assumes commits. Service owns atomic write/receipt; query has generation/deletion epoch/revision/session token/request sequence. Router guard is not authorization.
- Safe root: derived lifecycle/protection/auth/store/maintenance/onboarding precedence from APPLICATION_STATE_ARCHITECTURE. Conceal before private render, destroy private stacks/subscriptions and revoke proof. Native shield/picker/auth only through OS ports. No password field in normal UI. Mock JS lock/proof is not a reusable security mechanism.
- Workout: single active/paused session, target/previous/draft/effective actual separate, one intent and receipt; show busy/rejected/uncertain/committed distinctly. No blind retry, same-intent reconcile after authorization. Canonical integer g/s/mm/count; exact per-mode registry still TF06/07/11. Stop physical activity always possible even on save failure. Timer monotonic semantics and durable recovery contract open; browser Date.now and simulated stopwatch must not be copied.
- Recommendations: existing L0/L1/L2/L3 contract, explain evidence/scope, separate accept/apply, revalidate fresh context, deny stale. No invented algorithm or thresholds from fixtures. Analytics read-only, unknown not zero; history revision invalidates projections and affected evidence.
- Data: verified encrypted local store, approved provider still unresolved; explicit backup snapshot, written vs verified vs receipt pending, native proof before preview and distinct fresh proof before activation; replace not merge; invalidate old session and restore paused. Deletion/cleanup/recovery state controls; never fake empty installation or silently reset. Key rotation and recovery-specific intent remain held until contract evidence.
- Visual: exact approved Graphite & Volt tokens, both themes, system typography candidate, 48 logical target and 56 primary candidate, reflow and safe areas, sticky stop and localized inline validation. Static artboard glyphs/placeholders not production assets. Use native accessibility semantics and test actual rendered results. No remote assets/telemetry/network or real user data in repo.
## Suggested implementation order (planning only)
| Sequence | Deliverable after applicable gate closure and explicit authorization | Dependencies / verification |
|---|---|---|
| A | Freeze evidence and first-slice decision re-entry | TF01–20 applicable, R17, EB/EC/DD, independent evidence; H0–H2 currently deferred, no passed claim |
| B | Protected shell + native/store contracts | TF02–06/08–10; typed roots and lifecycle, auth/crypto/provider evidence before private UI |
| C | Profile, equipment, reviewed catalog, plan | TF06/07/11/12; approved domain/content and validated input, no unsafe defaults |
| D | Workout and receipt-aware state | TF06/07/10; single session, draft, actual, interrupt, stop and timers; existing AST/FE/PB |
| E | Sport, recommendations, analytics | TF07/11–14; independent metric/domain oracles, compare only valid context |
| F | Data lifecycle and protected settings | TF03–09; native failure/fault tests, verification, restore/delete/key handling |
| G | Integration QA, accessibility, release readiness | TF14–20; actual 950 planned checks tracked per original plan, independent review and release authorization |
No sequence implies immediate work permission. Affected contracts may freeze only after evidence per original gate rules; no global freeze or feature expansion.
## Design exit / unresolved gates
UX08 desk audit and prototype patch delivered, owner review pending. H0–H2 DEFERRED BY OWNER, H0 NOT ADMITTED, H1/H2 NOT AUTHORIZED/NOT RUN; EG01/02 NOT PASSED, EG03 NOT READY, both encrypted providers HOLD; all 20 TF,14 EB,10 DD,6 EC,R17 OPEN; 950 planned product checks, 0 executed. No independent native, crypto, semantic, qualified content, usability, device or full accessibility proof. No installation, acquisition, CI, signing, production implementation, spend or technical freeze. Recommended next: owner review of revised prototype and provisional UI/UX design sign-off; separately authorize evidence/implementation entry decision, not automatically begin production. 


2026-12-02: [UX08 and full provisional design baseline owner approval](UX08_OWNER_APPROVAL_AND_DESIGN_SIGNOFF.md) recorded. Development entry planning authorized; independent evidence and all technical gates remain open.
