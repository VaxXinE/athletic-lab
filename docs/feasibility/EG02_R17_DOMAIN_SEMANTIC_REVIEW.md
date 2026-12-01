# R17 — focused domain semantic review v0.2
2026-12-01, pinned 4557fe995ac7cc3d34cf052cbf1a8b17308f7fcf. EA-CONTRACT read-only source and QA text review; no test execution. Compared Master Atomic Traceability Matrix rows with their referenced QA table rows in DOMAIN_DETERMINISTIC_FIXTURES, DATABASE_ACCEPTANCE, NATIVE_SECURITY_ACCEPTANCE, APPLICATION_STATE_ACCEPTANCE, CONTENT_ANALYTICS_ACCEPTANCE, RELEASE_ARCHITECTURE_ACCEPTANCE, ARCHITECTURE_EXIT_ACCEPTANCE. Inventory 259 ARQ, 541 oracle references, 541 distinct located oracle rows, 0 missing ID and 0 wrong referenced QA file in this static inspection; not proof of complete semantic trace, independent QA approval or runtime result. 541 = 529 prior architecture +12 XAT within 950 planned checks, not new. Focused pass 51 selected ARQ: all rows in RF015–020 plus targeted persistence/domain/analytics rows. Compared their requirement and existing oracle wording and relevant TD/TIG/approved DG direction. Remaining 208 ARQ not semantically reviewed in this pass. All 164 explicit product requirements,116 rules,20 RF groups still require exhaustive independent crosswalk; existing 14 supplemental links retained. Status P=partial coverage/needs exact strengthening, A=aligned for stated example only (not complete). All open for independent QA.
| ARQ | Existing oracle | Assessment and residual boundary |
|---|---|---|
| 009 | DF009 | P week2 no auto B; independent phase/ceiling and approved gradual transition |
| 011 | DF011 | P no makeup; stable occurrence identity, reschedule vs missed and pending close |
| 013 | DF013 | P gap/week12; separate day6/7, whole-program vs weekly exercise and deterioration |
| 014 | DF014/087 | P approved F20 editor caps/phase; priority change not forced dose, stale editor |
| 018 | DF018 | A target immutable, future invalidation; correction cannot mint evidence (074) |
| 021 | DF021 | P optional skip/tempo/ROM; required context remains Must, partial skip preserves actual |
| 036 | DF036 | P deterministic order; observed chronology vs commit revision and conflict order |
| 037 | DF037/075 | A urgent and affected hold override evidence; persistence/lock cannot block stop guidance |
| 038 | DF038 | P unknown explained; versioned reason params/scope/order/privacy registry |
| 039 | DF039/058/070/079/082 | P D2/+1 baseline; distinct 3/4 sessions, mixed rep vector, fresh new target epoch and no reuse |
| 040 | DF040/059/060/061/077 | P approved load gate; exact ceiling and all required channels, explicit lower rep reset |
| 041 | DF041 | P native auth cannot override; direct safe O1 stop/skip with storage failure |
| 042 | DF042/083 | P batch +2; cross-program/week, split axis, atomic subset new approval |
| 043 | DF043 | P intervening restriction; missed/partial/optional neutral, chronology and 14/15-day candidate |
| 044 | DF044 | P light/heavy separate; profile version, required unknown/ROM/tempo/rest relation |
| 045 | DF045 | P gear stale; readiness same-day superseded, clock, policy, schedule, budget changes |
| 046 | DF046/085 | P decline suppression/replay; L1 internal path, deferred transition, modify terminal states |
| 047 | DF047 | P dynamic KB rating; every channel, finite capacity/tie |
| 048 | DF048 | P AU correct example; observed/estimated/unknown exposure distinct and nonauthority |
| 049 | DF049 | P insufficient week12; exact reviewed priority roster and all phase gates |
| 050 | DF050 | P group cap; per-track+1, profile/week+2, role dedup/phase/template independence |
| 051 | DF051 | P same exercise combined reject; review-level across requests (255) |
| 052 | DF052/074 | A 3 vs4 plateau Should; improvement on other relevant metric and quality |
| 053 | DF053 | P deload L2/O1; integer feasible/infeasible, safe allocation, two-session review no auto return |
| 054 | DF054 | P draft blocked; retired history readable, installed trust after restore |
| 055 | DF055 | P executable policy reject; no self-rewrite and offline no egress separately |
| 056 | DF056 | P deleted restriction unknown; correction/deletion downstream consumption/budget |
| 057 | DF057 | A draft not actual; no restored auto-confirm |
| 060 | DBT003 | P observed vs commit chronology; timezone ambiguity and correction ordering |
| 065 | DBT008/039/040/041/042 | P FK/typed/current constraints; track/session/week same ownership, exact-one and state union |
| 069 | DBT012/048 | P deletion/recovery unknown; no erased evidence retained to enforce nonreuse |
| 072 | DBT015/050/051 | P atomic effect; all affected budgets/consumption refs, cross-week no partial application |
| 073 | DBT016/052 | P restart/reduction/reopen/delete; profile/week stable across programs and axis |
| 074 | DBT017/053 | P retry/correction invalidation; corrected logical exposure cannot be reused at new epoch |
| 080 | DBT023/061 | P old accepted held; preserve supported applied consumption/axis, no replay |
| 114 | SAT021/054 | A missing ledger unknown/no headroom; deletion-aware missing scope remains hold |
| 153 | AST032/084 | A pure policy and command bypass; full typed input deterministic oracle |
| 154 | AST033/085/086 | P authority distinction; new context and same logical evidence after correction |
| 155 | AST034/087 | P modification new ID; exact reason scope/params and localized label independent |
| 156 | AST035/088 | P start/resume fresh checks; change after acceptance even same day |
| 157 | AST036/089 | P no review-screen reset; program switches, week/cross-week, phase review |
| 158 | AST037/090 | P historical correction target frozen; executable import checked also DF055 |
| 181 | CAT014/070/071/072 | A descriptive compare exact context; revised execution profile and tolerance registry |
| 183 | CAT016/076/077 | P numeric known/unknown; above_range and N/A denominators, undefined median |
| 207 | CAT040/112 | A no chart cap authority; TF12 PR/jump/measurement separate |
| 211 | RAT002/042 | P canonical permutation; explicit time, version, conflicting chronology |
| 212 | RAT003/043/044 | P safety mutation sensitivity; new gate/axis/freshness branches require independent oracles |
| 213 | RAT004/045 | P independent solver conservation/tie; actual gear ratings and exact bounds |
| 214 | RAT005/046 | P split/restart/delete/reuse; new scope/program/restore/correction/axis cases |
| 255 | XAT007 | P cross-exercise batch hold; same review separate proposals, cross-week |
| 256 | XAT008 | P D count not freshness; candidate14/15, same-day changed readiness and interruption |
## Semantic findings / proposed oracle refinements (no new counted IDs)
| Finding | Source/priority retained | Suggested acceptance refinement |
|---|---|---|
| R17-D01 | TD012 Must; ARQ039/043/044/256 | D0/1/2/3/4 distinct exposure count, observed order not correction rev; latest adverse breaks, optional neutral, required missed breaks; day14/15 candidate, future/clock ambiguity hold |
| R17-D02 | TD012/029 Must; ARQ074 | applied effect consumes logical session+track, correction/restore/new operation/new epoch does not allow reuse; new genuine observations required, deletion unknown |
| R17-D03 | TD012/013 Must; ARQ183 | min RIR across sides, above_range null, unknown not zero, N/A applicable policy, exact known median coverage; no RPE mix |
| R17-D04 | TD014 Must; ARQ042/050/051/073/255 | stable profile/week across program and review IDs; +2 then reduction/add still deny, split load then sets both directions deny, cross-week attribution and initial baseline review; deletion unknown; all-or-none |
| R17-D05 | TD017/027 Must; ARQ011/013 | stable occurrence revision/reschedule lineage, terminal missed not erased, day6/7 whole-program reference, sport/partial not reset; normal weekly exercise spacing not automatic whole-program interruption |
| R17-D06 | TD015 Must deload / Should plateau; ARQ052/053 | S0 no percent,S1 infeasible,S2->1,S3->2,S5->3,S10->6; invalid allocation no forced work, review after candidate two eligible sessions not auto restoration, return governed; plateau optional separate |
| R17-D07 | TD025/026/032 Must; ARQ009/049 | approved priority roster not removable to bypass, every required track fresh evidence, calendar/ceiling no permission, L2 exact future-only |
| R17-D08 | TD028/030 Must; ARQ036/038/046/155 | closed reason/observation state registry, stable order, structural reject vs unknown vs flagged fact, L1 internal no fake acceptance, no terminal resurrection |
These are review labels, not requirement/test IDs or executed tests. Exact candidate numerical/policy details need qualified reviewer and owner technical approval, then independent QA maps full positive/negative/boundary and mutation oracle text. 51 focused requirements reviewed for sufficiency gaps, not all 259 or all 164/116 source obligations individually certified. No change to 950 planned checks or TF19 status. R17 next: complete remaining 208 ARQ plus explicit source/rule and mixed-priority/supplemental semantic crosswalk (including all 14 supplemental links), independently review exact oracles, then implementation trace later only when authorized.
