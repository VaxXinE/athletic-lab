# Phase III persistence decision register
ARD-002 approved 2026-12-01: deterministic safety-first domain baseline; DD-01–10 remain subject to owner/qualified review. ARD-003 proposed Revision-Based Relational Persistence with single coordinated writer, immutable target and explicit current actual revisions, protected generation recovery. ADR-005/009/010/012 design direction pending ARD-003, ADR-006 provider remains open.
| ID | Proposal | Gate |
|---|---|---|
| PD-01 | 40 candidate tables, STRICT and typed snapshots | Drift/provider compatibility, schema review |
| PD-02 | Stable opaque logical IDs, generation-scoped local revision tokens | Exact encoding and wire contract Phase IV |
| PD-03 | Current flag partial unique + full actual revision | Transaction and semantic checks |
| PD-04 | WAL+FULL candidate, patched native source admission | Verify provider native patch, encryption and measured durability |
| PD-05 | Single write owner, receipt and semantic effect idempotency | Queue/fault/replay tests |
| PD-06 | Stable review budget, no offset, explicit week; unknown budget holds positive additions | DD-04 reset semantics review |
| PD-07 | Stage generation migration and restore, matching key | Native atomic publication protocol Phase IV |
| PD-08 | Deletion commit forbids old rollback, pending cleanup | Privacy/recovery independent review |
| PD-09 | Bounded protected logical snapshot, portable exclude local operational fields | Exact serialization/crypto Phase IV |
| PD-10 | Index plan + revision projections | Phase VI query plans/benchmarks |
| PD-11 | Initial schema 1, forward migration only | Final schema freeze before implementation |
| PD-12 | Actual correction commit time separate from observed time | Explicit field now proposed in dictionary; verify UX |
All proposed, no software tests. R06/R08/R09/R16/R17/R18/R24 remain open. Architecture Phase IV after owner approval, native key/crypto/backup protocol and secure import design only. No implementation/spike.
