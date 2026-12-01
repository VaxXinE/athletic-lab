# Training intelligence engine — Phase II
Design only, no fresh medical claims; approved TD/TIG and E-P01–05 policy rationales retained. Professional validation remains mandatory.

## Pure evaluation contract
Inputs immutable: current profile/goals, current symptoms/readiness/restrictions, gear/verified configurations, reviewed variant and policy/catalog versions, current approved target and program revision, chronological actual effective revisions, context, captured instant/local day, sport events/exposure, weekly/time budget, review ID and cumulative changes. Missing required inputs restrict escalation. Canonical ordering by revision then stable ID, inconsistent duplicates reject. Output: affected scope, hold/reduce/maintain/L1/L2, proposed delta, D category, ordered reasons, required authority, policy/evidence refs, validity dependencies. Pure function no IO, clock lookup, random IDs, mutable globals or policy editing; application assigns event IDs/time separately. Same canonical input and version => same output.
Pipeline validate structure/version -> safety P0–P4 -> comparable evidence -> performance/progression P5 -> equipment/dose/time verification -> reasoned result -> application revalidates under serialized write. Restrictive gates intersect; urgent short-circuits. Never use majority vote.

## Safety decision table
| Priority | Condition | Effect |
|---|---|---|
| P0 | Reported chest pain, fainting, severe breathlessness or other emergency signs | STOP_ALL; seek urgent medical assistance |
| P1 | New sharp/worsening joint pain, swelling, instability, sudden weakness/numbness, active clinician restriction | HOLD_AFFECTED; appropriate evaluation; no bypass substitution |
| P1 | Fever/systemic illness | Defer heavy work, no progression |
| P1 | Unknown safety or deleted restriction evidence | Hold escalation; reassess, no inferred clearance |
| P2 | Unverified capacity/assembly/support or unreviewed variant | Hold affected prescription |
| P3 | Restricted fatigue/movement-limiting soreness | Defer heavy/explosive work |
| P3 | Caution, low RIR, technique loss, unknown recovery | Hold escalation; safe reduce/stop as applicable |
| P4 | Sport/time constraint or Friday light | More restrictive window; preserve rest/priority |
| P5 | Relevant gates pass | Evaluate performance, not automatic entitlement |
O1 temporary safe reduction/skip/stop/decline always accessible; O2 persistent changes governed; O3 unsafe prescription denied. Authentication not approval, neither overrides safety. Actual facts may be recorded flagged when structurally valid; no endorsement. No clinical score or medical clearance.

## Comparable evidence
Same reviewed execution comparability key, grip/stance/support, mode, load channels, purpose, target and rest/ROM/tempo context, phase/light context; same sets/load for load escalation; completion, side evidence, RIR/form and pain/recovery/gear required. Evaluate latest relevant records; no cherry-picking two successes before adverse/incomplete/restricted recent record. Friday light not normal heavy. D0 none, D1 one, D2 2–3, D3 >=4 valid recent comparable (3 classification proposed clarification, not probability). Exact freshness windows and ROM/tempo/rest tolerance absent in baseline; conservative exact reviewed context match and explicit current check-in proposed; ambiguous context hold; define with reviewer before code. New variant/set count resets relevant load evidence.

## Progression decision table
| Condition with safety gates passed | Authority | Effect |
|---|---|---|
| D0/D1, missing RIR/form/side/context | L0/O1 | Maintain/familiarize/reduce |
| D2+, all current targets met in eligible recent sessions, normal recovery, sufficient phase RIR, stable technique, below upper rep range | L1 | +1 per set within approved range; revalidate; evidence consumed once |
| All ceiling sets twice consecutively, both sides meet, min RIR>=3 AND phase minimum, no new sets, smallest verified increment <=10% | L2 | Load proposal, no mutation before approval |
| Ceiling but no feasible <=10% increment | L0/L2 | Hold or reviewed alternative |
| Zero-to-loaded/new variant | L2 | New baseline; no percentage division |
| Minimum reps unmet, low RIR, poor technique or restriction | O1/L0/L3 | Reduce/maintain/stop as applicable |
| Set increase | L2 | +1 max per exercise, +2 total weekly resistance sets/review, <=10 direct group ceiling in initial seed, time/recovery; no same-exercise simultaneous load increase |
| Repeated deterioration/fatigue | L2/O1 | Deload proposal 30–50% sets several sessions, reassess; temporary reduction allowed |
| >=4 comparable no progress | L0/L2 Should | Possible plateau review; no random rotation |
| Goal/phase/cycle/schedule/variant change | L2 | Explicit approval and revalidate |
Adaptation RIR3–4; later2–3; Friday/pre-match3–4 or easier. Never forced failure/1RM. L1 all current work sets at target and no reusing same evidence proposed conservative clarification, new evidence at new target needed. No positive Friday light escalation. No automatic duration/contact/variant progression from rep rule. After load change propose lower endpoint of approved rep range only as explicit L2 candidate; reviewer confirms. Exact deload rounding/duration open.

## Dose/time
Count effective future weekly plan distinct from actual; aggregate positive additions since stable review baseline (proposed conservative no offset of added dose by unrelated reductions); no user-minted review ID or split batch bypass. Review reset criteria Phase III. If already over cap no rewrite historical facts or added volume; review reduction. Time estimate warmup, specific rehearsal, work both sides, intra-side/rest/setup/plate transitions, optional cooldown/power; avoid double final rest. Remove optional low priority first; no shortened necessary rest; persistent plan change L2. 22/29/43 template slots ceilings, not direct hypertrophy counts; B earliest week2 eligible approval, independent phase windows 1–2/3–4/5–8/9–12. >=7 day interruption review (local-day interpretation proposed), week12 reassess repeat/maintain/deload/next L2. No auto stacking or forced equalization.
## Reason codes
URGENT_REPORTED, RESTRICTION_ACTIVE, SAFETY_UNKNOWN, SYSTEMIC_ILLNESS, EQUIPMENT_UNVERIFIED, CONTENT_UNREVIEWED, RECOVERY_RESTRICTED, RECOVERY_CAUTION, SPORT_WINDOW, TIME_BUDGET, D_INSUFFICIENT, CONTEXT_MISMATCH, RIR_INSUFFICIENT, SIDE_INCOMPLETE, CEILING_NOT_MET, LOAD_UNATTAINABLE, LOAD_CAP, DOSE_CAP, COMBINED_CHANGE, APPROVAL_REQUIRED, STALE_CONTEXT, NO_SAFE_SUBSTITUTE, PLATEAU_REVIEW, DELOAD_REVIEW, MAINTAIN_ELIGIBLE, REP_INCREMENT_ELIGIBLE. Ordered by safety priority then stable code/scope ID, dedup identical reasons. Version and source refs stored, minimal sensitive details, deletion applies. No localized string as business logic.

## Phase VIII safety reconciliation (proposal)
Master PRD forbids simultaneous load/set escalation. Until exact cross-exercise/batch scope reviewed, conservatively hold mixed load and set increases in the same governed change; do not split to bypass. D count alone never proves freshness/context eligibility; unknown holds escalation. See RC04/05 and TF07. No new medical threshold or automatic approval.

[TF07 domain-first v0.3](../feasibility/EG02_TF07_DOMAIN_GOVERNANCE.md) refines candidate freshness, RIR representation, progression/evidence consumption, budget, mixed escalation, interruption/deload/phase and authority. Not a new approved policy; stronger proposals (profile/week cap interpretation, cross-request axis, 14-day maximum, rounding/duration) remain open pending owner and qualified review. No code or numerical safety validation.

[Provisional TF07 direction approved](../feasibility/TF07_PROVISIONAL_DIRECTION_APPROVAL.md); [candidate v0.4](../feasibility/EG02_TF07_EXACT_DOMAIN_CONTRACT.md) defines precise input/evidence/epoch/budget/axis/phase/deload and authority semantics for review. No numeric threshold validated or exact detail frozen; unresolved gates hold escalation. TF12 scope retained.


2026-12-01: Chronology clarification for TF07 provisional design: performance ordering uses original observation time/day, not correction commit revision; revision governs effective fact/current transaction. Ambiguous chronology holds escalation. Exact policy review remains pending. [Closure review](../feasibility/EG02_CONTRACT_CONSISTENCY_AUDIT.md)
