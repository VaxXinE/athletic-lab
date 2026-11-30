# Training Domain & Program Governance — v0.3 draft

**Decision update 2026-12-01:** DC-003 and DC-004 options B approved by product owner; this document is a discovery baseline, with individual content/safety validation, equipment and release review still required. DECISIONS.md is authoritative; earlier provisional approval wording is historical.
Review date: 2026-12-01. Applies to Android/iOS local-only Adaptive Personal Trainer under approved Balanced Approval Governance (DC-001/002). Extends PRD v0.1 and TIG v0.2.1; no code or clinical validation. All numeric prescriptions below are proposed product defaults, not universal biological limits. See EVIDENCE_REGISTER.md, SEED_PROGRAM.md and ../qa/TRAINING_DOMAIN_ACCEPTANCE.md. Until sign-off, existing approved governance prevails; conflicts are resolved conservatively.

## 1. Domain scope and priorities
Healthy adult beginner home-training scope; athlete profile, goals, availability, history, equipment and clinician restrictions are local inputs. Unknown injury status is not clearance. Goals ordered: safety and feasible equipment; recovery and sport readiness; sustainable adherence/time; balanced hypertrophy and strength; optional power/skills. User can prioritize regions without requiring equal volume across muscles. No rehab prescription, automatic injury prediction, maximum-lift test or unsupported exercise. No new remote service.

## 2. Exercise ontology and anatomy
Stable exercise family ID plus versioned variant ID; aliases never create duplicate history. Variant defines movement pattern, joint actions, laterality, support, ROM, grip, stance, execution mode, resistance source, skill, impact, equipment requirements, prerequisites, target muscles, instructions, contraindication tags, time estimates and source/licensing/review status. Separate variant version from content revisions; major execution changes require new comparability key. Retired records remain resolvable. Unknown mappings cannot support automatic substitution. Candidate metadata is not professionally reviewed content.

Movement pattern vocabulary: horizontal_push, horizontal_pull, vertical_push, vertical_pull, squat, hinge, unilateral_knee_dominant, lateral_lunge, knee_flexion, hip_extension, hip_abduction, hip_adduction, shoulder_abduction, shoulder_external_rotation, scapular_control, elbow_flexion, elbow_extension, wrist_flexion, wrist_extension, plantarflexion_straight_knee, plantarflexion_bent_knee, dorsiflexion, anti_extension, anti_rotation, anti_lateral_flexion, trunk_flexion, carry, balance, foot_control, landing, jump, lateral_locomotion, mobility, aerobic, sport_skill. Multi-label allowed; primary purpose explicit. Row is not vertical pull. Pullover is not pull-up equivalent; flag vertical-pull gap, no automatic purchase.

Muscle hierarchy: region > group > muscle; parent aggregates unique set IDs rather than sums of overlapping child groups.
| Region | Groups / muscles | Candidate stimulus |
|---|---|---|
| Neck | cervical flexors/extensors | optional gentle unweighted isometric only; no loaded neck prescription |
| Shoulder | anterior/lateral/posterior deltoid | press, lateral raise, reverse fly |
| Cuff | supraspinatus, infraspinatus, teres minor, subscapularis | external rotation targets external rotators, not all four equally; stabilization separate |
| Chest | pectoralis major; pectoralis minor separate | press/push-up; minor/scapular function not treated as isolated chest |
| Scapula/back | serratus anterior, upper/middle/lower trapezius, rhomboids, latissimus dorsi | scapular push-up, wall slide, rows, carries |
| Spine | erector spinae and deep stabilizers | hinge/row stabilization |
| Arm | biceps brachii, brachialis, triceps | curls/extensions, press/pull indirect |
| Forearm | brachioradialis, wrist/finger flexors/extensors | hammer curl, grip/carry, wrist work |
| Core | rectus abdominis, internal/external obliques, transversus abdominis | reverse crunch, dead bug, plank, suitcase carry |
| Hip | gluteus maximus/medius/minimus, hip flexors | squat/hinge/bridge, side-lying abduction, controlled marching |
| Thigh | quadriceps, hamstrings, adductors | squat, split squat, RDL, walkout, lateral lunge |
| Lower leg | gastrocnemius, soleus, tibialis anterior | straight/bent-knee calf raise, tibialis raise |
| Foot/ankle | intrinsic foot musculature, ankle stabilizers | short foot, balance |

Participation roles primary, secondary, stabilizer; explicitly distinguish movement contribution from intended hypertrophy target. A muscle can be active without meaningful hypertrophy dose. Coverage reports include direct work, indirect exposure, conditioning and not-covered/unknown; do not infer activation percentages or injury risk from EMG or taxonomy. No forced isolation of every muscle. Sources E01/E15/E20; anatomy mapping is engineering taxonomy requiring individual content review.

## 3. Prescription and logging units
| Mode | Prescribed and actual data |
|---|---|
| bilateral external | kg left/right (including handles), shared reps, set count, RIR/form |
| unilateral external | kg and reps per side; side order, rest between sides, side-specific form/RIR or conservative minimum |
| shared external | total kg, reps, grip/stance |
| bodyweight | variant, support height when applicable, reps; external load zero only when explicitly none |
| timed/isometric | duration seconds per side if relevant, effort/form |
| carry | kg per hand or shared, seconds or meters, mode |
| plyometric | contacts, sets, jump type/intensity category, landing quality, surface |
| mobility/conditioning | reps/seconds, purpose, comfortable ROM |
| sport | minutes, session RPE 0–10, optional estimated contacts, fatigue by region |

Mass canonical integer grams, duration seconds, reps/sets integer; conversion at display boundary; null unknown distinct from zero, N/A distinct from unknown. Actuals are factual and never overwritten by targets; incomplete/skipped/partial set remains visible. Out-of-policy factual logs flagged, not silently accepted as targets. Use per-set RIR where feasible; unknown RIR blocks positive progression, not logging. RIR estimates subjective; never prescribe a failure test to calibrate it.

## 4. Dose accounting
Keep prescription and actual views separate; training calendar week (user local Mon–Sun by default) and rolling 7 days separately labeled; use stored session local day, not current device zone to rewrite past history. For dose, count confirmed complete resistance work sets only; show incomplete work separately, exclude warm-up/rehearsal, mobility, jump, sport, technique-only sets and conditioning from hypertrophy set total. A completed work set is not proof of effective hypertrophy. Unilateral paired set (both sides) = 1 exercise set, each side gets 1 side exposure; missing side is partial, preserve it. For primary group direct sets and secondary exposure separate; stabilizers separate; deduplicate at parent group. Example 3 floor press sets = chest direct 3, triceps indirect 3, anterior deltoid indirect 3, not 9 direct sets. For rows 2 completed sets each side = 2 exercise sets, not 4. Do not add these buckets as equivalent; fractional sensitivity could be research-only future option (E03), not precise individual physiological estimate.
Tonnage only for comparable external-load movements: bilateral (left+right grams)*shared reps; unilateral sum(left grams*left reps + right grams*right reps); shared total grams*reps. Sum completed sets, report kg-reps. Example 2x5 kg *12 =120 kg-reps, not 60 or 240. Bodyweight, timed, jumps, sport have distinct metrics; no mixed-unit total. Do not equate tonnage with hypertrophy or compare across arbitrary variants.

## 5. Training demand and progression
Evidence E01–E10 supports progressive training; heavy load favors maximal strength, multiple loads can build muscle, more sets can help with diminishing returns, frequency useful for distributing volume, proximity to failure matters but exact dose uncertain.
Proposed defaults for beginner:
| Purpose | Reps or time | RIR/quality | Rest |
|---|---|---|---|
| main compound | 8–12 | adaptation 3–4; later 2–3 | 120–180s or longer |
| accessory isolation | 10–20 by variant | 2–4 | 60–120s or longer |
| limited-load hypertrophy alternative | up to 20–30 if specifically reviewed and approved | 2–3, controlled | sufficient |
| core/timed | 8–12 or 20–40s | controlled, stop form loss | 45–90s |
| conditioning | 10–15 or 20–30s | easy, no fatigue chase | as needed |
| jump | 2–3 reps per set initially | quality and full recovery | 90–180s or longer |
| pre-match | approved reduced dose | 3–4 or easier | sufficient |

Do not prescribe percentages of 1RM without validated baseline; beginner strength is tracked using same-load reps/form and comparable progression. High load may benefit maximum strength but is not required for beginner. Full comfortable ROM and controlled lowering; no forcing painful ROM or fixed cadence for all movements. Power intent fast concentric only for eligible movements, never uncontrolled ballistic dumbbells. No forced failure. No increase if RIR below approved phase minimum; load increase still requires RIR >=3 and >=2 consecutive comparable ceiling sessions (TIG). D1 can maintain/reduce and learn technique; L1 rep increment only after sufficient comparable evidence (D2 proposed conservative clarification), max +1 per set within approved range, no change to actuals. At ceiling and no feasible <=10% increment, hold or propose alternative. All load/set/variation changes L2, no simultaneous load+set increases for same exercise. Recent poor/incomplete/restricted sessions must not be ignored to cherry-pick progression. No escalating on same-day readiness missing or stale. Initial unweighted-to-loaded transition is L2 new baseline, not percentage division by zero. When sets increase, restart comparable evidence. No escalation of Friday/pre-match workload.

Weekly starting direct work range proposal for large groups ~4–8 after adaptation (not mandatory minimum); gradually approach ~6–10 when tolerated, some smaller regions 2–6 direct + indirect, no forced numerical minimum for stabilizers/neck. Early adaptation may be below these ranges. Do not interpret ACSM >=10 sets/wk association as minimum or universal target. Proposed review ceiling 10 direct sets per group/week in beginner seed, not a safety guarantee or target; any expansion requires domain review and explicit approval, no automatic pursuit. Keep total weekly work within approved program and session budgets; add at most 1 set per exercise and 2 total resistance work sets/week per review (proposed conservative aggregate cap); do not increase volume if soreness/recovery/adherence/sport indicate caution. In new phase, target is a ceiling, not a mandatory workload. Set targets do not increase on calendar alone. Deload proposal when repeated comparable deterioration or accumulating fatigue; evaluate causes, optionally reduce sets 30–50% for several sessions, then reassess. Exact thresholds are policy E-P01, not proven injury predictors (E11).

## 6. Scheduling and time budget
Use session planned total = warm-up + specific rehearsal + work time + intra-side transitions + inter-set rest + setup/plate changes + cooldown + optional power. Never count rest after last set twice; allow rest after final set as transition if needed. Use conservative default seconds per rep, timed set seconds, separate per-side reps, at least estimated plate changes, and local actual duration history if reliable. If a session does not fit, preserve safety, warm-up, priority compound work and required rest; propose removing low priority accessory sets or postponing them (not auto-stack). Optional accessories may be skipped by user without rewriting plan. Budget warning is not instruction to hurry. No auto-superset of demanding exercises; optional alternating noncompeting exercises requires skill and full recovery for each. If minimum viable session cannot fit, offer shorter approved plan or defer. One active session, missed session stays missed/rescheduled by approval; no double volume next day. Respect actual elapsed time and schedule changes. Sport event without start time uses conservative calendar-day context, never invent exact hours. Local dates for planning; absolute timestamp and zone for event, unknown time explicitly marked. Rest timers are not exercise prescriptions.

## 7. Substitution governance
Filter candidates by purpose, pattern, primary target, available equipment with actual configurations, space/surface, support, skill, restrictions and current fatigue. Hard safety constraints before scoring. Rank compatible purpose/primary target, pattern, feasibility, fatigue, user preference, time. Explain differences in stimulus/ROM/resistance/side demands. No claim equivalent for partial-match. If no candidate, show coverage gap/skip. Do not substitute to bypass pain or clinician restriction. New variant baseline, no transferring kg/RIR records or progression eligibility; retain original history. L2 explicit approval; temporary skip is O1. Examples: floor press -> eligible push-up (different load metric); goblet squat -> split squat (different laterality, begin bodyweight); RDL -> supported single-leg RDL after skill check (not full knee-flexion substitute); row -> other supported row (not pullover as vertical pull); overhead press unavailable due to pain -> hold affected pattern pending reassessment, not forced substitution. Kettlebell swing gated on manufacturer dynamic-use support and demonstrated hinge skill; no default when unknown. Push-up board grip is variation not universal difficulty level; safe wall/incline/knee/standard variations, record height and grip, no improvised elevated board unless stable/approved. No external weighted push-up default.

## 8. Athletic and volleyball governance
Track volleyball as actual external exposure (contacts if known) and internal load (duration*session RPE in AU); no inferred jump counts from duration, no calorie estimate or injury prediction. Separate unknown from zero. Use shoulder, knee, ankle, calf, hip fatigue feedback. Outside hitter needs approach, jump, landing, overhead capacity, lateral shuffle, receive and repeated effort; no guarantee of smash speed or injury prevention. Schedule strength earlier in week, pre-match reduced or skip. Proposed windows per TIG: >72h normal if eligible; 48–72h evaluate; 24–48h no fatigue-heavy escalation; <24h light/rest; at exactly boundary choose more conservative window. Unknown time same/next calendar day -> conservative. Match changes invalidate approvals and trigger plan review. Post-match evaluate symptoms/recovery before heavy training. Avoid treating court exposure as resistance sets.
Plyometrics: landing skill before extra jumps; eligibility requires no known limiting symptoms, current recovery, acceptable controlled landings self-report, stable surface/space, suitable footwear as applicable, current court exposure considered; no calendar-only promotion. Week >=5 earliest optional seed proposal (not clinical cutoff), first trial 2x3 low/moderate unweighted jumps + snap-down rehearsal, 1 day/week, no mandatory progression. After >=2 comparable tolerable exposures and approval, optional +1 set of 3 or replace with approach jump, not both volume and intensity together; proposed cap 12 additional contacts/week in initial cycle, revise only after review. Track snap-down landing rehearsals separately from actual airborne contacts. Stop for pain, unstable landing, marked fatigue, loss of quality, dizziness; urgent symptoms stop all. No weighted jumps/depth jumps in beginner seed. If unknown volleyball exposure or recovery, no positive jump escalation. Surface clearance and space requirements in content. Agility step/shuffle before bounds; no overloaded complex ballistic drills.

## 9. Periodization and continuation
12-week seed provides adaptation (1–2), foundation (3–4), hypertrophy (5–8), athletic development (9–12) as review windows, not time-based unlock. Phase exit proposed: >=2 recent valid comparable sessions for priority movements, consistent tolerable exposure at current volume, good self-reported technique, recovery and no active restriction for affected work; incomplete evidence => continue or reduce, user approval for phase transition. No arbitrary adherence percent or automatic promotion to intermediate. Progress separately per variant, retain stable successful movements. At end cycle reassess goals, equipment, schedule, adherence, symptoms, reps/load/quality, volume, sport tolerance; offer repeat, maintain, deload or next tailored cycle. User approval L2; no new phase changes applied to past sessions. Training interruption >=7 days prompts reassessment; longer absence or illness may require reduced familiarization, not predetermined recovery timeline. No medical clearance. Possible plateau requires >=4 comparable sessions without improvement in relevant metrics; investigate constraints, do not trigger random exercise rotation.

## 10. Domain requirement register
All Must unless stated; tests in TD acceptance.
| ID | Requirement |
|---|---|
| TD-001 | Stable family/variant/version and aliases; comparable history |
| TD-002 | Hierarchical muscle groups and unique-set rollups |
| TD-003 | Explicit primary/secondary/stabilizer/unknown roles |
| TD-004 | Movement pattern coverage and honest gaps |
| TD-005 | Exercise metadata, safety, equipment, instructions, provenance and review status |
| TD-006 | Dynamic per-mode prescription/actual fields and canonical units |
| TD-007 | Unilateral side-level records, partial and skipped states |
| TD-008 | Direct/indirect/stabilizer/conditioning distinct; warm-up exclusion |
| TD-009 | Mode-specific metric calculation; no mixed units |
| TD-010 | Calendar/rolling week windows with stored local day |
| TD-011 | Configurable per-variant reps, RIR, rest and purpose |
| TD-012 | Phase-aware double progression and D2 eligibility for L1 proposed |
| TD-013 | No automatic load/volume/variant increase; approval/revalidate |
| TD-014 | Cumulative dose budget, no simultaneous load/set escalation |
| TD-015 | Recovery-aware deload and plateau suggestions (plateau Should) |
| TD-016 | Time estimation incl. unilateral/rest/setup and safe prioritization |
| TD-017 | Scheduling conflict/missed session handling |
| TD-018 | Equipment feasibility incl. shared inventory and dynamic suitability |
| TD-019 | Explainable substitute with hard filtering and new baseline |
| TD-020 | Push-up board variant, height/grip and no fictitious external load |
| TD-021 | Sport exposure separate, unknown handling, session RPE |
| TD-022 | Match windows, boundary and unknown-time rules |
| TD-023 | Skill-gated low-volume plyometric progression with approval |
| TD-024 | Shoulder/knee/ankle conditioning, not medical therapy |
| TD-025 | Phase transition review, not automatic calendar promotion |
| TD-026 | Repeat/maintain/deload/new-cycle proposal after week 12 |
| TD-027 | Reassessment after absence; no make-up workload |
| TD-028 | Evidence mapping, versioned rules, license and content review |
| TD-029 | Immutable target snapshots and factual corrections |
| TD-030 | Deterministic safe fallback and reason codes |
| TD-031 | Offline core operation and no personal data in public repo |
| TD-032 | Program seed time/load/volume validation before approval |

## 11. Business rule register
| ID | Rule / outcome | Evidence or policy |
|---|---|---|
| TBR-001 | Safety hold overrides all progression and substitutes | TIG, E-P01 |
| TBR-002 | Unknown metadata/safety -> no escalation | E-P01 |
| TBR-003 | Variant change -> reset comparable baseline | E16, E-P01 |
| TBR-004 | Deduplicate group and parent totals | E03, E-P02 |
| TBR-005 | Exclude warm-up/conditioning from hypertrophy count | E-P02 |
| TBR-006 | Both sides required for paired complete set | E-P02 |
| TBR-007 | Mode-specific tonnage only | E-P02 |
| TBR-008 | D2 valid recent comparable sessions, RIR sufficient -> L1 +1 within range | E05/E06, E-P01 |
| TBR-009 | All ceiling sets twice, RIR >=3, safe attainable increment <=10% -> L2 load proposal | E01/E10, E-P01 |
| TBR-010 | New sets or recent conflicting session -> hold load | E-P01 |
| TBR-011 | Set increase within exercise and weekly budget, approval | E03, E-P01 |
| TBR-012 | No forced failure, respect phase minimum RIR | E01/E05/E06 |
| TBR-013 | Rest or technique insufficient -> reduce/hold not hurry | E07/E15 |
| TBR-014 | Over time budget -> drop optional demand first, approval for plan | E-P03 |
| TBR-015 | Missed session -> no stacked automatic volume | E-P03 |
| TBR-016 | Unattainable/shared unsafe configuration -> exclude | E-P01 |
| TBR-017 | Substitution partial match labeled, no safe candidate -> gap | E16/E-P03 |
| TBR-018 | Push-up variation -> record own metric, no body-mass tonnage | E17/E-P02 |
| TBR-019 | Unknown sport load -> no jump escalation | E13/E-P04 |
| TBR-020 | Match near or changed -> restrict/revalidate | E13/E14/E-P04 |
| TBR-021 | Landing prerequisite then quality-first unweighted jump | E12/E-P04 |
| TBR-022 | Pain/fatigue/unstable landing -> stop relevant work | E14/TIG |
| TBR-023 | Phase dates only review windows; explicit approval | E08/E-P01 |
| TBR-024 | Week 12 -> reassessment not forced upgrade | E08/E-P01 |
| TBR-025 | >=4 valid comparable sessions no improvement -> possible plateau, assess causes | E16/E-P01 |
| TBR-026 | Repeated fatigue -> deload proposal; reassess after | E11/E-P01 |
| TBR-027 | Corrections invalidate future recommendations not old decisions | TIG |
| TBR-028 | Never use sport AU as clinical risk cutoff | E13/E14 |
| TBR-029 | Unreviewed media/variant not eligible for automatic program | E-P05 |
| TBR-030 | Full-body coverage gaps shown, not solved by forced volume | E01/E04/E-P03 |

## 12. Pending decisions and release gates
Training Domain v0.3 approved as discovery baseline; numerical policies are conservative product defaults, not clinical validation; professional content review, actual equipment specs and injury constraints collected privately, time estimates tested, evidence claims verified to full-text where needed, exercise library reviewed with asset licenses. No implementation, benchmark, APK/IPA or completed QA. Next: Exercise Knowledge Base Governance (stable catalog, per-exercise instructions/media and review workflow).