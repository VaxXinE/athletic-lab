# Athletic Lab

Personal Adaptive Fitness & Volleyball Training — Android and iOS.

Status: System Architecture Phase IV design draft; Master PRD v0.8 final Discovery baseline, DC-001–008 approved. Documentation only; no app implementation, build, or test execution yet.

Athletic Lab is a local-only workout system with offline exercise guidance, equipment-aware logging and adaptive recommendations under user control. No server, online account, telemetry, advertising, cloud AI or automatic cloud sync.

## Architecture documentation
- [Native security architecture](docs/architecture/NATIVE_SECURITY_ARCHITECTURE.md)
- [Generation recovery protocol](docs/architecture/GENERATION_RECOVERY_PROTOCOL.md)
- [Portable backup protocol](docs/architecture/PORTABLE_BACKUP_PROTOCOL_V1.md)
- [Payload record map](docs/architecture/PAYLOAD_RECORD_MAP.md)
- [Native platform contracts](docs/architecture/NATIVE_PLATFORM_CONTRACTS.md)
- [Threat refinement](docs/architecture/SECURITY_THREAT_REFINEMENT.md)
- [Native security requirements](docs/architecture/NATIVE_SECURITY_REQUIREMENTS.md)
- [Native security decisions](docs/architecture/NATIVE_SECURITY_DECISIONS.md)
- [Crypto interoperability fixtures](docs/qa/CRYPTO_INTEROPERABILITY_FIXTURES.md)
- [Native security acceptance](docs/qa/NATIVE_SECURITY_ACCEPTANCE.md)
- [Database model](docs/architecture/DATABASE_MODEL.md)
- [Data dictionary](docs/architecture/DATA_DICTIONARY.md)
- [Constraints and indexes](docs/architecture/DATABASE_CONSTRAINTS_INDEXES.md)
- [Persistence transactions](docs/architecture/PERSISTENCE_TRANSACTIONS.md)
- [Migration, deletion and recovery](docs/architecture/MIGRATION_DELETION_RECOVERY.md)
- [Persistence requirements](docs/architecture/PERSISTENCE_REQUIREMENTS.md)
- [Persistence decisions](docs/architecture/PERSISTENCE_DECISION_REGISTER.md)
- [Database acceptance plan](docs/qa/DATABASE_ACCEPTANCE.md)
- [Domain model](docs/architecture/DOMAIN_MODEL.md)
- [Training engine](docs/architecture/TRAINING_ENGINE.md)
- [Equipment solver](docs/architecture/EQUIPMENT_SOLVER.md)
- [Approval and sport](docs/architecture/APPROVAL_AND_SPORT.md)
- [Atomic domain requirements](docs/architecture/DOMAIN_REQUIREMENTS.md)
- [Domain decisions](docs/architecture/DOMAIN_DECISION_REGISTER.md)
- [Deterministic fixture plan](docs/qa/DOMAIN_DETERMINISTIC_FIXTURES.md)
- [Architecture foundation](docs/architecture/FOUNDATION.md)
- [ADR register](docs/architecture/ARCHITECTURE_DECISIONS.md)
- [Technology feasibility](docs/architecture/TECHNOLOGY_FEASIBILITY.md)
- [Component contracts](docs/architecture/COMPONENT_CONTRACTS.md)
- [Legacy refinement plan](docs/architecture/REQUIREMENT_REFINEMENT_PLAN.md)
- [Architecture roadmap](docs/architecture/ROADMAP.md)
- [Architecture acceptance plan](docs/qa/ARCHITECTURE_FOUNDATION_ACCEPTANCE.md)

## Documentation
- [Master PRD v0.8](docs/discovery/MASTER_PRD.md)
- [Discovery audit & exit gates](docs/discovery/DISCOVERY_AUDIT.md)
- [Master traceability matrix](docs/discovery/MASTER_TRACEABILITY_MATRIX.md)
- [Rule and evidence crosswalk](docs/discovery/RULE_EVIDENCE_CROSSWALK.md)
- [Evidence audit](docs/discovery/EVIDENCE_AUDIT.md)
- [Integrated risk and blockers](docs/discovery/RISK_BLOCKER_REGISTER.md)
- [Architecture handoff brief](docs/discovery/ARCHITECTURE_HANDOFF.md)
- [Reconciliation acceptance plan](docs/qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md)
- [Historical product requirements](docs/discovery/PRD.md)
- [Training intelligence governance](docs/discovery/TRAINING_INTELLIGENCE_GOVERNANCE.md)
- [Training domain & program governance](docs/discovery/TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md)
- [Evidence register](docs/discovery/EVIDENCE_REGISTER.md)
- [Candidate seed program](docs/discovery/SEED_PROGRAM.md)
- [Training domain acceptance tests](docs/qa/TRAINING_DOMAIN_ACCEPTANCE.md)
- [Exercise knowledge governance](docs/discovery/EXERCISE_KNOWLEDGE_GOVERNANCE.md)
- [Exercise catalog](docs/discovery/EXERCISE_CATALOG.md)
- [Exercise knowledge acceptance tests](docs/qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md)
- [Data lifecycle governance](docs/discovery/DATA_LIFECYCLE_GOVERNANCE.md)
- [Portable backup contract](docs/discovery/PORTABLE_BACKUP_SPEC.md)
- [Data lifecycle references](docs/discovery/DATA_LIFECYCLE_REFERENCES.md)
- [Data lifecycle acceptance tests](docs/qa/DATA_LIFECYCLE_ACCEPTANCE.md)
- [Security and privacy governance](docs/discovery/SECURITY_PRIVACY_GOVERNANCE.md)
- [STRIDE threat model](docs/discovery/THREAT_MODEL_STRIDE.md)
- [Key management and app lock](docs/discovery/KEY_MANAGEMENT_AND_APP_LOCK.md)
- [Supply-chain and release security](docs/discovery/SUPPLY_CHAIN_RELEASE_SECURITY.md)
- [MASVS control applicability](docs/discovery/MASVS_CONTROL_MAPPING.md)
- [Security reporting policy](SECURITY.md)
- [Security references](docs/discovery/SECURITY_REFERENCE_REGISTER.md)
- [Security acceptance tests](docs/qa/SECURITY_PRIVACY_ACCEPTANCE.md)
- [Product scope and release strategy](docs/discovery/PRODUCT_SCOPE_RELEASE_STRATEGY.md)
- [Platform distribution feasibility](docs/discovery/PLATFORM_DISTRIBUTION_FEASIBILITY.md)
- [Licensing, privacy and release policy](docs/discovery/LICENSING_PRIVACY_RELEASE_POLICY.md)
- [Release references](docs/discovery/RELEASE_REFERENCE_REGISTER.md)
- [Product release acceptance](docs/qa/PRODUCT_RELEASE_ACCEPTANCE.md)
- [Decision register](docs/discovery/DECISIONS.md)
- [Acceptance test plan](docs/qa/ACCEPTANCE_TESTS.md)
- [Roadmap and contribution workflow](docs/ROADMAP.md)

Approved product decisions are binding. Approved program/media policies are discovery baselines; content and safety validation and technical choices remain subject to release gates. The test plan lists 389 planned scenarios, not results; 164 detailed requirements and 20 legacy grouped ranges traced. DC-008 approved and architecture design explicitly authorized. ARD-001 and ARD-002 approved, Phase III proposed persistence design (ARD-003 pending), Phase IV draft based on working assumption, no implementation or feasibility experiments executed.

## Public repository privacy
Never commit real athlete profiles, body measurements, injury/recovery records, workout logs, backups, credentials or signing material. Use synthetic test data. App user data must remain in app-private storage. Review staged diffs before committing; .gitignore is defense in depth, not a guarantee.

Public visibility does not itself grant an open-source license. License selection is pending.
