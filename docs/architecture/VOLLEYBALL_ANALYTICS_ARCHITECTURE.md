# Volleyball & recovery analytics — Phase VI
Domain governance unchanged. M06 owns sport facts and schedule; M08 descriptive queries, M07 authoritative safety/window rules. No clinical injury score, acute/chronic ratio threshold, readiness composite, workload-to-injury inference, automatic max effort or escalation. Unknown observed/estimated provenance separated.
| ID | Metric | Rule |
|---|---|---|
| MET21 | Sport participation | distinct completed sport events with current actual; scheduled/canceled/unknown separate |
| MET22 | Sport duration | sum known actual seconds, missing count, display minutes; no fabricated missing |
| MET23 | Session load AU | duration_s * RPE /60 exact rational, both known and actual; RPE 0–10; no estimated RPE substituted |
| MET24 | Period sport AU | sum exact numerators /60 of known complete operands; show coverage n_known/n_events and unknown; no zero aggregate if none known |
| MET25 | Contacts | actual observed vs estimated separate sums and unknown event count; no inferred from duration; zero explicit allowed |
| MET26 | Extra plyo contacts | planned approved extra airborne contacts vs effective actual extra contacts; warmup rehearsal snap-down not airborne; sport exposures separate; actual above cap flagged, no deletion/rewriting; unknown blocks escalation |
| MET27 | Region fatigue/readiness | chronological categorical observations and provenance for shoulder/knee/ankle/calf/hip; unknown retained; no numeric averaging or diagnosis |
| MET28 | Match proximity | captured evaluation instant vs known relevant start; display domain most restrictive rule result, unknown start no midnight, not a countdown if unknown |
| MET29 | Manual jump trend (Should) | same jump type, measurement method, surface, setup, effort context and unit mm; source manual/observed, no mixing reach, height and estimates; optional no forced max test |
RPE AU not calories, not direct strength volume, not clinical threshold. Period chart separate series observed/estimated/missing, no smoothing over missing. Match window >72h, >48–72h, >24–48h, 0–24h inclusive conservative per Phase II; unknown same/next local day light/rest candidate and other unknown timing holds relevant escalation. Friday light no positive escalation. Initial extra contacts ceiling <=12/week in initial cycle, optional earliest week5, 2x3 start when eligible, no auto progression; only M07 decides. Distinguish extra scheduled work, actual plyo and sport exposure; don't infer total if sport contact unknown. Correction invalidates chart/proposal; sport time changes invalidate future approvals. 
Storage refinement candidate: optional manual jump measurement under M06 (UC34), typed kind/value_mm, event or independent observation ref, method/context/provenance/time/local_day/revision; currently measurement M01 table could accommodate typed sport observation via explicit ownership or new M06 table after schema review. No schema count changed now; wire allowlist needs review, optional Should may defer. No platform sensor or health integration required. 


2026-12-01: TF13 reconciles sport metrics and optional manual jump context; no automatic progression authority or validated threshold. [Review](../feasibility/EG02_TF13_METRIC_ORACLE_RECONCILIATION.md)


2026-12-01: [FV06 review](../feasibility/FV06_PERFORMANCE_RESOURCE_FEASIBILITY_REVIEW.md) preserves MET21–29 exact units/coverage and observed vs estimated/unknown, bounded indexed access and no chart authority. No measured performance or independent sign-off.
