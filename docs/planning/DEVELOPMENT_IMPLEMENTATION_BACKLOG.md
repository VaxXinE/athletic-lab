# Development implementation backlog overlay v1.0
2026-12-02; pinned owner-approved sign-off 11ed96f7fc7f1ba8010ad0bd2e81a2284349d128. Planning only; proposal labels are scheduling identifiers, not new product requirements, test cases or routes. Source authority: Master PRD v0.8, Master System Architecture v1.0 / ARD-008, TF12 owner scope, approved UX01–08. H0–H2 DEFERRED BY OWNER / H0 NOT ADMITTED / H1,H2 NOT AUTHORIZED, NOT RUN. EG01/02 NOT PASSED; EG03 NOT READY; both encrypted providers HOLD. 20 TF,14 EB,10 DD,6 EC,R17 OPEN. 950 planned product checks, zero executed. No production implementation, scaffolding, acquisition, installation, host remediation, feasibility experiment, CI/build/signing, spend or technical freeze authorized. No actual private data. Zero incremental cash budget for this planning task only; future labor, review, devices and distribution feasibility unconfirmed.

This extends, does not replace, [WP00–WP18 source](../architecture/IMPLEMENTATION_HANDOFF_BACKLOG.md). No issue creation/assignment, dates, estimates, commits of production code or actual execution. Work roles are proposed, availability unconfirmed. Status is documentary or blocked; no WP marked implemented. Source dependencies below remain hard; slice DAG refines sequencing but cannot waive them. WP09 safe-root-only subwork can be planned with WP06; actual WP09 entry still requires WP03/05/06/08. WP04/05, WP06/09 and WP10 split descriptions are planning subdivisions, not new authority or altered original WP dependencies.
| Original WP | Source work package | Source prerequisites | Source scope / exit evidence | Proposed slices | Current status |
|---|---|---|---|---|---|
| WP00 | Final design review and permission | ARD-008 approved; technical review remains | owner approved design; R17 semantic review and freeze plan remain; no code | VS00 | Design approval recorded; freeze/semantic review open |
| WP01 | Private feasibility planning | WP00 | FV01 and authorized FV02–08 scope, actual devices, budget and reviewer | VS00 | Deferred feasibility; partial desk evidence |
| WP02 | Synthetic feasibility + technical freeze | WP01, separate permission | TF applicable FZ resolved, pinned stack/wire/contract evidence; no real data | VS00 | BLOCKED: freeze not passed |
| WP03 | UI/UX design (not implementation) | WP00, platform/safety constraints | IA, wireframes/design system, error/recovery/accessibility, user review F12 | VS00 | Provisional UX delivered and owner approved; independent/device evidence pending |
| WP04 | Repo and build foundation | WP02, explicit implementation/admin permissions | owner-approved controls, reviewed toolchain, module seams, no credentials | VS01 | BLOCKED / NOT STARTED |
| WP05 | Shared value/domain foundations | WP04 | IDs/time/unknown/mode, pure decisions, DF/property fixtures, no unsafe default | VS01 | BLOCKED / NOT STARTED |
| WP06 | Native crypto + persistence foundation | WP02/04/05 | F13/F16/F17, provider, migrations, receipt, barriers, SAT/DBT | VS02 | BLOCKED / NOT STARTED |
| WP07 | Backup interoperability/recovery core | WP06 | F14, CV-009, strict payload/staging/replace, FI and cross-platform roundtrip; early critical path | VS03 | BLOCKED / NOT STARTED |
| WP08 | Reviewed catalog/content pipeline | WP02/05, rights/reviewer | F03/F06/F15, exact reviewed manifest/seed/media; ≥60 before real guidance | VS04 | BLOCKED / NOT STARTED |
| WP09 | App shell/onboarding/equipment | WP03/05/06/08 | F01/F02/F12, lock/lifecycle, solver, scoped state | VS02, VS05 | BLOCKED / NOT STARTED |
| WP10 | Program & workout logger/timer | WP05/06/08/09 | F04–07, actual/partial/correction/draft/receipt and routine UX | VS05, VS06 | BLOCKED / NOT STARTED |
| WP11 | Adaptive engine/volleyball | WP05/08/10 | F08–10, safety authority, workload budget, no calendar unlock | VS07 | BLOCKED / NOT STARTED |
| WP12 | Analytics/history | WP06/08/10/11 | F11, 29 metric contracts, corrections, deletion, projection math | VS08 | BLOCKED / NOT STARTED |
| WP13 | Data management/backup UX/privacy | WP03/07/09/12 | F14–16, native picker, export reminders, deletion/reset and recovery help | VS10 | BLOCKED / NOT STARTED |
| WP14 | Optional features | relevant core + owner decision | F18–23 approved or explicitly deferred; no effect on Must | VS09 | BLOCKED / NOT STARTED |
| WP15 | Synthetic integrated QA | WP04–13 | J01–12, all applicable safety/DB/security/UX/content tests and PB on both platforms | VS11 | BLOCKED / NOT STARTED |
| WP16 | Protected personal pilot readiness | WP15, separate owner approval | applicable safety/privacy/durability/content review complete, independent security/professional reviewer, no open high/critical exploitable | VS12 | BLOCKED / NOT STARTED |
| WP17 | Signed RC and personal release | WP15/16, explicit signing/release permission | G01–10, actual device matrix, provenance/SBOM/rights/renewal, exact digest, owner promotion | VS12 | BLOCKED / NOT STARTED |
| WP18 | Maintenance and sunset | WP17 | manual authentic update, migration/regression, incident, renewal, data access | VS13 | BLOCKED / NOT STARTED |
## Included and excluded feature work
17 Must remain release-blocking. Work allocation is primary planning coverage, not semantic proof; actual feature dependencies from source remain binding.
| Feature | Priority | Existing dependency | Existing acceptance | Slice coverage |
|---|---|---|---|---|
| F01 — Local onboarding, profile, readiness, limitations | M | - | Unknown safety stays unknown | VS05 |
| F02 — Inventory, plate/handle/collar constraints | M | F01 | No unattainable configuration | VS04, VS05 |
| F03 — Reviewed offline catalog, muscle mapping, technique, search, media | M | F02 | At least 60 reviewed variants and all seed; 79 candidates not approved | VS04 |
| F04 — 12-week seed, schedule, phase review, repeat/extend/deload | M | F01,F02,F03 | Approved v0.3 seed; no calendar-only promotion | VS05 |
| F05 — Workout log, warmup/cooldown, per-set/per-side actual, RIR/form | M | F03,F04,F13 | Actual and target distinct; skip/partial/resume | VS06 |
| F06 — Push-up board variants and regressions | M | F02,F03,F05 | Verified board capacity and grip; no color claims | VS04, VS06 |
| F07 — Rest timer, pause/resume, crash reconstruction | M | F05 | No invented elapsed time or guaranteed notification | VS06 |
| F08 — Explainable adaptive engine, approval/decline/override | M | F02,F04,F05 | No bypass of safety; deterministic candidate | VS07 |
| F09 — Recovery, volleyball role/schedule/exposure, match adjustment | M | F01,F04,F05 | Unknown exposure blocks escalation | VS07 |
| F10 — Gated landing and optional basic plyometrics | M | F03,F09,F08 | Capability required; exercise optional and eligibility gated | VS07 |
| F11 — History, comparable progress, side comparison, direct/indirect coverage | M | F05,F13 | No mixed metrics; correction handling | VS08 |
| F12 — Accessible Indonesian UX, international names, dark/light | M | F01 | Start <=3 interactions after onboarding | VS02, VS05, VS06, VS11 |
| F13 — Encrypted durable DB, migration, deletion, corrections and recovery | M | - | No destructive fallback or phantom save | VS02, VS03, VS06, VS08, VS10 |
| F14 — Encrypted portable backup, verification, replace restore, rollback, reminders | M | F13,F16 | Cross-platform roundtrip; no merge | VS03, VS10 |
| F15 — Offline privacy, credits and recovery/help | M | F03,F13 | No private support data | VS04, VS10, VS13 |
| F16 — Native key protection, optional app lock, sensitive step-up | M | F13 | Capability mandatory, activation optional; co-design with F13 | VS02, VS03, VS10 |
| F17 — Zero-network release, OS compatibility, secure supply chain | M | F13,F16 | Both platforms verified | VS01, VS02, VS11, VS12, VS13 |
| F18 — Body measures and personal records | S | F11 | Optional private input | VS09 per exact TF12 sub-scope |
| F19 — Manual vertical jump trend | S | F09,F11 | Safe optional measurement, no mandatory max test | VS09 per exact TF12 sub-scope |
| F20 — Custom program editor and muscle priorities | S | F04,F08 | Governed edits; basic schedule/substitution already M | VS09 per exact TF12 sub-scope |
| F21 — Workout/sport reminders, optional timer sound/vibration | S | F07,F09 | Backup reminders remain M | VS09 per exact TF12 sub-scope |
| F22 — CSV export | S | F11,F16 | Plaintext warning and formula neutralization | Deferred; retained references |
| F23 — Advanced reports, heatmap, tempo/ROM detail, skip reason | S | F05,F11 | No false activation precision | VS09 per exact TF12 sub-scope |
| F24 — Local animation and additional reviewed variants | C | F03 | Static fallback mandatory | No V1 activation; separate future approval for Could, excluded for Won't |
| F25 — Nutrition and optional health platform integration | C | F01,F16 | Separate future approval; no permissions in V1 | No V1 activation; separate future approval for Could, excluded for Won't |
| F26 — Advanced drills and other sports | C | F09,F10 | No default weighted/depth jumps | No V1 activation; separate future approval for Could, excluded for Won't |
| F27 — Cloud/account/ads/subscriptions/social/remote AI/telemetry/sync | W | - | Excluded, not implied future roadmap | No V1 activation; separate future approval for Could, excluded for Won't |
| F28 — Concurrent device merge, arbitrary DB import, autonomous policy learning | W | - | Excluded | No V1 activation; separate future approval for Could, excluded for Won't |
| F29 — Diagnosis/rehab, injury prediction, guaranteed outcomes, child profiles | W | - | Adult beginner nonclinical scope | No V1 activation; separate future approval for Could, excluded for Won't |
### Exact TF12 owner decision (verbatim capability boundaries)
| Existing slice | Decision | Approved capability boundary | Plan |
|---|---|---|---|
| F18a | Include | Observed personal records from comparable effective actuals; no max test/1RM | VS09; retain core dependencies |
| F18b | Include | Optional manual body mass tracking, no compulsory input or auto progression | VS09; retain core dependencies |
| F19 | Include | Optional manual vertical jump trend, same reviewed type/method/context; no forced test | VS09; retain core dependencies |
| F20a | Include | Controlled future program editor with reviewed catalog, explicit L2 and fresh validation | VS09; retain core dependencies |
| F20b | Include | Muscle priorities within approved policy, dose, recovery and equipment constraints | VS09; retain core dependencies |
| F21a | Include | Foreground timer sound and vibration opt-in, best-effort, visual timer remains | VS09; retain core dependencies |
| F23a | Include | Optional structured skip reason and tempo/ROM details; required context remains Must | VS09; retain core dependencies |
| F23b | Include | Comparable advanced period reports; core metrics retained | VS09; retain core dependencies |
| F18c | Defer | Additional body measurements; no new photos/body composition scope approved | Deferred; no implementation, original tests retained |
| F21b | Defer | OS/background workout and sport reminders; core in-app schedule/backup reminder retained | Deferred; no implementation, original tests retained |
| F22 | Defer | CSV export; encrypted portable backup and restore retained | Deferred; no implementation, original tests retained |
| F23c | Defer | Anatomical heatmap; core muscle roles and coverage remain available | Deferred; no implementation, original tests retained |
No arbitrary editor/import, nutrition/health integration, animation, remote services, background reminders, CSV, anatomical heatmap, extra body measurements or unreviewed content activated. Core scheduling/substitution, rest timer, backup reminder, recovery and muscle roles remain Must.
## Definition of Ready for future executable task
Applicable FZ decision and original EG/staged entry evidence with explicit permission; exact source/revision, owner-approved scope, reviewed contracts and typed inputs/outputs, dependency admission/provenance, safe host/runner, reviewer roles, test oracle, synthetic fixture and bounded resources, no secrets or costs, impact/rollback/stop/cleanup plan. If absent, keep blocked; no generic sign-off substitutes. Scope change or infeasibility goes back to owner.
## Definition of Done for implementation (future)
Source ARQ/UC/rule/ADR and existing case trace; reviewed ownership; idiomatic maintainable code with validation, authorization, durable transaction semantics, no new dependency without admission. Execute applicable unit/property/contract/fault/integration/widget/native regression, security, content, accessibility, migration and performance checks with exact result evidence. Independent review where required. Update docs/trace and residual risk. Any change to artifact/schema/catalog/policy invalidates affected evidence; failed/unknown required case blocks promotion. No real data until pilot gates; stable requires G01–10 and owner promotion.


2026-12-02: [Nonproduction feature completeness audit](NONPRODUCTION_FEATURE_COMPLETENESS_AUDIT.md). CP-B6/B7 initial source and F18b specimen delivered, SDK verification pending, no gate or original WP dependency closed.
