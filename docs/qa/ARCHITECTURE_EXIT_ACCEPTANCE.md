# Phase VIII reconciliation acceptance — planned, not executed
| ID | Scenario | Expected | Trace |
|---|---|---|---|
| XAT-001 | Display setting changed with canonical mass and safety policy unchanged | Only presentation changes | ARQ-250 |
| XAT-002 | Draft saved with operation identity and local seq | Export contains no command namespace or local seq | ARQ-251 |
| XAT-003 | Restore draft with old base revision | Review-only; no replay or automatic confirm | ARQ-251 |
| XAT-004 | Same slug different execution profile or historical taxonomy | Separate comparable series, historical role version preserved | ARQ-252 |
| XAT-005 | Authenticated payload includes native handle or unknown local field | Reject before activation; no live change | ARQ-253 |
| XAT-006 | Stress 5000 sessions x20, >1 active/paused or wrong counts | Reject fixture; corrected valid workload before benchmark | ARQ-254 |
| XAT-007 | Batch load increase on A and set increase on B | Conservative hold pending reviewed batch semantics; no silent bypass | ARQ-255 |
| XAT-008 | Two comparable records but freshness unknown | No positive progression; D count alone not eligibility | ARQ-256 |
| XAT-009 | Barrier slots missing/ambiguous after deletion or reset | Recovery only, never select old generation or auto-onboard | ARQ-257 |
| XAT-010 | Today's required slot not yet resolved | Pending not missed; denominator explicitly defined | ARQ-258 |
| XAT-011 | Architecture approval only, no spike permission | No executable experiment or implementation | ARQ-259 |
| XAT-012 | All doc checks pass but provider/wire unresolved | Design review ready only; technical freeze and real-data gates blocked | ARQ-259 |
