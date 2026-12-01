# Roadmap and repository workflow

Current phase: Discovery. Approved decisions: cross-platform, local-only, Adaptive Personal Trainer, Balanced Approval Governance, Conservative Adaptive Program, Original-First Hybrid Media, Balanced Data Protection, Balanced Local Security. No implementation until discovery sign-off and appropriate design decisions.

| Stage | Status |
|---|---|
| Product requirements | Draft consolidated |
| Intelligence governance | Model approved; details proposed |
| Training domain and program governance | v0.3 baseline approved; validation pending |
| Exercise knowledge base and evidence governance | v0.4 baseline approved; 79 candidates, review/media pending |
| Data lifecycle and backup | v0.5 baseline approved (DC-005); technical validation pending |
| Security & privacy governance | v0.6 baseline approved (DC-006); verification pending |
| Scope and release strategy | v0.7 draft; DC-007 pending |
| Final PRD and discovery sign-off | Next |
| System architecture, schema, threat model, ADRs | Pending |
| UI/UX and prototype | Pending |
| Foundation and implementation | Not started |
| QA, native signing, release | Not started |

## Commit policy
Use focused, descriptive commits (docs:, feat:, fix:, test:, security:). Record approved decisions, distinguish proposals, include requirement/test references. Review existing repository and diff before writing. Prefer feature branches and PR for substantial changes; no force-push, destructive edits, or production/release actions without appropriate approval. Docs-only initial commit is suitable for an empty repo. Do not add personal data, signing material or credentials to this public repo. No background work: updates happen in active sessions with available authorized access. Verify commit SHA and changed paths after a successful push. Never claim successful tests without execution.
