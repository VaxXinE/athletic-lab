# Domain model — Architecture Phase II
ARD-001 B approved; architecture design only. DC-001–008 and Master PRD v0.8 authoritative. Pure Dart direction; no code/schema/provider selected. ARD-002 approved 2026-12-01; design baseline, DD clarifications subject to review; no physical DB instantiated. See DATABASE_MODEL.md. Numeric training policies not clinical validation.

## Aggregates and authority
| Aggregate root | Owner | Owned entities/value records | Invariant |
|---|---|---|---|
| AthleteProfile | M01 | goals, optional private attributes, limitation refs | single local profile, goal changes L2 |
| ReadinessRecord | M01 | symptom/fatigue observations, capture context | unknown explicit, no clearance |
| SafetyRestriction | M01 | affected scope, source, reassessment | no calendar expiry; deletion -> unknown |
| EquipmentInventory | M02 | handles, collars, plate lots, fixed weights, board, configurations | verified rating/compatibility and simultaneous conservation |
| ExerciseVariantRevision | M03 | family, execution mode, comparability key, roles, metadata/media | reviewed eligibility; immutable historical version |
| ProgramRevision | M04 | cycle, phase, day/session plan, target snapshots | immutable approved revisions, future-only changes |
| WorkoutSession | M05 | exercise execution, set intent, actual revisions, side outcomes, timer | one active session; idempotent atomic confirmation |
| SportEvent | M06 | planned event, role, actual exposure and regional fatigue | plan != actual; unknown time explicit |
| TrainingDecision | M07 | proposal, approval/events, validity context, resulting revision | accepted != applied; one effect |
| MeasurementRecord | M01 | optional metric/source/unit | no diagnosis |
| ReviewContext | M04/M07 application coordinator | review ID, baseline revision, cumulative positive deltas | no split-batch budget bypass |
M08 projections read-only; M09/10 operational/security, not training entities; M11 display preferences. Cross-aggregate references stable logical IDs, no direct mutation; application transaction joins program target, decision event, review counters and receipt. DB schema Phase III.

## Value objects
| Contract | Semantics |
|---|---|
| LogicalId / Revision | opaque stable identity, monotonic nonnegative local revision not wall clock |
| VersionRef | independent execution/content/policy/algorithm/catalog versions |
| Observation<T> | Known(value, provenance, capture instant), Unknown(reason), NotApplicable; estimates explicitly marked |
| Mass | nonnegative integer grams incl handle/collars; checked arithmetic, display conversion only |
| Reps/Sets/Contacts | nonnegative integer; explicit purpose and completion; positive prescription as applicable |
| Duration | integer seconds, timer precision separate; sport minutes derived |
| RIR | nonnegative self-report integer or unknown; final upper bound pending |
| SessionRPE | self-report 0–10 or unknown; no clinical threshold |
| LocalDay/Instant | stored local day and zone/offset, UTC if known; unknown sport start explicit |
| MovementContext | variant/comparability key, grip, support, stance, mode, channels, purpose, set/rep target, ROM/tempo/rest, phase/light context |
| SafetyScope | all work / region / pattern / variant / equipment; restrictive combination |
| TargetRange | mode-specific bounds, count, rest, phase minimum RIR |
| DoseBucket | direct, indirect, stabilizer, warmup, conditioning, technique, jumps, sport, timed/carry as reviewed |
| ReasonCode | stable versioned identifier and parameters; localization outside pure core |
| DecisionContext | captured time, dependency revisions, policy version, review budget, exact delta |
Invalid structural values rejected; truthful plausible out-of-policy actual flagged and excluded from escalation. No fabricated zero for unknown. Finite integer/checked arithmetic bounds finalized Phase III/IV.

## Execution mode union
Bilateral external two mass channels/shared reps; unilateral external independent sides and completion; shared external total mass/reps; bodyweight variant/grip/support/reps, external zero only explicitly none; timed duration per relevant side/effort; carry mass channel(s) and duration OR distance with explicit mode; plyometric contacts/intensity/landing/surface; conditioning/mobility reps/time/purpose; sport duration/RPE/optional contacts. Variant selects required fields. Incomplete required fields cannot become valid complete evidence. Optional unknown RIR may be logged but blocks escalation.

## Lifecycle
Workout planned -> active -> paused -> active -> completed/ended_partial; planned -> missed/canceled; correction revision, not reopening completed session. Set planned/draft -> partial/confirmed/skipped; partial -> confirmed on remaining side, same logical ID. Explicit skip not zero reps. Actual and prescribed snapshots separate, timer starts after durable commit. Session completion reflects required outcomes; optional skips labeled. Program candidate -> approved effective -> superseded, phase and template independent. Restriction active -> reassessment_pending -> resolved with appropriate evidence only; serious symptoms require professional guidance; deleted evidence -> unknown. Exact UX states Phase V.

## Metrics
Paired complete unilateral one exercise set and one exposure per side; missing side partial separately. Unique set IDs per direct/indirect/stabilizer parent, no sum equivalence. Exclude warmup, conditioning, skill, sport and nonresistance from hypertrophy counts. Bilateral gram-reps=(L+R)*shared reps; unilateral L*Lreps+R*Rreps; shared total*reps; divide1000 for kg-reps, only comparable completed external work; no bodyweight tonnage. Side difference abs(L-R)/max(L,R) when comparable and denominator positive, otherwise undefined. No automatic extra sets or diagnosis. Calendar week Mon–Sun and rolling seven local dates separately labeled using historical stored local day; exact query boundaries Phase III/VI. Corrections change effective actual revision not target; invalidate future decisions; deletion supersedes retention under DL.
