# Athletic Lab

Personal Adaptive Fitness & Volleyball Training — Android and iOS.

Status: Discovery, baseline v0.2.1; Training Domain v0.3 and Exercise Knowledge v0.4 drafts. Documentation only; no app implementation, build, or test execution yet.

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
- [Decision register](docs/discovery/DECISIONS.md)
- [Acceptance test plan](docs/qa/ACCEPTANCE_TESTS.md)
- [Roadmap and contribution workflow](docs/ROADMAP.md)

Approved product decisions are binding. Numerical training policies and technical implementation choices remain proposed until reviewed. The test plan lists expected outcomes, not results.

## Public repository privacy
Never commit real athlete profiles, body measurements, injury/recovery records, workout logs, backups, credentials or signing material. Use synthetic test data. App user data must remain in app-private storage. Review staged diffs before committing; .gitignore is defense in depth, not a guarantee.

Public visibility does not itself grant an open-source license. License selection is pending.
