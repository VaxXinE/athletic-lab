# Approval, volleyball and recovery — Phase II
Design only. Training approval distinct from native authentication. No clinical clearance.
## State machine
```mermaid
stateDiagram-v2
 [*] --> Generated
 Generated --> Pending
 Pending --> Accepted
 Pending --> Declined
 Pending --> Deferred
 Pending --> Superseded
 Pending --> Expired
 Deferred --> Pending
 Deferred --> Expired
 Accepted --> Applied
 Accepted --> Expired
 Accepted --> Superseded
 Applied --> [*]
 Declined --> [*]
 Superseded --> [*]
 Expired --> [*]
```
Generated candidate immutable; pending offered; modification creates linked new proposal, original superseded, revalidate and new approval. Deferred no change, fresh eligible review to pending; decline suppress same unchanged proposal; meaningful context change may create new ID, terminal state not resurrected. No response no L2 mutation. L1 internal auto-authority event (not fabricated user acceptance), same transaction; L0 no target write; L3 hold immediate. Proposal old/new target/delta, stable ID, variant/plan/review refs, policy/algorithm/catalog versions, reasons, sufficiency, generation time, dependencies, authority, events and applied revision. Exact expiry duration unspecified; stale readiness, changed dependency or past applicable target expire/review. No arbitrary expiry timer. Fingerprint canonical context/action excluding volatile timestamp/ID, minimal sensitive copies; user deletion applies. Undo future compensating L2 only.
Application authorized service context -> maintenance gate -> serialized transaction -> receipt lookup same intent -> revision/dependency check -> fresh safety/effective batch re-evaluation -> exact approval binding -> atomic target/event/review delta/receipt. Mismatched payload same operation conflicts. All-or-nothing batch proposed; failed batch offer smaller new explicit approval. L1 consumes evidence once, require new valid comparable evidence at new target; stale context no write. No independent cross-module commit.
## Match decision table
| Time until nearest relevant match | Outcome |
|---|---|
| >72h | Normal only if other gates pass |
| >48h to <=72h | Assess, no unreviewed positive change |
| >24h to <=48h | No fatigue-heavy escalation |
| 0–24h inclusive | Light/rest |
| Unknown time same/next local day | Light/rest proposed conservative |
| Unknown later/conflicting | Hold relevant escalation if timing unclear |
| In progress/recently completed | Reassess post-match symptoms/recovery, no elapsed clearance |
Most restrictive relevant known/unknown event wins. No fabricated midnight. Extra/changed match invalidates dependent approvals. Important-match preference can tighten, never relax. Friday light no positive escalation regardless distance. Region fatigue shoulder/knee/ankle/calf/hip, explicit normal/caution/restricted/urgent/unknown. No weighted readiness or injury score. Sport AU=seconds/60*RPE if both known, not clinical cutoff; no inferred jump counts/calories. Actual and estimated contact provenance distinct; unknown != zero. Exposure confidence review pending.
## Plyometric decision table
| Condition | Outcome |
|---|---|
| Week<5, landing prerequisite, current recovery, surface/space, skill or exposure missing | No extra jump prescription |
| Pain, unstable landing, marked fatigue, quality loss or dizziness | Stop relevant work; urgent symptoms stop all |
| Week>=5 and reviewed eligible content, known tolerable exposure, normal and time/sport fit | Optional L2 2x3 low/moderate unweighted one day/week |
| >=2 comparable tolerable exposures and all gates | L2 +1 set of3 OR intensity/approach change, not both |
| Extra planned >12 contacts/week initial cycle | Reject; no makeup |
| Unknown exposure/recovery | No positive escalation |
Snap-down rehearsal separate from airborne contacts. Actual above cap recorded flagged, hold future extras/reassess. No weighted/depth jumps. Warmup/conditioning reviewed, not medical therapy. No calendar-only unlock or guaranteed injury prevention.

[TF07 domain-first review](../feasibility/EG02_TF07_DOMAIN_GOVERNANCE.md) preserves match boundaries and approval hierarchy; exact recency/expiry, review scope and interruption/deload candidates remain open. TF12 jump tracking descriptive only, never automatic jump eligibility.
