# Release quality gates — Phase VII refinement
Existing G01–10 retained, all UNVERIFIED; this design approval does not pass any software release gate. Roles proposed, people/availability not assigned. 
| Gate | Subject | Proposed evidence owner | Required release evidence | Status |
|---|---|---|---|---|
| G01 | Design/UX approval | Owner + architect | Approved PRD/ARDs, reconciled requirements, UX review and separately authorized feasibility/implementation | Not verified |
| G02 | Mandatory parity | QA + owner | F01–17 executed trace both platforms; enabled Should verified or explicitly deferred | Not verified |
| G03 | Content and safety | Qualified exercise professional + domain QA | ≥60 reviewed incl used seed/regressions, rights, all safety boundaries, engine >=90% lines | Not verified |
| G04 | Durability/recovery | Data engineer + QA | Encrypted provider, atomic receipts, all relevant FI/migrations, cross-platform restore, deletion barrier | Not verified |
| G05 | Security/privacy | Independent security reviewer | 24 control applicability/evidence, threats, native auth/key/OS exclusions, zero egress, no high/critical exploitable | Not verified |
| G06 | Performance/UX | QA + owner | PB budgets and device matrix, usability, accessibility, no weakening controls | Not verified |
| G07 | Supply chain | Release engineer/security reviewer | Admitted pinned dependencies, actual binary SBOM/provenance, signer/digest and clean build review | Not verified |
| G08 | Distribution/rights | Owner + release/rights reviewer | Actual supported install/update/renewal both platforms, rights/license and policy, approved costs | Not verified |
| G09 | Risk and owner | Owner + independent reviewers | No unresolved safety or high/critical exploitable risk, explicit accepted permissible residuals, exact artifact approval | Not verified |
| G10 | Maintenance | Maintainer + owner | Support/incident/sunset and renewal/update/recovery plan, responsibilities and sanitized notes | Not verified |
## Promotion boundaries
Design draft -> owner approved architecture direction -> explicit final design review and separate permission for synthetic feasibility -> feasible stack/contract freeze -> separately authorized implementation -> synthetic alpha -> protected beta/personal pilot only after applicable security/durability/safety/content gates -> signed RC -> stable personal release only after G01–10 and explicit owner authorization. No real data in synthetic stage. A pilot is not a way around mandatory safety/privacy or professional review. Public store release separate decision. Android-only alpha possible, not cross-platform stable. 
## Evidence contract
Gate packet ties exact source, app build, platform, signed artifact digest, provider native source, schema/catalog/policy/algorithm, test IDs and actual results, known issues, independent reviewer and date. No count-only proof, no planned case marked passed, no mock evidence standing in for native, no approval copied from older digest without impact analysis and required rerun. All release gates independently satisfied; no average score. Conditional N/A evidence and explicit Should deferrals; no silent Must waiver. No unresolved critical/high exploitable or safety risk. Medium/low residual risk time-bound documented owner acceptance after independent review, no bypass of mandatory requirement. Failed gate stops promotion; return to fix and rerun. 
Quality assurance exit for Phase VII = documented testing, security, platform, fault/migration, CI/dependency/build/signing, update and quality gate plan; structural trace checked; not executed. Phase VIII reconcile decisions, risks and grouped legacy requirements, exact technical freeze blockers; no automatic permission for spike/build/code. R17 remains open. 
