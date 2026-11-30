# Data lifecycle references — v0.5

Reviewed 2026-12-01 via official documentation and RFC HTML/summary; targeted review, not compliance certification. Device compatibility and dependencies still require verification.

| ID | Source | Application |
|---|---|---|
| DR-01 | [SQLite backup API](https://www.sqlite.org/backup.html) | Consistent snapshots; no live file copy alone |
| DR-02 | [SQLite WAL](https://www.sqlite.org/wal.html) | Sidecars, checkpoints, sync |
| DR-03 | [SQLite PRAGMA](https://www.sqlite.org/pragma.html) | FULL/NORMAL, FK checks separate, secure_delete limits |
| DR-04 | [SQLite corruption causes](https://www.sqlite.org/howtocorrupt.html) | Filesystem/hardware residual |
| DR-05 | [Android Auto Backup](https://developer.android.com/identity/data/autobackup) | Cloud/D2D/cross-platform rules and caveats |
| DR-06 | [Android app-specific files](https://developer.android.com/training/data-storage/app-specific) | Private storage and uninstall |
| DR-07 | [Apple iCloud backup optimization](https://developer.apple.com/documentation/foundation/optimizing-your-app-s-data-for-icloud-backup) | Exclusion attributes |
| DR-08 | [Apple filesystem](https://developer.apple.com/documentation/foundation/using-the-file-system-effectively) | App Support/Documents backup considerations |
| DR-09 | [Apple file protection](https://developer.apple.com/documentation/foundation/fileprotectiontype) | Protection class review |
| DR-10 | [RFC9106](https://www.rfc-editor.org/rfc/rfc9106.html) | Argon2id candidate memory-constrained profile |
| DR-11 | [RFC8439](https://www.rfc-editor.org/rfc/rfc8439.html) | ChaCha20-Poly1305 and nonce uniqueness |
| DR-12 | [RFC8259](https://www.rfc-editor.org/rfc/rfc8259.html) | JSON interoperability; stricter duplicate-key rejection |
| DR-13 | [OWASP MASVS STORAGE](https://mas.owasp.org/MASVS/05-MASVS-STORAGE/) | At-rest protection and leakage |
| DR-14 | [OWASP MASWE-0006](https://mas.owasp.org/MASWE-0006/) | Unintended backup leakage |
| DR-15 | [OWASP MASWE-0001](https://mas.owasp.org/MASWE-0001/) | Sandbox alone insufficient |

DL-P01 retention/reminder/rollback; DL-P02 format limits and performance; DL-P03 primary device/replace only; DL-P04 deletion and safety revalidation. These are proposed engineering policies, not mandated by standards. No formal security review or crypto implementation.