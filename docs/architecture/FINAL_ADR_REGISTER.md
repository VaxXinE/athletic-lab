# Consolidated architecture decision register — Phase VIII
DC-001–008 approved product baseline. ARD direction decisions separate from technical ADR/clarification namespaces. All ARD-001–008 explicitly approved on 2026-12-01; ARD-008 conditional design sign-off recorded. No dependencies selected or verification run.
| Gate | Direction | Status | Detailed register |
|---|---|---|---|
| ARD-001 | Modular Flutter-first Architecture | Approved direction | [ADR-001–012](ARCHITECTURE_DECISIONS.md) |
| ARD-002 | Deterministic Safety-First Domain Architecture | Approved direction | [DD-01–10](DOMAIN_DECISION_REGISTER.md) |
| ARD-003 | Revision-Based Relational Persistence | Approved direction | [PD-01–12](PERSISTENCE_DECISION_REGISTER.md) |
| ARD-004 | Balanced Native Protection | Approved direction | [SD-01–12](NATIVE_SECURITY_DECISIONS.md) |
| ARD-005 | Scoped Reactive State & Guarded Application Orchestration | Approved direction | [AD-01–12](APPLICATION_DECISION_REGISTER.md) |
| ARD-006 | Versioned Offline Knowledge & Deterministic Analytics | Approved direction | [CA-01–12](CONTENT_ANALYTICS_DECISIONS.md) |
| ARD-007 | Evidence-Gated Quality & Secure Release Architecture | Approved direction | [RA-01–12](RELEASE_ARCHITECTURE_DECISIONS.md) |
| ARD-008 | Conditional Design Sign-off & Staged Feasibility Gate | Approved direction | [Exit](ARCHITECTURE_EXIT_CRITERIA.md) |
| Technical ADR | Current status | Freeze dependency |
|---|---|---|
| ADR-001 local topology | accepted | no backend/network |
| ADR-002 Flutter-first | direction accepted | TF01/02/03 |
| ADR-003 feature-first modules | accepted direction | exact imports/contracts WP04 |
| ADR-004 pure deterministic engine | direction accepted | TF07 |
| ADR-005 relational adapter | direction accepted | TF03/06 |
| ADR-006 encryption provider | OPEN | TF03, not ARD-006 |
| ADR-007 state/navigation | direction accepted | TF10 |
| ADR-008 typed native adapters | direction accepted | TF04/05 |
| ADR-009 single writer | direction accepted | TF03/05/06 |
| ADR-010 logical backup | direction accepted | TF08/09 |
| ADR-011 local redacted diagnostics | product constraint binding; technical retention/implementation open | TF04/06 |
| ADR-012 independent versioning and verification | product constraint binding; exact registry/evidence open | TF06/08/19 |
All DD/PD/SD/AD/CA/RA rows remain technical proposals subject to review even when parent approved. No inferred approval of numerical defaults, schema/wire, provider, exact MASTG revision, CI, signing or distribution. Supersession history in original registers; Phase VIII master current status. Alternatives ARD-008: unconditional implementation approval rejected as premature; conditional design exit with separate feasibility gate recommended; defer design sign-off if owner requests further revisions. 

Owner chose conditional sign-off, not immediate implementation. [Execution authorization](../feasibility/EXECUTION_AUTHORIZATION_REGISTER.md).
