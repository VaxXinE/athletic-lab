# Architecture handoff — v0.8 (brief only)
DC-008 approved and architecture design explicitly authorized 2026-12-01. See ../architecture/FOUNDATION.md; this is the historical handoff brief. No ADR selected, physical schema, API/interface design, repo scaffolding, code, spike, dependency installation, build or admin action. DC-008 and design authorization satisfied; executable feasibility spikes and implementation still require later permission. Use MASTER_PRD.md, source registers, trace matrix, rule crosswalk, risks and evidence audit as input.

| Workstream | Questions and required later deliverables |
|---|---|
| Requirements refinement | Resolve individual legacy range definitions with new derived IDs, priority, acceptance oracle and crosswalk; maintain 164 later IDs, rule trace and 389 scenarios |
| Platform feasibility | Privately confirm target phones/OS, Mac/Xcode, budget and distribution; min OS candidate Android12/iOS18; freeze supported native toolchain/ABI |
| Architecture & boundaries | Compare modular local Flutter/Dart candidate vs alternatives, domain separation, deterministic engine, storage and native services, no runtime network; decision records with tradeoffs |
| Domain contracts | Define stable variant/context, actual vs target, safety/approval/revalidation state, explicit rules and constraints, time/dose and side metrics; no clinical inference |
| Data design | Logical entities -> physical schema, migration plan, transaction/idempotency/rollback, history/deletion invariants and analytics; no destructive reset |
| Native security | SQLCipher/Drift feasibility, key lifecycle, at-rest coverage, auth cryptographic binding, OS backups/permissions, no credential edge cases, release signing and threat review |
| Portable format | Finalize exact wire/version/AAD and encoding, vetted KDF/AEAD, bounded parsing, vectors, cross-platform interoperability, measured memory caps |
| Content | Family/alias mapping, reviewed seed manifest incl all regressions/warmup, media pipeline/rights and content reviewer, evidence verification |
| UX handoff | Journey/task flow, safety prompts, accessibility, 3 interactions after onboarding, dark/light and Indonesian; candidate navigation not final |
| QA and operations | Executable test designs and devices, safety boundaries, fault injection, MASVS/MASTG pinned mapping, no traffic, release budgets, supply-chain review and support |

Candidate stack is not selected: Flutter/Dart, Drift/SQLite/SQLCipher, Riverpod/GoRouter only if justified, local SVG/WebP and platform services, deterministic domain rules. Verify versions, source, maintenance, license and transitive/native dependencies; no external code executed in discovery. Synthetic feasibility spikes need authorization, real data only after gates. Owner decision on licensing, actual hardware, iOS membership/cost and repo admin separate. Architecture exit requires reviewed ADRs, data/domain contracts, native feasibility, threat and QA plans, unresolved issues recorded and owner approval before implementation. No auto transition.
