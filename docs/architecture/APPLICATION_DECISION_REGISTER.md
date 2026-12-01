# Phase V decision register
ARD-003 and ARD-004 approved 2026-12-01 with physical schema, provider, dependencies, crypto protocol and native feasibility subject to review. ARD-005 approved 2026-12-01: Scoped Reactive State & Guarded Application Orchestration, Phase V approved design baseline; AD-01–12 technical proposals, dependencies, navigation library, lifecycle contracts and schema refinements remain subject to review. No implementation.
| ID | Proposal | Review/freeze gate |
|---|---|---|
| AD-01 | MVVM immutable scoped state, use-case-only commands | module boundary design review |
| AD-02 | Riverpod leading candidate vs SDK/Bloc | package provenance/version and lifecycle feasibility |
| AD-03 | go_router nested shell candidate, five tabs | UX/back/accessibility tests; no external routes |
| AD-04 | Root coordinator orthogonal lifecycle/store/auth state | native transition and fault review |
| AD-05 | Dispose private scopes on lock/replace, no private OS restoration | lifecycle/canary verification |
| AD-06 | Stable intent + draft sequence, debounce 300–500ms candidate | physical schema review and latency/crash tests |
| AD-07 | 51 use cases, 19 view models, typed results | contract/ownership review; no unnecessary layers |
| AD-08 | Single serialized writer, bounded workers, stale token suppression | native/store feasibility |
| AD-09 | Action-bound native callbacks, no redirect side effects | platform compatibility and security review |
| AD-10 | Routine <=3 interactions, five-tab IA | actual UX usability; safety exceptions |
| AD-11 | Portable preference allowlist candidate, protected onboarding milestones | payload and schema freeze |
| AD-12 | Immediate runtime safety hold on failed observation save | domain review incl restart recovery; fresh readiness before resuming |
Open: exact Dart interfaces, schema fields for durable draft intent/sequence and onboarding milestone, native lifecycle edge cases, full nested wire schema and crypto vectors, worker limits, package pins, UX layout and accessibility tests. On restart with unsaved restriction lost due to crash, always reassess readiness before start/resume; no assumption missing observation equals normal. No release certification. Phase VI content, analytics and performance design authorized by owner; see CONTENT_ANALYTICS_DECISIONS.md. R17 not closed.
