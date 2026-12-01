# Architecture foundation acceptance — planned
20 architecture checks, not software results and not added to the 389 product scenario count. Use synthetic data only; code/import graph and device tests deferred. Reviewers and devices not assigned. Each AF requirement has one planned oracle; overlaps with existing tests intentional.
| ID | Requirement | Expected evidence |
|---|---|---|
| AFT-001 | AF-001 | Review component graph and later signed app traffic; no network adapter or remote dependencies |
| AFT-002 | AF-002 | Run same fixtures with same explicit context on both platforms; outputs identical |
| AFT-003 | AF-003 | Architecture import graph contains no prohibited edges or cycles; domain imports no Flutter/DB/OS |
| AFT-004 | AF-004 | Replace ports with fakes without framework bootstrap |
| AFT-005 | AF-005 | Draft edit/cancel never produces actual; UI only acknowledges commit |
| AFT-006 | AF-006 | Double confirm and interruption produce one committed set with correct revision |
| AFT-007 | AF-007 | Replay stale acceptance; reject/review, never auto-apply |
| AFT-008 | AF-008 | Invoke command outside UI with unsafe target; refuse prescription while factual log allowed |
| AFT-009 | AF-009 | Wrong key/plain SQLite/provider mismatch fail closed; no assert-only gate |
| AFT-010 | AF-010 | Missing credential, denied permission, canceled picker handled without bypass |
| AFT-011 | AF-011 | Cross-platform logical restore succeeds without device key; wrong passphrase fails |
| AFT-012 | AF-012 | Kill during restore and concurrent set request; old/new complete recovery |
| AFT-013 | AF-013 | Benchmark UI responsiveness, memory and cancellation on reference devices |
| AFT-014 | AF-014 | Correction invalidates projection; export contains one revision |
| AFT-015 | AF-015 | Draft/unknown media or variant does not enter prescription; historical read preserved |
| AFT-016 | AF-016 | Roundtrip gram, side, partial and timezone fixtures without coercion |
| AFT-017 | AF-017 | Report actual support; no false iOS export or notification guarantee |
| AFT-018 | AF-018 | Inspect exact versions, transitive lock, native binaries and source scripts before selection |
| AFT-019 | AF-019 | Each derived ID maps to a group and test oracle; no invented old individual definitions |
| AFT-020 | AF-020 | No source scaffold or spike without authority; unresolved risks gate later approval |

Design review gates: explicit DC-008 approval and architecture authorization; component ownership and acyclic domain dependencies; no hidden network or scope downgrade; ADR alternatives/status recorded; risks R08/R09/R10/R11/R17/R18/R24 carried to proper phases; no feasibility or package claim without execution. All software checks not run. Architecture exit requires detailed contracts/schema/security, approved ADRs, feasible native tooling, refined requirements, test strategy and explicit owner permission before implementation.
