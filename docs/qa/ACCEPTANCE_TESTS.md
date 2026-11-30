# Acceptance test plan

Status: planned; no implementation or test execution. All release criteria require actual results, device details and evidence.

| ID | Scenario | Expected result |
|---|---|---|
| TC-001 | Fresh launch in airplane mode | Onboarding and core data work |
| TC-002 | Process killed after confirmation | Committed set survives |
| TC-003 | Duplicate confirm | One set only |
| TC-004 | Prescription exceeds equipment capacity | Reject target |
| TC-005 | Negative or nonfinite value | Invalid input rejected |
| TC-006 | Missing reps | Not a valid completed work set |
| TC-007 | Target met with pain | No increase, restriction |
| TC-008 | Two comparable valid ceiling sessions | Evaluate proposal, approval required |
| TC-009 | Side performance differs | Weaker side considered |
| TC-010 | Shared plates unavailable | No impossible configuration |
| TC-011 | Match tomorrow | No fatigue escalation |
| TC-012 | Missed workout | No automatic stacked volume |
| TC-013 | Push-up too hard | Regression available |
| TC-014 | Malformed backup | Reject without data mutation |
| TC-015 | Wrong passphrase | Existing data unchanged |
| TC-016 | Android -> iOS backup | Compatible restore |
| TC-017 | iOS -> Android backup | Compatible restore |
| TC-018 | Failed migration | Preserve recoverable prior data |
| TC-019 | Timer interrupted | Reconstruct accurate state |
| TC-020 | Notification denied | Training still works |
| TC-021 | Cycle completed | Reassessment, no automatic promotion |
| TC-022 | History correction | Recompute analytics and invalidate stale proposal |
| TC-023 | 100,000 set records | Meet agreed performance targets |
| TC-024 | Release network observation | No automatic outbound traffic |
| TC-025 | Disk full | No false success; prior data preserved |
| GT-001 | Eligible load increase | Pending approval, not applied |
| GT-002 | Pain plus good performance | Safety wins |
| GT-003 | RIR unknown | No increase |
| GT-004 | Asymmetric actuals | Record both, conservative target |
| GT-005 | Next increment >10% | No increase under proposed policy |
| GT-006 | Equipment maximum reached | Alternative progression |
| GT-007 | Important match close | Restrict demand |
| GT-008 | Readiness worsens after approval | Revalidate and hold |
| GT-009 | Decline recommendation | No plan change except restriction |
| GT-010 | Safe reduction/skip | Allowed |
| GT-011 | Attempt to disable safety | No such setting |
| GT-012 | Recently increased sets | No simultaneous load increase |
| GT-013 | New push-up variant | New baseline |
| GT-014 | Compare heavy and light context | Not comparable |
| GT-015 | One week missed | Reassess, no stacked work |
| GT-016 | 12 weeks complete | Recommend next cycle with approval |
| GT-017 | Actual corrected | Recalculate dependent proposals |
| GT-018 | Identical inputs/policy/time context | Deterministic decision |
| GT-019 | Batch approval conflict | Combined constraints checked |
| GT-020 | Offline engine | Same result without network |
| GT-021 | Actual exceeds target | Record fact with flag, not prescription |
| GT-022 | Plate allocation conflict | Reject target |
| GT-023 | Incomplete record | Exclude escalation |
| GT-024 | Landing not mastered | No jump escalation |
| GT-025 | Policy migration | Preserve old audit history |
| GT-026 | Minor rep increase in approved range | L1 only if eligible; never alter actuals |
| GT-027 | Minor adjustment plus safety hold | Hold overrides L1 |
| GT-028 | Approval replay or double tap | Apply once after current validation |
| GT-029 | Urgent symptoms and missing history | Stop/seek urgent help, no need for history |
| GT-030 | Declined then conditions unchanged | Avoid repeated prompting |

Also test platform backup exclusions, import limits, corrupted DB recovery, clock/time-zone change, accessibility (TalkBack/VoiceOver/text scaling), asset accuracy and licensing, signing, dependency review, realistic fatigue conflicts and full flows on physical Android/iPhone. No high/critical unresolved defect at release. Coverage target >=90% core engine lines plus all safety rules, boundaries and conflict branches. Thresholds and performance devices need final sign-off.
