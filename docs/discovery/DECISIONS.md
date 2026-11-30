# Decision register — baseline v0.2.1

| ID | Decision | Status |
|---|---|---|
| DC-001 | Adaptive Personal Trainer (B), not autonomous coach | Approved |
| DC-002 | Balanced Approval Governance (B): bounded minor rep adjustments, explicit significant change approval, mandatory safety holds | Approved |
| Platform | Android & iOS | Approved |
| Runtime | 100% local-only, no server or cloud AI | Approved |
| Repository | VaxXinE/athletic-lab, public; supersedes workout-planner | Approved |
| Governance | Human-in-the-loop and safety-first | Derived baseline |
| Technical stack | Flutter/Dart, SQLite/Drift, deterministic rule engine, modular layers | Proposed |
| Training parameters | 12-week seed, conservative progression gates and thresholds | Draft for domain review |
| UX | Indonesian UI; international exercise names; proposed dark athletic style and five tabs | Proposed |
| Distribution | Android release APK; iOS route, signing and device support pending | Open |
| License | Public visibility only; select license separately | Open |

Use stable decision IDs; reconcile ADR numbering across prior drafts rather than silently reassigning meanings. Final ADR registry will be created during architecture. Approved decisions may only change explicitly. New requirements should be traced to tests; numerical policy changes must be versioned. Do not commit private profile or actual training records.
