# System Architecture Phase I — foundation v1.1-design (2026-12-01)

DC-008 approved by product owner; Discovery v0.8 final baseline, explicit authorization for architecture design only. No app implementation, executable spikes, dependency installs, project scaffolding, builds, accounts, signing or admin changes. ARD-001 B approved: modular Flutter-first direction; provider/versions and detailed contracts subject to feasibility. No implementation. Source baseline 8e85d0167a61004f49b4352b3e05e5b40043dd7e. See ../discovery/MASTER_PRD.md. R22 closed; other risks remain open.

## Drivers and invariants
Android/iOS stable parity, one local athlete/primary installation, Indonesian UI and reviewed offline exercise media, 17 Must feature groups, 100% local runtime, no account/server/remote telemetry/remote AI/auto sync. No cloud fallback. Pure deterministic safety-first engine under DC-001–003. At-rest encryption mandatory, lock activation optional, sensitive step-up native; portable passphrase backup independent of device key, verified replace-only restore. Durable commits, corrections and deletion, long history, privacy-safe logs. Performance targets inherited unmeasured: startup <=3s, UI p95 <200ms, save <=300ms, engine <=200ms, analytics <=1s, 60fps, download <100MB, media <=35MB, 100k sets, export <=2min/restore <=5min, >=90% engine line and all safety boundaries. No reduction of safety/crypto/durability for speed.

## System context and runtime topology
One signed native Flutter candidate application per platform, a modular monolith within the app sandbox; not a server, local HTTP API, microservice or independent deployable module. OS is a separate trust boundary; external document providers untrusted; build/download/distribution outside runtime.
```mermaid
flowchart TD
 U[Local user] --> A[Athletic Lab app]
 A --> N[Native OS services]
 A --> D[Private encrypted store]
 A --> C[Bundled reviewed content]
 A --> F[Explicit document provider]
 F --> B[User-owned encrypted backup]
 G[Reviewed source and CI] --> S[Signed artifact]
 S --> A
```

## Logical component view
```mermaid
flowchart TD
 UI[Presentation and view models] --> APP[Application commands and queries]
 APP --> AUTH[Authorization and maintenance gate]
 APP --> CORE[Pure domain modules and safety engine]
 APP --> PORT[Repository and platform ports]
 AD[Infrastructure adapters] --> PORT
 AD --> DB[Encrypted relational store]
 AD --> OS[Keystore / Keychain / native file API]
 AD --> AS[Bundled content]
 ROOT[Composition root] --> UI
 ROOT --> APP
 ROOT --> AD
```
Arrows from adapters to ports denote implementation dependency, not a runtime call direction. Application commands call port interfaces; composition root binds adapters. UI cannot call SQL, crypto or native security directly. Pure domain accepts explicit immutable values; no Flutter, DB, plugin, filesystem, clock, network, isolate or global mutable state imports. Application uses domain and ports only; adapter owns translation of external DTO to validated domain values, transaction implementation and OS errors. Presentation maps view state and typed errors, no safety or dose rules. Ports located with consuming application use case or shared contract where justified. Do not create generic repository for every entity, event bus, CQRS server, event sourcing or many packages by default.

## Proposed module ownership
| ID | Module | Owns | Feature trace | Domain-level dependencies |
|---|---|---|---|---|
| M01 | Profile & Readiness | Profile, goals, readiness inputs, restrictions | F01 | — |
| M02 | Equipment | Inventory, verified ratings, attainable load combinations | F02,F06 | — |
| M03 | Exercise Knowledge | Versioned reviewed catalog, media metadata, eligibility and variant links | F03,F06,F15 | — |
| M04 | Program | Versioned plans, schedule, cycle and prescribed targets | F04,F20 | M02,M03 |
| M05 | Workout | Session facts, drafts, sets, corrections, progress and timer semantics | F05,F06,F07 | M03,M04 |
| M06 | Sport & Recovery | Sport schedule/exposure, recovery facts; readiness facts owned by M01 | F09,F10,F19 | M01 |
| M07 | Training Intelligence | Pure safety eligibility, comparisons, recommendations, approval lifecycle | F08,F10 | — |
| M08 | Progress | Read-only projections, comparable metrics, coverage, optional measurements/PR views | F11,F18,F19,F23 | — |
| M09 | Data Protection | Backup/restore/reset/retention orchestration, maintenance state; no exercise policy ownership | F13,F14,F22 | — |
| M10 | Local Security | Session authorization, scoped step-up, key lifecycle coordination | F16,F17 | — |
| M11 | App Shell & Settings | Composition, navigation, localization, preferences, privacy/help/credits | F12,F15,F17,F21 | — |
M07 receives immutable eligibility/comparison snapshots from application orchestration; no direct repository calls or imports of other feature implementations. Shared value contracts (IDs/units/time/unknown/revision/eligibility/reason) live in a tiny kernel, no business feature dependencies. M08 query projections read through ports, never mutate source. M09 and M10 own operational orchestration, not duplicate domain rules; they depend on narrow ports, not other module internals. M11 owns preferences and shell, not private training facts. Body measurement facts owned by M01 with optional feature gate; M08 only projects. Workout timer state owned by M05; OS notifications are infrastructure. Approval events owned by M07; applied target owned by M04; application transaction joins them. No implicit cross-module write: application coordinator uses transaction-scoped ports. A single DB transaction can span modules; no distributed saga. All relationships proposed, exact fields and APIs later.

## Proposed architecture rules
AR-01 no domain dependency on UI/infrastructure; AR-02 no direct UI repository mutation; AR-03 one composition root; AR-04 acyclic explicit feature contracts; AR-05 canonical durable facts win over cache; AR-06 all sensitive commands authorize at service boundary; AR-07 safety before optimization; AR-08 stale revisions revalidate in same write transaction; AR-09 one writer/maintenance lease; AR-10 no raw database import; AR-11 no runtime network; AR-12 fail closed on provider/key mismatch; AR-13 no private data in logs, test fixtures or repo; AR-14 no new dependency without admission; AR-15 no implementation before owner-approved architecture exit. Inspect imports and module boundaries in future CI; no tooling installed now.

## Folder concept (not created)
One Flutter app with lib/app (bootstrap/composition/navigation), lib/core (small shared value types/error contracts), lib/features/<feature>/{domain,application,presentation} as needed, lib/infrastructure/{persistence,platform,backup,content,diagnostics}; android/ and ios/ native hosts, assets versioned reviewed content, test and integration_test. Simple features need not contain empty layers. If domain size or enforcement warrants separate pure Dart package, ADR review first. No scaffolding exists.

## Requirements and design verification
| ID | Requirement | Existing trace | Planned verification oracle |
|---|---|---|---|
| AF-001 | Single local modular application; no runtime external service | OFF-001–012; SP-022/023; F17 | Review component graph and later signed app traffic; no network adapter or remote dependencies |
| AF-002 | Shared pure Dart domain with platform-independent policy inputs | DC-001–003; TD-030; F08 | Run same fixtures with same explicit context on both platforms; outputs identical |
| AF-003 | Enforce dependency direction and feature ownership | NFR-001–018; PS-002 | Architecture import graph contains no prohibited edges or cycles; domain imports no Flutter/DB/OS |
| AF-004 | Composition-root injection; no service locator in domain | NFR-001–018; F12/F17 | Replace ports with fakes without framework bootstrap |
| AF-005 | View state distinct from committed facts | DL-005/006/007; F05 | Draft edit/cancel never produces actual; UI only acknowledges commit |
| AF-006 | Single authoritative writer and unit of work | DL-001/006/032; F13 | Double confirm and interruption produce one committed set with correct revision |
| AF-007 | Explicit version/revision checked command envelope | DL-004/024; SP-034; F08 | Replay stale acceptance; reject/review, never auto-apply |
| AF-008 | Safety and approval checked in service/domain boundary | DC-002; TD-030; SP-015/034 | Invoke command outside UI with unsafe target; refuse prescription while factual log allowed |
| AF-009 | Encrypted native store; provider verification in release | SP-001/004/006/008; F13/F16 | Wrong key/plain SQLite/provider mismatch fail closed; no assert-only gate |
| AF-010 | Native capability adapters with typed errors and least privilege | SP-011–020; F16 | Missing credential, denied permission, canceled picker handled without bypass |
| AF-011 | Separate device and portable key domains | SP-005/009/010; DL-019; F14 | Cross-platform logical restore succeeds without device key; wrong passphrase fails |
| AF-012 | Maintenance mode blocks concurrent mutations and preserves generations | DL-011/021/022/032; F14 | Kill during restore and concurrent set request; old/new complete recovery |
| AF-013 | Compute off UI thread where measured; bounded worker messages | DL-029; PS-017; F11 | Benchmark UI responsiveness, memory and cancellation on reference devices |
| AF-014 | Consistent snapshots and rebuildable analytics | DL-005/009/019; F11 | Correction invalidates projection; export contains one revision |
| AF-015 | Reviewed bundled data and no executable policy import | KB-010/012/015; SP-029; F03 | Draft/unknown media or variant does not enter prescription; historical read preserved |
| AF-016 | Stable canonical units, IDs, explicit unknown and local time | DL-003/004; F05 | Roundtrip gram, side, partial and timezone fixtures without coercion |
| AF-017 | Platform parity and honest capability negotiation | PS-004–009; F17 | Report actual support; no false iOS export or notification guarantee |
| AF-018 | No dependency admitted without pinned source/license/native provenance review | SP-030/039–043; F17 | Inspect exact versions, transitive lock, native binaries and source scripts before selection |
| AF-019 | Requirements refinement preserves legacy group semantics | R17; PS-001/002/027 | Each derived ID maps to a group and test oracle; no invented old individual definitions |
| AF-020 | Explicit architecture and feasibility gates before implementation | DC-008; PS-012; G01 | No source scaffold or spike without authority; unresolved risks gate later approval |
These 20 architecture constraints extend, not replace, 164 detailed product requirements. All verification planned. See ARCHITECTURE_DECISIONS.md, TECHNOLOGY_FEASIBILITY.md, COMPONENT_CONTRACTS.md and ../qa/ARCHITECTURE_FOUNDATION_ACCEPTANCE.md. Legacy refinement in REQUIREMENT_REFINEMENT_PLAN.md. Phase I exit: documented boundaries, alternatives, risk and test plan; owner approval granted via ARD-001; actual native feasibility and stack freeze later.
