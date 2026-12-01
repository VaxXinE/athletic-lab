# CI/CD and repository protection architecture — design only
No workflow YAML, runner, CI execution, settings change, release build or publication. Existing rulesets historical [] not proof no branch protection; live admin state unverified. User approval required before repo admin/settings, spending, account, signing or release. Public repo: synthetic fixtures only. 
```mermaid
flowchart TD
 A[Untrusted PR] --> B[Read-only validation no secrets]
 B --> C[Human review and protected merge]
 C --> D[Trusted source SHA validation]
 D --> E[Unsigned build and QA candidate]
 E --> F[Approved immutable RC source and inputs]
 F --> G[Isolated owner-authorized signing]
 G --> H[Signed artifact verification on devices]
 H --> I[Quality gates G01-G10]
 I --> J[Explicit personal distribution approval]
```
## Stage contracts
| ID | Trigger/lane | Checks and outputs | Privileges / trust |
|---|---|---|---|
| CI01 | PR | docs/trace/schema/content diff, formatting/analyzer, unit, contract, fixture, secret scan | read-only token, no secrets, ephemeral runner, no public PR on sensitive self-hosted |
| CI02 | trusted reviewed main | full shared test, SAST/SCA/license, dependency lock and reproducibility inputs | minimal read, no signing |
| CI03 | separately authorized trusted integration | native test builds, emulator/simulator, migration, property/fuzz, sanitized reports | isolated synthetic environment, no real data |
| CI04 | protected RC selection | verify source SHA, reviewed lock/toolchain, content/rights, SBOM and provenance plan | no tag or release without owner gate |
| CI05 | trusted clean build | actual Android/iOS outputs, binary SBOM, native provider/ABI/manifest review, unsigned artifact digest | pinned inputs, clean worker; never promote PR artifact |
| CI06 | owner-authorized isolated signing | verify exact approved source/artifact and provenance; sign via owner custody | scoped keys only here, no untrusted checkout, no logs of secrets |
| CI07 | signed RC verification | physical matrix, parity, native security, migration, benchmarks and final digest | controlled device access, no publishing |
| CI08 | explicit release promotion | G01–10 evidence, signer/digest, sanitized manifest, supported route | least privilege publication only after owner action |
No automatic deploy on merge/tag. If local owner build preferred, same evidence and clean reviewed environment, no false hosted CI attestation. Signing changes artifact digest; bind pre-sign input and final digest, verify final package. If final signed RC differs from tested, invalidate relevant evidence and retest. 
## Trust boundaries and safeguards
PR code/metadata untrusted, no privileged pull_request_target/workflow_run executing fork checkout or artifact; use plain pull_request read-only; avoid script interpolation, treat PR text as data, restrict caches and artifact extraction, never restore untrusted caches into signing, no long-lived self-hosted PR worker. Pin third-party actions full commit SHA, verify publisher/source, nested dependencies and runner/toolchain digest where supported; review hooks/scripts before execution, explicit network allowlist where feasible; no uncontrolled download at build. GitHub action lockfile feature availability check later, not assumed. Token default read-only; explicit per-job permissions, OIDC only where attestation or authorized service requires, no broad PAT. Secrets only scoped environment or offline local custody; ephemeral keychain/workspace, no output or uploaded secrets, verified cleanup. No persistent signing key on shared runners. Avoid unreviewed third-party signing action. 
Repository governance proposals: MFA/passkey, least privilege app/collaborator, main and release tag ruleset (no force/delete; PR and required checks), independent sensitive review where available, actual CODEOWNERS only when assigned, solo owner documented review never fake independent approval. Enable secret scanning/push protection/alerts where available after permission; verify ruleset enforcement and bypass actors. Workflow change requires review. No claims enabled. Public artifacts must be sanitized, access and retention reviewed, no actual devices/keys/health data, no private logs. 
Refs: [GitHub secure use](https://docs.github.com/en/actions/reference/security/secure-use), [pull_request_target](https://docs.github.com/en/actions/reference/security/securely-using-pull_request_target), [artifact attestations](https://docs.github.com/en/actions/how-tos/secure-your-work/use-artifact-attestations). 
