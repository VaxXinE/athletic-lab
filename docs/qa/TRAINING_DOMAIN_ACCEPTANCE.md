# Training domain acceptance — v0.3
All planned, not executed. Extend existing 55 scenarios. Synthetic data only. Test on pure domain rules later and integrate with device flows; no code in Discovery.
| Test | Given / when | Expected | Trace |
|---|---|---|---|
| DT-001 | Alias renamed | stable history ID | TD-001 |
| DT-002 | Same family, changed grip/ROM | no comparable evidence unless explicitly equivalent | TD-001,TBR-003 |
| DT-003 | Two child muscle tags same set | parent unique count | TD-002,TBR-004 |
| DT-004 | Primary/secondary/stabilizer present | separate buckets | TD-003 |
| DT-005 | Row/pullover only | vertical pull gap not hidden | TD-004 |
| DT-006 | Variant missing safety/media review | no automatic prescription | TD-005,TBR-029 |
| DT-007 | kg decimal converted | exact canonical grams, no float rounding drift | TD-006 |
| DT-008 | zero vs blank vs N/A | distinct storage and validation | TD-006 |
| DT-009 | unilateral left done, right not | partial set, preserve left | TD-007 |
| DT-010 | two sides completed twice | 2 exercise sets, 2 each side | TD-007 |
| DT-011 | warm-up and wall slide | excluded from hypertrophy work count | TD-008 |
| DT-012 | 3 floor press work sets | 3 direct chest, 3 indirect triceps, not 6 direct | TD-008 |
| DT-013 | 5+5kg x12 bilateral | 120 kg-reps | TD-009 |
| DT-014 | left 5x10 right 6x12 | 122 kg-reps, factual flagged if outside policy | TD-009 |
| DT-015 | bodyweight and carry | no fabricated external tonnage; separate units | TD-009 |
| DT-016 | local midnight and zone change | original day retained; week window labeled | TD-010 |
| DT-017 | planned warmup/work/cooldown | correct purpose-specific target/rest | TD-011 |
| DT-018 | RIR unknown or below phase min | no positive progression | TD-012 |
| DT-019 | D1 only, rep below ceiling | maintain/reduce, no L1 increase under proposed v0.3 | TD-012 |
| DT-020 | D2 valid, 10/12 reps and RIR adequate | L1 max +1 per eligible set, no actual edit | TD-012 |
| DT-021 | two ceiling sessions, available +5% | L2 proposal pending; not applied | TD-013 |
| DT-022 | 5kg -> next available 7kg | no load escalation | TD-018 |
| DT-023 | baseline zero external load | L2 new baseline not division by zero | TD-013 |
| DT-024 | add 1 set and load same exercise | reject simultaneous increase | TD-014 |
| DT-025 | batch +3 work sets/week | exceed proposed +2 cap; propose subset | TD-014 |
| DT-026 | 10 direct group sets plus proposal | review ceiling enforced, no auto expansion | TD-014 |
| DT-027 | >=4 sessions no rep/load/quality gain | possible plateau, investigate not forced substitution | TD-015 |
| DT-028 | load stable but reps improve | not plateau solely by kg | TD-015 |
| DT-029 | repeated fatigue and lower RIR | deload proposal, approval/recheck | TD-015 |
| DT-030 | unilateral and plate change time | both included in estimate | TD-016 |
| DT-031 | 56min session plus 8min power | remove optional demand or defer, preserve rest | TD-016 |
| DT-032 | budget too short for core | offer shorter approved plan or defer | TD-016 |
| DT-033 | Monday missed | Wednesday no automatic double workload | TD-017 |
| DT-034 | shared plates conflict | impossible configuration rejected | TD-018 |
| DT-035 | swing equipment rating unknown | no swing | TD-018 |
| DT-036 | replace floor press with push-up | different unit and baseline, explicit approval | TD-019 |
| DT-037 | no safe substitute | gap/skip, no false equivalence | TD-019 |
| DT-038 | shoulder pain with overhead press | safety restriction, no pain-bypass substitute | TD-019 |
| DT-039 | board grip/height changed | separate comparison key | TD-020 |
| DT-040 | board capacity unknown | do not prescribe unsupported board use | TD-020 |
| DT-041 | volleyball 90min RPE6 synthetic | 540 AU; no injury score | TD-021 |
| DT-042 | jump count missing | unknown not zero | TD-021 |
| DT-043 | exactly 24/48/72h match | more conservative boundary | TD-022 |
| DT-044 | next-day match no time | conservative, no invented hour | TD-022 |
| DT-045 | new match after approval | stale plan revalidation | TD-022 |
| DT-046 | week 5 but landing unstable | no jump unlock | TD-023 |
| DT-047 | first eligible extra jumps | L2 proposal 2x3, separate rehearsals | TD-023 |
| DT-048 | approved jump plus 12 contact cap reached | no additional escalation | TD-023 |
| DT-049 | unknown sport exposure/recovery | no positive jump progression | TD-023 |
| DT-050 | conditioning logged | not counted as hypertrophy work; no injury-free claim | TD-024 |
| DT-051 | calendar week changes, missing evidence | no automatic phase change | TD-025 |
| DT-052 | cycle ends, user declines next | keep history, offer maintain/reassess | TD-026 |
| DT-053 | >=7 day absence | reassess without stacked volume | TD-027 |
| DT-054 | rule references missing evidence | fail content review, no claim of science | TD-028 |
| DT-055 | media license missing | not release-ready | TD-028 |
| DT-056 | correct historic reps | future recalculation, prior decision preserved | TD-029 |
| DT-057 | safety+performance conflict | safety wins, reason codes deterministic | TD-030 |
| DT-058 | first launch airplane mode | catalog, rules, seed and history available | TD-031 |
| DT-059 | seed proposes unsupported bench | validate fails, no prescription | TD-032 |
| DT-060 | B/C set template would jump volume | phase ceiling not automatic; enforce weekly cap | TD-032 |
| DT-061 | same inputs/policy/time | same decision and ordered reasons | TD-030 |
| DT-062 | intervening restricted session between two successes | no cherry-picking two prior successes | TD-012 |
| DT-063 | recent approval then new pain | invalidate and hold | TD-013 |
| DT-064 | review weekly volume using planned vs actual | separate totals, no phantom sets | TD-008 |

Release gates: 100% applicable safety cases and numeric boundaries pass, documented content/license review, actual equipment constraints verified, program time estimates measured on reference devices, offline and cross-platform testing. 64 new planned cases, 119 total when combined with prior 55 (overlap intentional for traceability; not 119 unique validated behaviors).