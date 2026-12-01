# EG02 — MET01–29 paper oracle candidate v0.1
2026-12-01; based on TRAINING_ANALYTICS_ARCHITECTURE and VOLLEYBALL_ANALYTICS_ARCHITECTURE at 67828ed7799f5265c7c054376694c5aac32b3ab1. Hand-derived synthetic examples, no fixture generator, program execution, measurement or independent QA approval. Exact counts are expected results, not tests passed. Metric version and original local day, effective actual revision, historical execution profile/purpose, known/unknown/N/A, query scope explicit. All examples assume authorized relevant source and reviewed eligibility unless stated.
| Metric | Synthetic input | Expected result / negative boundary |
|---|---|---|
| MET01 | complete resistance sets A,B; partial C; skip D; A corrected | 2 distinct effective complete sets, not 3 or 4 |
| MET02 | one complete bilateral pair? use unilateral pair A both sides, B left only | paired=1, left exposure=2, right=1, partial sets=1; don't count partial as pair |
| MET03 | L=5000g R=6000g shared reps=8 | 88000 gram-reps =88 kg-reps; missing right -> undefined, not 40 |
| MET04 | L=5000g x8, R=6000g x6 | 76000 gram-reps =76 kg-reps; partial only separate side work |
| MET05 | shared 12000g x10 | 120000 gram-reps =120 kg-reps; never split into sides |
| MET06 | same reviewed bodyweight profile 8 then 10 reps | 8,10 reps; changed support is separate context; no mass conversion |
| MET07 | left duration 20s, right 25s | separate 20/25s; unknown duration undefined; no elapsed inference |
| MET08 | 10000g carry 30s; 10000g carry 20000mm | two different modes, mass/time vs mass/distance, no combined scalar |
| MET09 | same profile fixed reps 8: load 5000g then 6000g | two points; changed grip/rest required context isolates; phase-light separate |
| MET10 | old 8 new 10 same metric; old 10 new 8 | +25%, -20%; old=0 or unlike unit -> undefined |
| MET11 | left 8 right 10; both zero | 20%, right larger; both zero undefined, not diagnosis |
| MET12 | known RIR 2,3,4,5; one unknown | median 3.5; coverage 4/5; unknown not 0; RIR upper bound open |
| MET13 | 2 completed, 1 missed, 1 partial, 1 pending today, 1 canceled source, 1 optional; effective rescheduled target counted once | candidate retrospective 2/4=50%, pending 1 shown separately; zero denominator undefined; exact close/lineage semantics EC01 open |
| MET14 | one set maps primary to two children of parent P | parent direct count 1; historical mapping; partial excluded |
| MET15 | same set maps secondary and stabilizer under P | each role column 1, no sum/equivalence to 2 work sets; separate union if enabled=1 |
| MET16 | 2 eligible row sets; unsupported vertical pull | row 2; vertical pull gap, not zero coverage claim or equivalent substitution |
| MET17 | 2 complete comparable nonflagged sets at fixed reps with same max load | earliest observed event then stable ID wins; corrected/deleted recompute; optional pending |
| MET18 | two same-unit known observations on successive days | two chronological points; unknown/not comparable excluded and disclosed; optional |
| MET19 | completed A, ended_partial B, active C | completed 1, ended_partial 1; C separate not completed; stable history pagination |
| MET20 | target 10 reps, actual 8; second set skipped | target/actual 10/8 and skip distinct; no fabricated completion or rewriting |
| MET21 | two completed events with current actual, one scheduled | 2 participation; scheduled separate; corrected revision not double-counted |
| MET22 | actual 1800s and unknown | known 1800s=30min, one missing; no total claim beyond known subtotal |
| MET23 | duration 1800s, RPE 7 | 210 AU; known RPE 0 gives zero, unknown undefined |
| MET24 | 1800s x7 and 2700s x4, third missing | 390 AU known subtotal, coverage 2/3; all missing undefined |
| MET25 | observed 12, estimated 9, unknown one, observed known zero | observed 12, estimated 9, unknown 1; no mixed total inference |
| MET26 | plan 6 extra contacts, actual 13, separate 4 snap-down rehearsal, sport unknown | planned 6, actual 13 flagged above initial cap; rehearsal separate; no auto escalation |
| MET27 | knee caution, shoulder unknown | separate categorical facts; no mean or numeric readiness |
| MET28 | match exactly 24h away plus other match 80h | conservative light/rest rule result; unknown start not countdown; display domain outcome |
| MET29 | jump 300mm and 320mm same method/profile; 350mm different method | comparable series 300,320; other separate, no forced max or inferred height; optional |
MET02 wording: bilateral external set is not a unilateral pair; count by execution mode. For MET12 use exact midpoint (7/2), display candidate one decimal only once; MET10 example -1/16*100=-6.25% -> -6.3% candidate half-away-from-zero, not freeze. MET13 prospective schedule and retrospective compliance distinct; pending candidate excluded until deadline/day close; completion on rescheduled effective occurrence counts once; missed remains missed, no makeup stacking. Ended_partial never complete. MET23/24 use exact numerator before dividing (no per-event rounding). All-known zero differs from no-known operands. 
Cross-cutting cases: correction of day invalidates both old/new day and dependent weeks; deletion revokes stale projection immediately; historical timezone not recalculated; superseded actuals excluded; overflow produces typed error, not wrapped integer; scope and metric-version mismatch no union; join components before taxonomy roles, dedup by set/parent/role. No cached result is progression authority. FE021 independent QA must author or verify oracle without copying production implementation, with exact eligibility and rounding decisions. TF13/14 open, no new acceptance-count claims.
