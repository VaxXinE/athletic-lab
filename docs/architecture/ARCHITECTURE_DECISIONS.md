# Architecture decision register — Phase I
Separate ADR namespace from DC product approvals. Earlier provisional ADR numbers are historical; do not remap their meanings. ARD-001 B approved 2026-12-01; direction only, dependency/provider feasibility open. Owner approval of foundation direction can accept architecture style but cannot freeze untested dependencies or validate release.
| ID | Topic | Recommended direction | Alternatives | Tradeoff / consequence | Status |
|---|---|---|---|---|---|
| ADR-001 | Deployment topology | Single local modular monolith, one app per platform | Distributed services, local HTTP server, microservices | No operational server or IPC overhead for domain; one process security boundary; keep modular seams | Accepted direction |
| ADR-002 | Cross-platform framework | Flutter/Dart leading candidate (3.50 family observed) | Kotlin Multiplatform/Compose, React Native, dual-native | Shared UI/domain and manageable single-maintainer cost; native crypto/file work remains | Accepted Flutter-first direction; feasibility pending |
| ADR-003 | Code organization | Feature-first, explicit domain/application/presentation/infrastructure boundaries; composition root | Layer-only folders, heavy multi-package clean architecture, unstructured MVC | Avoid boilerplate and circular imports; split packages only for measured need | Accepted direction |
| ADR-004 | Training engine | Pure deterministic policy evaluation with explicit context/version | LLM, embedded ML, UI callbacks | Reproducible safety decisions, explainable traces; no autonomous policy changes | Accepted domain design direction (ARD-002); DD refinements remain under review |
| ADR-005 | Persistence | Drift relational adapter + sqlite3 3.x native encrypted executor candidate | Plain SQLite, object store, custom native repository | SQL constraints/transactions and migration; encryption provider not frozen | Accepted relational direction (ARD-003); schema/provider open |
| ADR-006 | Encryption provider | Compare SQLCipher hook and SQLite3MultipleCiphers; SQLCipher remains security baseline candidate | Legacy sqlcipher_flutter_libs, plaintext fallback | Drift recommends sqlite3mc; upstream sqlite3 supports SQLCipher builds; exact integration/provenance must prove on both platforms | Open |
| ADR-007 | State and navigation | MVVM-like view models with explicit commands; Riverpod and go_router candidates | ChangeNotifier + manual DI, Bloc, Navigator | Scoped reactive state and routing; package selection Phase V, no business rules in providers | Accepted scoped reactive state direction (ARD-005); Riverpod/go_router candidates, feasibility pending |
| ADR-008 | Native platform boundary | Typed narrow adapters; native Kotlin/Swift where required | Generic plugin-only, separate full native apps | OS auth, export, key protection and file exclusion need native capabilities; no generic callback as sole auth | Accepted typed adapter direction |
| ADR-009 | Concurrency | Single store owner/serialized write commands; bounded background workers | Multiple independent writers, background polling | Atomic set commits and maintenance; worker lifecycle and cancellation tested later | Accepted direction (ARD-003); feasibility pending |
| ADR-010 | Backup boundary | Versioned logical snapshot independent of DB provider; native picker/export port | Raw DB copy, auto sync, merge | Portable encrypted file, authenticated validation and atomic generation switch; wire format Phase IV | Accepted logical backup direction (ARD-004); wire freeze pending |
| ADR-011 | Observability | Redacted bounded local diagnostics only | Remote analytics, crash SDK | No runtime outbound data; useful local error codes and redacted reports | Proposed |
| ADR-012 | Versioning and verification | Independent domain/catalog/schema/backup versions; contract/fixture-driven design | App-version-only, unrestricted schema change | History survives updates; trace and review before changes | Proposed |

For each later ADR record context, constraints, exact version/source/license, alternatives, decision, consequences, security and migration impact, test evidence, owner/reviewer/date, supersession link. ADR-006 remains open until both native providers and integration reviewed. Revisit ADR-002 if native feasibility fails, never weaken encryption. ADR-007 state/navigation evaluated Phase V. Architecture direction gate ARD-001 B approved: modular local Flutter-first with pure deterministic domain and native adapters; alternatives dual-native or KMP if blocking feasibility evidence. No implementation approval.

Phase II: [domain decisions](DOMAIN_DECISION_REGISTER.md), ARD-002 approved 2026-12-01. Phase III: [persistence decisions](PERSISTENCE_DECISION_REGISTER.md), ARD-003 approved 2026-12-01; schema/provider remain open. No implementation approval.

Phase IV: [native security decisions](NATIVE_SECURITY_DECISIONS.md), ARD-004 approved 2026-12-01; ARD-003 explicitly approved in same owner instruction. Physical schema, dependencies, crypto protocol and native feasibility remain open. No implementation/spike or dependency freeze.

Phase V: [application decisions](APPLICATION_DECISION_REGISTER.md), ARD-005 approved 2026-12-01; state/navigation dependencies, lifecycle contracts and schema refinements subject to review; Riverpod/go_router not pinned. No implementation.

Phase VI: [content/analytics decisions](CONTENT_ANALYTICS_DECISIONS.md), ARD-006 approved 2026-12-01; exercise review, taxonomy, manifest, media rights, math, schema and budgets subject to review. Distinct from ADR-006 encryption provider, which remains open. No implementation/spike.

Phase VII: [release architecture decisions](RELEASE_ARCHITECTURE_DECISIONS.md), ARD-007 approved 2026-12-01; technical details remain subject to review. No CI/build/spike or implementation authorization.

Phase VIII: [consolidated register](FINAL_ADR_REGISTER.md), ARD-008 proposed conditional design sign-off; no executable permission.
