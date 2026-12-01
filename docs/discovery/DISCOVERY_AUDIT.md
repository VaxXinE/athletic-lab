# Discovery audit and reconciliation — v0.8 (2026-12-01)
Baseline commit df6b1316d91770d920fcca67bdbb4574df092709, 37 files. Repository content audit covered requirements/governance, QA, catalog/index/records, seed, reference registers, privacy/security/release documents, README/roadmap/decisions/security notice/.gitignore. Structured checks: 79 indexed/actual unique candidates, no unresolved or self graph edges or progression cycles; all ten fields present per record; seed sums Mon7/11/17, Wed8/11/16, Fri7/7/10; 29 feature groups valid dependency graph from v0.7; 164 detailed later requirements and 361 old planned scenario IDs. No execution, clinical review, code/security audit or independent source review. No private data added.

## Reconciliation findings
| ID | Conflict or gap | Resolution / status |
|---|---|---|
| A01 | PRD app lock Should vs DC-006 | Fixed historical summary and master: capability Must, activation optional |
| A02 | Old program seed vs v0.3 reduced plan | Old table removed from active PRD; refer to approved seed, previous version in Git history |
| A03 | TIG D1 / vague minor rep eligibility vs v0.3 D2 | D2 governs L1, D1 hold/reduce/familiarize; no automatic load/sets |
| A04 | GOV/FR original ranges not individually defined | Group-level crosswalk, no invented original ID definitions; architecture refinement open R17 |
| A05 | E-P01 old owner approval pending wording | DC-003 baseline approved; clinical/threshold validation pending |
| A06 | 60 candidate vs reviewed target | 79 draft, zero approved; >=60 reviewed including seed before release |
| A07 | Template set totals called work sets although timed/carry included | Label planned slots, distinguish actual direct hypertrophy sets; no forced targets |
| A08 | B week2–3 vs phase window weeks1–2 | B earliest week2 only when eligible and approved; phase and template independent; no calendar escalation |
| A09 | Seed names not stable variant manifest; warmup jogging no catalog record | Candidate mapping below; no jogging prescription until reviewed variant, walking alternative; release mapping pending |
| A10 | Backup private preview and step-up ordering | Native auth before private preview, reauth/confirmation before activation; v0.6 stricter policy supersedes v0.5 sequence |
| A11 | Local-only vs OS provider/cloud/store | Explicit external-provider choice boundary; zero app runtime egress, verified device behavior required |
| A12 | Original optional CSV/reminders vs mandatory backup | CSV/workout reminders Should; verification and in-app backup reminder Must |
| A13 | Safety audit retention vs right to delete | DC-005 deletion supersedes audit and rollback copies, safety unknown after deletion |
| A14 | 24 MASVS mapped vs compliance | All unverified; CODE-2 offline gap preserved; exact MASTG mapping later |
| A15 | Discovery approval vs real-data/release | Gates independent, 0 reviewed, 0 software tests executed; no code |
| A16 | Current platform/cost/fee assumptions | Candidate OS and routes, selected sources rechecked, no eligibility or purchase |
| A17 | Historical 361 tests lacking cross-domain cases/legacy links | 28 added, 389 planned, 164/164 detailed links and 20 grouped traces; not test adequacy proof |
| A18 | Source access scope and claims | Evidence audit labels full abstract vs indexed metadata, full individual review pending |
| A19 | Rule IDs in prose/shorthand | Stable crosswalk for 116 later rules; no renumbering |
| A20 | Scope approval vs final exit | Historical audit finding: DC-007 approved; DC-008 pending at audit; now closed by owner approval |

## Candidate seed mapping (not release approved)
| Slot | Candidate variant IDs |
|---|---|
| Mon | goblet-squat, floor-press, one-arm-row, rdl, lateral-raise, calf-raise, dead-bug |
| Wed | split-squat, board-push or knee-board/incline-push/wall-push, bent-row, shoulder-press, walkout, lateral-lunge, bent-calf, side-plank or knee-side-plank |
| Fri | floor-press, one-arm-row, reverse-fly, lateral-raise, curl OR hammer-curl, triceps-extension, farmer-carry |
| Tue/Thu | walk, ankle-mobility, hip-circles, thoracic-rotation; external-rotation, wall-slide, scap-push, wall-sit, tibialis, single-balance |
| Warmup/cooldown | march, walk, arm-circles, shoulder-rolls, hip-circles, hinge-drill, bw-squat, reviewed light specific variant; breathing, optional reviewed stretch |
| Sat / optional power | walk (not unreviewed jog), arm-circles, thoracic-rotation, bw-squat, reverse-lunge, calf-raise, lateral-shuffle, approach-footwork, passing, spike-warmup; gated cmj/approach-jump and snap-down with approvals |
This is preliminary identity crosswalk, not verified exact variant versions/rights/individual suitability. Professional review before prescribing; no forced substitution or unknown equipment.

## Exit criteria
| Gate | Status | Evidence |
|---|---|---|
| D01 Approved direction DC-001–007 | Met | decisions |
| D02 Master scope + precedence | Met in documentation | master PRD, A01–20 |
| D03 Detailed requirement trace & legacy gaps | Met at current granularity | 164/164, 20 grouped; R17 open |
| D04 Rules/evidence/risk register | Met in documentation | 116 crosswalk, evidence audit and 25 risks |
| D05 Planned QA and release gates | Met in documentation | 389 planned, G01–10 all unverified |
| D06 Handoff and unresolved ownership | Met in documentation | handoff, proposed role assignments; actual reviewers open |
| D07 Final product owner sign-off | Met 2026-12-01 | DC-008 approved |
| D08 Explicit permission to enter architecture | Met 2026-12-01 | Owner authorized architecture design only |
Discovery document package approved as final baseline; conditional handoff to architecture design only. Open feasibility/content/security risks remain; architecture design authorized; implementation and executable feasibility experiments not authorized. No claim that all legacy IDs individually trace or that release gates passed.