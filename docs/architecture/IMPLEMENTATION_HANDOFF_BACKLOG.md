# Dependency-ordered engineering backlog and Definition of Done
Planning only. No ticket creation, code, CI, UI implementation or assignment to actual people. Must F01–17 preserved; Should explicit defer or schedule, Could separately authorized. Proposed sequence after design approval and separate execution permissions. Each package includes acceptance references and hard prerequisites.
| ID | Work package | Depends on | Scope / exit evidence |
|---|---|---|---|
| WP00 | Final design review and permission | ARD-008 approved; technical review remains | owner approved design; R17 semantic review and freeze plan remain; no code |
| WP01 | Private feasibility planning | WP00 | FV01 and authorized FV02–08 scope, actual devices, budget and reviewer |
| WP02 | Synthetic feasibility + technical freeze | WP01, separate permission | TF applicable FZ resolved, pinned stack/wire/contract evidence; no real data |
| WP03 | UI/UX design (not implementation) | WP00, platform/safety constraints | IA, wireframes/design system, error/recovery/accessibility, user review F12 |
| WP04 | Repo and build foundation | WP02, explicit implementation/admin permissions | owner-approved controls, reviewed toolchain, module seams, no credentials |
| WP05 | Shared value/domain foundations | WP04 | IDs/time/unknown/mode, pure decisions, DF/property fixtures, no unsafe default |
| WP06 | Native crypto + persistence foundation | WP02/04/05 | F13/F16/F17, provider, migrations, receipt, barriers, SAT/DBT |
| WP07 | Backup interoperability/recovery core | WP06 | F14, CV-009, strict payload/staging/replace, FI and cross-platform roundtrip; early critical path |
| WP08 | Reviewed catalog/content pipeline | WP02/05, rights/reviewer | F03/F06/F15, exact reviewed manifest/seed/media; ≥60 before real guidance |
| WP09 | App shell/onboarding/equipment | WP03/05/06/08 | F01/F02/F12, lock/lifecycle, solver, scoped state |
| WP10 | Program & workout logger/timer | WP05/06/08/09 | F04–07, actual/partial/correction/draft/receipt and routine UX |
| WP11 | Adaptive engine/volleyball | WP05/08/10 | F08–10, safety authority, workload budget, no calendar unlock |
| WP12 | Analytics/history | WP06/08/10/11 | F11, 29 metric contracts, corrections, deletion, projection math |
| WP13 | Data management/backup UX/privacy | WP03/07/09/12 | F14–16, native picker, export reminders, deletion/reset and recovery help |
| WP14 | Optional features | relevant core + owner decision | F18–23 approved or explicitly deferred; no effect on Must |
| WP15 | Synthetic integrated QA | WP04–13 | J01–12, all applicable safety/DB/security/UX/content tests and PB on both platforms |
| WP16 | Protected personal pilot readiness | WP15, separate owner approval | applicable safety/privacy/durability/content review complete, independent security/professional reviewer, no open high/critical exploitable |
| WP17 | Signed RC and personal release | WP15/16, explicit signing/release permission | G01–10, actual device matrix, provenance/SBOM/rights/renewal, exact digest, owner promotion |
| WP18 | Maintenance and sunset | WP17 | manual authentic update, migration/regression, incident, renewal, data access |
WP03/08 preparation may run in parallel once separately authorized, no real personal content in public source. Android-first verification is sequencing only, not stable parity waiver. No estimates beyond Discovery until feasibility; labor/cost and device access TBD.
## Definition of Done
For every implementation change: linked ARQ/product/rule/ADR and oracle; exact acceptance behavior and priority; reviewed module ownership and secure data classification; maintainable idiomatic code and typed validation; no secrets or unreviewed dependency; unit/contract/integration/regression tests appropriate to risk executed with evidence; safety negative and boundary cases, privacy, accessibility/error states, migration compatibility and performance impact reviewed; docs/trace updated and residual risks explicitly recorded. No passing claim for unrun test. If change affects signed artifact/catalog/policy/schema, invalidate relevant evidence and re-review.
Feature complete: all applicable Must or enabled Should oracles pass on appropriate platforms; no silent fallback or scope removal; known optional deferrals documented; review independent where required. Protected pilot requires actual mandatory data/security/safety/content readiness. Stable release requires G01–10, no unresolved critical/high exploitable or safety risk, physical parity, actual signed digest and owner promotion. Design DoD separate: documented review, structural checks, no code or test execution, open technical gates explicit. 

Readiness planning only: WP00 design approval recorded, WP01 capability/source review awaits explicit authorization; WP02–18 not started. No implementation permission.


2026-12-02: [Development backlog overlay](../planning/DEVELOPMENT_IMPLEMENTATION_BACKLOG.md) maps WP00–18 to [proposed vertical slices](../planning/DEVELOPMENT_VERTICAL_SLICES.md). WP03 provisional design approved; WP00 design direction approved but technical review open; WP01 deferred/partial, WP02+ executable work blocked. Original prerequisites authoritative; no new implementation permission or freeze.
