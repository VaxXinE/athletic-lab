# Athletic Lab

Personal Adaptive Fitness & Volleyball Training — Android and iOS.

Status: Discovery, baselines v0.2.1–v0.6 (DC-001–006 approved); Product Scope & Release Strategy v0.7 draft. Documentation only; no app implementation, build, or test execution yet.

Athletic Lab is a local-only workout system with offline exercise guidance, equipment-aware logging and adaptive recommendations under user control. No server, online account, telemetry, advertising, cloud AI or automatic cloud sync.

## Documentation
- [Product requirements](docs/discovery/PRD.md)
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

Approved product decisions are binding. Approved program/media policies are discovery baselines; content and safety validation and technical choices remain subject to release gates. The test plan lists expected outcomes, not results.

## Public repository privacy
Never commit real athlete profiles, body measurements, injury/recovery records, workout logs, backups, credentials or signing material. Use synthetic test data. App user data must remain in app-private storage. Review staged diffs before committing; .gitignore is defense in depth, not a guarantee.

Public visibility does not itself grant an open-source license. License selection is pending.
