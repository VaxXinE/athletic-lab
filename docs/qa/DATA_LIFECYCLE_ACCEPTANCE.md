# Data lifecycle acceptance v0.5

66 planned scenarios, not executed. Synthetic data only; fault injection at each commit/activation boundary, physical device backup/transfer, fuzz and crypto vectors mandatory later.

| ID | Scenario | Expected | Trace |
|---|---|---|---|
| LT-001 | Concurrent active session request | One active session, no race | DL-001 |
| LT-002 | Fresh offline restore | No network needed | DL-002 |
| LT-003 | Roundtrip all three states and gram values | No coercion or ID changes | DL-003 |
| LT-004 | Timezone change and clock backward | Historic day and logical order preserved | DL-004 |
| LT-005 | Correct old actual | Old target intact, analytics recomputed | DL-005 |
| LT-006 | Kill after commit, before response; retry twice | One committed set, timer state restored | DL-006 |
| LT-007 | Left completed, right missing | Partial retained, not paired completion | DL-007 |
| LT-008 | Disk full during write | No false success, prior data intact | DL-008 |
| LT-009 | Authenticated payload with invalid FK | Reject, no live changes | DL-009 |
| LT-010 | Old supported version; future unknown version | Migrate supported only, preserve unsupported | DL-010 |
| LT-011 | Migration failure or no rollback space | Preserve old generation, refuse unsafe activation | DL-011 |
| LT-012 | Corruption or unavailable key | Preserve original, explain recovery | DL-012 |
| LT-013 | Delete date range | Preview and confirm dependent records | DL-013 |
| LT-014 | Delete health note referenced by recommendation | No retained personal copy, recompute | DL-014 |
| LT-015 | Kill during reset | Resume reset before training, no false success | DL-015 |
| LT-016 | Delete active restriction input | Unknown state, no escalation | DL-016 |
| LT-017 | 14-day or 1 MiB diagnostic limit | Prune redacted logs only, history retained | DL-017 |
| LT-018 | Export valid file and inspect envelope | No raw DB/SQL or plaintext user data | DL-018 |
| LT-019 | Export while logging and verify | One revision, correct authentication | DL-019 |
| LT-020 | Bad header/KDF, malformed JSON | Outer invalid framing/params reject before KDF; malformed JSON only after successful full authentication, reject before activation | DL-020 |
| LT-021 | Older backup with newer local data | Warn, cancel leaves current unchanged | DL-021 |
| LT-022 | Kill at each activation boundary | Old or new complete generation with correct key if eligible and verified, otherwise protected recovery-only | DL-022 |
| LT-023 | Android to iOS then reverse | IDs, counts, units, old variant history preserved | DL-023 |
| LT-024 | Old approved increase in backup | No auto application; fresh review | DL-024 |
| LT-025 | Inspect Android/iOS actual backups and transfer | Private data and keys excluded where supported; report exceptions | DL-025 |
| LT-026 | 7 days or 3 workouts since verified export | Local reminder only; unverified write not counted | DL-026 |
| LT-027 | External file selected/deletion requested | Warning, no automatic upload or external deletion | DL-027 |
| LT-028 | Formula-like text field | Neutralized, plaintext warning | DL-028 |
| LT-029 | 100k sets with representative related records | Measure on reference devices | DL-029 |
| LT-030 | Check logs and staged diff | No real data, key or passphrase | DL-030 |
| LT-031 | Reboot then clock changed | Recover or mark uncertain, no fabricated elapsed | DL-031 |
| LT-032 | DB changes after preview | Re-preview or freeze, no stale approval | DL-032 |
| LT-033 | Notifications denied / screen reader | Core features available, accessible errors | DL-033 |
| LT-034 | Same backup restored twice | No duplicate append or auto merge | DL-034 |
| LT-035 | Kill before commit | No confirmed set | DL-006 |
| LT-036 | Double tap concurrently | One set | DL-006 |
| LT-037 | Unconfirmed draft lost at process kill | Only durable draft recovered | DL-007 |
| LT-038 | Commit response lost | Retry same ID | DL-008 |
| LT-039 | Actual outside policy but structurally valid | Flag and exclude escalation | DL-009 |
| LT-040 | Migration every shipped schema | Historic values preserved | DL-010 |
| LT-041 | Disk full during migration | Old protected generation retained | DL-011 |
| LT-042 | No usable backup | Explain loss; reset explicit | DL-012 |
| LT-043 | Wrong passphrase | Generic auth error; live unchanged | DL-019 |
| LT-044 | Ciphertext or tag tampered | No activation or parsing untrusted plaintext | DL-020 |
| LT-045 | Header/AAD tampered | Reject | DL-020 |
| LT-046 | KDF memory extreme | Reject before KDF | DL-020 |
| LT-047 | Oversize/deep/duplicate JSON | Bounded reject | DL-020 |
| LT-048 | Length overflow/trailing bytes | Reject | DL-020 |
| LT-049 | Unknown critical schema | No live changes | DL-020 |
| LT-050 | Cancel preview | No mutation | DL-021 |
| LT-051 | Kill during key/pointer switch | Matching complete generation | DL-022 |
| LT-052 | New generation invalid | Explicit reviewed rollback only to eligible complete matching old generation with known anchor/barrier; otherwise recovery-only, never below deletion floor | DL-022 |
| LT-053 | Retired unknown historical variant | Readable snapshot, no automatic prescription | DL-023 |
| LT-054 | Restore active session | Paused, no stale timer notification | DL-023 |
| LT-055 | iOS file replaced | Exclusion rechecked | DL-025 |
| LT-056 | Provider cannot read back; separate verified-file receipt failure | Written/unverified if readback unavailable; distinguish verified file but unrecorded receipt, neither resets reminder | DL-026 |
| LT-057 | Export canceled or truncated | No verified receipt | DL-026 |
| LT-058 | Restore backup predating deletion | Warn data may reappear | DL-027 |
| LT-059 | CSV export canceled | No success claim | DL-028 |
| LT-060 | Clock moves backwards | Timer uncertain if needed | DL-031 |
| LT-061 | Unicode passphrase and RFC primitive vectors | Same bytes and correct vectors both platforms | DL-019 |
| LT-062 | Rollback expired during unresolved failure | Preserve sole barrier-eligible recoverable copy; never select deleted below-floor generation | DL-011 |
| LT-063 | Full reset completed | Keys/private files/cache removed; external files remain | DL-015 |
| LT-064 | Interrupted staging cleanup | Remove scratch only, preserve recovery generation | DL-017 |
| LT-065 | Restore with current restriction conflict | Hold unsafe target | DL-024 |
| LT-066 | Notifications denied | Manual backup works | DL-033 |

Release gates: all safety/integrity/crypto/compatibility cases pass, device exclusion checks, cross-platform restore, measured memory and timing, no unresolved high/critical issue. No application tests executed.

2026-12-01: [FV05 acceptance crosswalk](../feasibility/FV05_BACKUP_RESTORE_ACCEPTANCE_CROSSWALK.md) clarifies existing cases; all 66 planned cases unchanged, none executed. CSV cases remain deferred per TF12, not passed.
