# Feasibility verification plan — separately authorized only
Preserve FS-01–08 from TECHNOLOGY_FEASIBILITY.md. No spike executed, no scaffold or package installation. ARD-008 design approval does not authorize these. Owner may authorize narrowly scoped synthetic experiments separately after reviewing this plan, including tools/device/expense/signing limits; CI and release build require separate permission. No real data, no production secret, no app implementation in spike. Throwaway isolated workspace/branch candidate, reviewed scripts/dependencies, retain redacted evidence and proposed ADR update, never promote spike code automatically.
| Step | Original FS | Depends | Experiment and pass oracle | If fail / evidence |
|---|---|---|---|---|
| FV01 | FS-01 | owner approval | Private actual devices, OS patch/ABI, Mac/Xcode route, budget, reviewer access | route alternatives, no purchase |
| FV02 | FS-08 | FV01 | exact source/license/lock, native binary provenance, reviewed toolchain | reject unknown package/hooks; record hashes |
| FV03 | FS-02 | FV02 | minimal synthetic encrypted provider on both OS, canary correct/wrong key, DB/WAL/temp encryption, native source patch, 16KiB | compare candidate or native adapter; no plaintext |
| FV04 | FS-03 | FV03 | separate DEK/KEK/meta/auth, lock/enrollment/credential, scoped native proof; controlled generation/barrier publication fault cases | redesign protocol; preserve sole copy |
| FV05 | FS-04 | FV03/04, wire candidate reviewed | standard + full independent CV-009 vector, strict bounds/hostile authenticated input and cross-platform logical backup readback | revise suite/schema explicitly, no weaker crypto |
| FV06 | FS-05 | FV03/05 | valid representative workload, KDF/AEAD memory, durable save/queries and storage; PB boundaries | optimize/renegotiate targets, no safety relaxation |
| FV07 | FS-07 | reviewer/rights permission | small synthetic content/media sample and approved quality, alt and byte size | revise art pipeline, no unreviewed prescription |
| FV08 | FS-06/08 | FV02–05, separately authorized build/signing | actual native manifest/entitlements, OS backup/transfer, zero egress, supported synthetic install/update route | block compatibility or redesign; no bypass |
FV08 signed build and any actual signing account/CI execution explicitly out of current scope and not implied by later spike authorization. Determine limited unsigned/test build boundaries in authorization. 
Evidence package per experiment: hypothesis, approved scope, exact source/input versions, device pseudonym/OS, synthetic fixture hash, procedure, measured output, expected/actual, pass/fail/blocked, limitations, residual risk and reviewer. Abort if secret/private data, unsupported dependency, scope/cost overrun, unsafe hardware or destructive action. After evidence owner selects exact technical ADRs, updates schema/wire/test plan, re-estimates effort; no automatic production implementation.

## Operational planning update
ARD-008 approved 2026-12-01, no executable authority. [Detailed execution plan](../feasibility/READINESS_AND_EXECUTION_PLAN.md) and [FV specifications](../feasibility/EXPERIMENT_SPECIFICATIONS.md) distinguish read-only review, synthetic host harness, native development builds and later signed-release checks. FV08 part B remains release-gated. All FV/FS not run.
