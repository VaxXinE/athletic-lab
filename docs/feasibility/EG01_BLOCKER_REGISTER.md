# EG01 blocker register — 14 open planning blockers
These are feasibility blockers, not confirmed vulnerabilities. Existing 25 risks (24 open), 40 threats and 20 TF decisions unchanged. All statuses OPEN; no trial or freeze gate passed.
| ID | Blocker | Severity to planning | Evidence required / next action | Trace |
|---|---|---|---|---|
| EB01 | Owner Android/iPhone/patch/page size unknown | High | coarse actual inventory and physical classes | TF01,FE001 |
| EB02 | Mac/Xcode/host resources unknown | High | actual compatible host and access; no procurement implied | TF01,FE002 |
| EB03 | Budget, lab and qualified reviewers unknown | High | approved limits, access and independent review | TF20,FE004 |
| EB04 | Actual Android/iOS install/renewal eligibility | High | private route capability, policy recheck; no account/signing | TF18,FE003 |
| EB05 | Exact dependency graph/SDK/package archive identity unresolved | High | read-only source and archive metadata review, scoped resolver later | TF02,FE005 |
| EB06 | sqlite3 default plaintext and external link modes | Critical design gate | explicit provider config and later runtime fail-closed evidence | TF03,FE006 |
| EB07 | SQLite3MC 2.7.0 changelog vs 2.7.1 source recipe | High | exact attested source and actual binary probe, cipher/rekey review | TF03,FE007 |
| EB08 | SQLCipher Android OpenSSL 4.1.0 advisory applicability | High | exact source config/patch, advisory-by-advisory reachability; patched artifact candidate | TF03,FE007 |
| EB09 | Native provenance / mutable upstream workflow and cache | High | verified actual digests, trusted source+builder attestations/SBOM, review scripts and source archives | TF02/03/15,FE006/007 |
| EB10 | Crypto backend independence and CV-009 incomplete | High | exact source, production profile oracle, independent library vector and resource proof | TF08/09,FE008 |
| EB11 | State/navigation transitive graph and lifecycle proof | Medium | source review, minimal alternatives, separate guarded harness approval | TF10,FE005 |
| EB12 | Native permissions/file export/ABI proof pending | High | native adapter and scoped device test, no generic auth bool | TF04/10/16,FE002 |
| EB13 | Repo protection unreadable / source license undecided | High | owner sanitized evidence, license decision; no admin changes | TF15/17,FE004 |
| EB14 | R17, exact contracts and optional scope still open | High | EG02 separate permission, semantic review and provisional schema/wire | TF06/07/08/19,FE008 |
No numeric risk reduction from this research. Resolve read-only evidence gaps or explicitly document permitted residual before requesting trial; never waive mandatory safety/privacy. Exact selected versions not approved. EG01 partial, EG02 separately authorized. No actual software tests, installed dependencies or code.


2026-12-01: EB14 clarification: TF12 scope approved, DG01–08 provisional approved, 259 ARQ and164/116 product/rule analyst reviews delivered; exact registry and independent QA pending. All14 EB OPEN. [Closure review](CONSOLIDATED_BLOCKERS_AND_EXIT_ASSESSMENT.md)


2026-12-01: All14 EB OPEN; TF12 scope and TC-D01–08 provisional directions approved, exact evidence routing documented. No trial or source clearance inferred. [Readiness review](GATE_EVIDENCE_READINESS_MATRIX.md)
