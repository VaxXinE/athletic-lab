# Decision register — baselines v0.2.1–v0.7 + v0.8 exit proposal

| ID | Decision | Status |
|---|---|---|
| DC-001 | Adaptive Personal Trainer (B), not autonomous coach | Approved |
| DC-002 | Balanced Approval Governance (B): bounded minor rep adjustments, explicit significant change approval, mandatory safety holds | Approved |
| Platform | Android & iOS | Approved |
| Runtime | 100% local-only, no server or cloud AI | Approved |
| Repository | VaxXinE/athletic-lab, public; supersedes workout-planner | Approved |
| Governance | Human-in-the-loop and safety-first | Derived baseline |
| Technical stack | Flutter/Dart, SQLite/Drift, deterministic rule engine, modular layers | Proposed |
| Training parameters | v0.3 conservative seed and dose/phase rules; explicit approval for significant changes | Discovery baseline approved; safety/content validation pending |
| DC-003 | Conservative adaptive program: staged dose, capped optional jumps, time-aware accessory removal, distinct dose buckets | Approved 2026-12-01 |
| DC-004 | Original-first hybrid offline media | Approved 2026-12-01 |
| DC-005 | Durable local data, encrypted manual portable backup, reminders and protected maintenance rollback (B) | Approved 2026-12-01 |
| DC-006 | Balanced Local Security: encrypted persistence, optional native app lock, sensitive step-up, zero runtime networking, secure supply chain (B) | Approved 2026-12-01 |
| DC-007 | Personal-First, Production-Grade: core parity Android/iOS, personal distribution, mandatory gates, optional store launch (B) | Approved 2026-12-01 |
| DC-008 | Master PRD v0.8 and conditional Discovery exit; acknowledge open risks and handoff, no architecture execution until separately authorized | Proposed; owner sign-off pending |
| UX | Indonesian UI; international exercise names; proposed dark athletic style and five tabs | Proposed |
| Distribution | Android release APK; iOS route, signing and device support pending | Open |
| License | Public visibility only; select license separately | Open |

Use stable decision IDs; reconcile ADR numbering across prior drafts rather than silently reassigning meanings. Final ADR registry will be created during architecture. Approved decisions may only change explicitly. New requirements should be traced to tests; numerical policy changes must be versioned. Do not commit private profile or actual training records.
