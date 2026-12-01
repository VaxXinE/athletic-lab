# System Architecture roadmap
Design only; implementation and executable feasibility spikes not authorized. Phase I draft for approval, phase sequencing proposed.
| Phase | Scope | Exit deliverables |
|---|---|---|
| I | Foundation and technology strategy | Context/component model, proposed ADRs, feasibility plan, boundaries, AF trace |
| II | Domain and training intelligence | Atomic legacy domain requirements, value types, state machines, policy order, comparison and approval contracts, deterministic fixtures |
| III | Persistence and migration | Logical/physical schema design, transaction/idempotency, indexes, revision, deletion/migration/rollback |
| IV | Native security and backup | Threat refinement, key/auth lifecycle, exact envelope/schema and crypto vectors, platform adapter contracts |
| V | Application state/navigation | Use case contracts, view state, error/lifecycle/lock flows, routing and accessibility handoff |
| VI | Content/analytics/performance | Reviewed manifest pipeline, metrics/query design, memory/time/size measurement plan |
| VII | QA/build/release | Executable test design (not executed), OS matrix, dependency admission, CI/signing and release plan |
| VIII | Review and architecture sign-off | Reconciled ADRs, risk/requirement trace, feasibility evidence if separately authorized, owner gate before implementation |
Next decision ARD-001 proposed: approve modular Flutter-first design direction with open provider/versions, or request comparison refinement. Phase II can be authorized as documentation only; no executable spike or architecture exit implied.
