# Master verification plan — Phase VII
All tests planned, zero executed. 839 existing scenarios/checks preserved, possible overlap. New Phase VII cases supplement, not replace. Source 77de06ace1df46ce9df94b06c214143a3c5d67e8. No original legacy ID definitions invented.
| Suite | Source | Count | Primary verification focus |
|---|---|---:|---|
| Discovery | [source](../../docs/discovery/MASTER_TRACEABILITY_MATRIX.md) | 389 | Product behavior, governance, content, data, security, release; reconcile at case level |
| Foundation | [source](../../docs/qa/ARCHITECTURE_FOUNDATION_ACCEPTANCE.md) | 20 | Dependency boundaries and design/feasibility |
| Domain | [source](../../docs/qa/DOMAIN_DETERMINISTIC_FIXTURES.md) | 87 | Pure unit/decision table/property |
| Persistence | [source](../../docs/qa/DATABASE_ACCEPTANCE.md) | 72 | Provider integration/fault/migration |
| Native security | [source](../../docs/qa/NATIVE_SECURITY_ACCEPTANCE.md) | 58 | Native physical device/crypto/hostile import |
| Application | [source](../../docs/qa/APPLICATION_STATE_ACCEPTANCE.md) | 99 | Use-case/widget/native lifecycle/E2E |
| Content analytics | [source](../../docs/qa/CONTENT_ANALYTICS_ACCEPTANCE.md) | 114 | Content review/math/query/benchmark |
CV-001–010 crypto fixture definitions are referenced by SAT, not additional executed scenarios. Phase VI benchmark/metric IDs similarly not separate count. Case-level granularity of source IDs preserved; exact individual implementation test mapping remains Phase VIII/implementation after permission. 
## Execution schedule after authorization
- Design freeze gate: verify scope, contract crosswalk, source evidence, technical decisions, outstanding FS-01–08. No code until separately authorized; feasibility evidence must be explicit and synthetic.
- Every change: affected unit/contract/fixture, static checks, content/lockfile change review, security and migration impact analysis. Mandatory baseline quick suite on trusted/untrusted PR context without secrets.
- Trusted integration cadence candidate nightly/on demand: property, encrypted provider integration, widget, regression, migration and fuzz; cost/runner approval first. No production signing material.
- Release candidate: all applicable Must tests and applicable enabled Should, complete safety/negative/boundary suite, physical native device matrix and cross-platform interoperability, independent review and PB benchmarks. Re-run impacted tests after change; a changed signed digest cannot inherit final-device evidence blindly.
## Case execution record (template only)
case ID; source requirement/rule/ADR and gate; test level; initial state and exact inputs/fixture seed; expected oracle; observed result; status; app/source SHA, schema/catalog/policy/algorithm/provider and native source ID; OS/device pseudonym and build mode/artifact digest; timestamps and runner identity; sanitized evidence hash/location; defect/risk; reviewer and expiry/revalidation trigger. No personal data, secrets, private paths or actual identifiers in public artifacts. Logs redacted by allowlist, not screenshots of actual profile. Private evidence access restricted; public summary only.
## Requirement and defect workflow
Atomic requirement -> source grouped/detailed trace -> oracle -> actual test implementation ID -> execution artifact and result -> gate. For affected source changes, select transitive dependent domains, persistence, security, content and platform cases; review selection manually for safety/crypto/migration and run full critical suite. A failed requirement cannot be closed by different green tests. No claim full implementation coverage until every applicable row reconciled (R17 open). Maintain mapping of duplicate cases instead of inflating coverage. Missing evidence = blocked/not run. Gate owner may reject even if automated checks green. 
Release G01–10 inherited; see RELEASE_QUALITY_GATES.md. Separate design acceptance from executable QA, synthetic feasibility, real-data pilot and signed stable release. No release test performed.
