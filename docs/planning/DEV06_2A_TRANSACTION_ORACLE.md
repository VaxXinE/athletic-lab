# DEV06.2A WP02 — Exact transaction tuple and independent oracle candidate
2026-12-02; 870ac401bf75d0695a63d97ab090d7e1b9b03b1e. Manual reference states derived from contract, not adapter results. Independent reviewer approval pending; no oracle execution. FE-012 / ARQ-062/075/092. All relations listed, ordered as WP01. Constants g=g1,s=s1,x=set1,t=t1,m=unilateralExternal,day=2026-01-01,marker=AL-HARNESS-CANARY-01,u=SQL NULL. observed_ms=1000 is synthetic relative tick (not UTC); day explicit calendar label. B1–B3 and D1–D3 defined WP03 (exact bytes and digest expression; digest not computed). Commit ticks 2000/3000/4000.
| Relation | A0 pre-partial | A1 after op1 |
|---|---|---|
| h_meta | (g,0,0,marker) | (g,0,1,marker) |
| h_session | (g,s,active,0,0) | (g,s,active,0,1) |
| h_set | (g,s,x,t,m,day,1000,pending,u) | (g,s,x,t,m,day,1000,partial,1) |
| h_actual | empty | (g,s,x,1,partial,day,1000,2000,true) |
| h_component | empty | (g,s,x,1,lg,5000); (g,s,x,1,lr,12); (g,s,x,1,rg,u); (g,s,x,1,rr,u) |
| h_draft | (g,s,x,d1,5000,12,u,u) | empty |
| h_intent | (g,op1,0,s,x,D1,B1,pending) | (g,op1,0,s,x,D1,u,settled) |
| h_timer | (g,s,idle,u,u,u) | unchanged |
| h_projection | (g,s,fresh,0) | (g,s,stale,0) |
| h_receipt | empty | (g,op1,0,D1,s,x,1,1) |
A2 = A1 plus draft (g,s,x,d2,5000,12,5000,10) and intent (g,op2,0,s,x,D2,B2,pending). Staged operational setup, not tested command. A3 after op2:
- meta revision=2; session counts=1 complete/0 partial; set complete/current_rev=2.
- rev1 is_current=false; append actual (g,s,x,2,complete,day,1000,3000,true); append four components (g,s,x,2,channel,value) lg=5000,lr=12,rg=5000,rr=10.
- draft empty; op2 settled/bytes=u; timer (g,s,armed,x,2,90); projection unchanged stale/0; append receipt (g,op2,0,D2,s,x,2,2). All other values unchanged.
A4 = independently seeded A3 with session finished, timer idle/null/null/null, meta revision=3, projection fresh/3, new pending intent (g,op3,0,s,x,D3,B3,pending). This setup represents prepared finished session; finish and projection rebuild not tested here.
A5 after op3:
- meta revision=4; set current_rev=3; rev2 is_current=false; append (g,s,x,3,complete,day,1000,4000,true); append four components rev3 lg=5000,lr=13,rg=5000,rr=10. Original revisions retained.
- op3 settled/bytes=u; projection stale/3; append receipt (g,op3,0,D3,s,x,3,4); timer idle, draft empty, session counts and all other rows unchanged.
## Exact command result oracles
| Case | Input | Expected complete state | Caller |
|---|---|---|---|
| O1 | A0 B1 | A1 | applied rev1/commit1 |
| O2 | A2 B2 | A3 | applied rev2/commit2 |
| O3 | A4 B3 | A5 | applied rev3/commit4 |
| O4 | A5 B1 | A5 | replay rev1/commit1, effective rev3 |
| O5 | A5 B2 | A5 | replay rev2/commit2 |
| O6 | A5 B1 with lr changed to 13 | A5 | conflict |
| O7 | A0 B1, revoked fixture access | A0 | locked, zero receipt lookup |
| O8 | A0 B1 with epoch=1 | A0 | stale_context, zero lookup |
| O9 | A0 B1 with generation=g2 | A0 | stale_context, zero lookup |
| O10 | A0 B1 with op=op9, expected global rev=1 | A0 | stale_context, no staging |
| O11 | A2 B2 with op=op9, expected set rev=0 | A2 | conflict, no staging |
| O12 | A2 B2 with op=op9, lr=99 | A2 | conflict, no staging |
| O13 | A4 B3 with op=op9, lr=12 (no-op) | A4 | validation, no staging |
| O14 | A3 B2 with op=op9, expected global/set rev=2 | A3 | conflict, no staging |
| O15 | A4 B3 with op=op9, rr=~ | A4 | validation, no staging |
O10–15 are preflight rejection specimens on a fresh copy; no durable staging of rejected commands. Authority/namespace, existing receipt lookup, current revision, set/semantic eligibility, and draft/intent binding in that order; no missing-draft check may mask terminal/no-op/known-mask checks. Additional in-transaction revalidation required after valid staging. Exact independent race setup: take A2, stage second pending op9 with canonical bytes equal B2 except op=op9 (digest D9); same draft and expected revisions. Serialize writers; force op2 first. Expected A3 plus unchanged pending op9 row, no second receipt or revision; op9 rejected stale_context. If op9 first is separately authorized, mirror op IDs in result, not two commits. Pending losers preserved for explicit disposition, no auto retry or pruning. 
## Comparison procedure
Independent inspector reads all ten relations with a consistent transaction, binary ASCII PK ordering, typed NULL and digest bytes; compare entire reference tuple plus counts, constraints, exact one-current, receipt references and separate effective query. Compare caller result and redacted instrumentation: before admission zero lookup, no mutation/notification on replay/rollback; one revision notification per authoritative commit when authorized, private response concealed if locked. No repair or expected output from adapter. Reopen authorized verified store after fault; only pre or post tuple, no mixed state. If identity/key/integrity/recovery uncertain remain recovery/unknown, never known absent. Check staged pending intent survives process death before retry. Independent QA must confirm schema, byte literals/digests, fault offsets, fixture setup and expected outcomes before trial. Independent oracle author/reviewer not yet assigned; not a completed validation or runtime test.