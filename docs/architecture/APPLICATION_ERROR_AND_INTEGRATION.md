# Error, integration and recovery contracts — Phase V
## Error policy (Indonesian presentation examples)
| Code | UI example | Recovery / retry |
|---|---|---|
| validation | Periksa nilai dan satuannya. | Field-specific, preserve authorized draft |
| safety_hold | Hentikan latihan terkait. Periksa kondisi sebelum melanjutkan. | Show domain scope and appropriate guidance, no unsafe override |
| stale_context | Kondisi atau program berubah. Tinjau kembali. | Refresh proposal/preview; new explicit approval if needed |
| conflict | Data berubah atau tindakan ini tidak cocok dengan sebelumnya. | Reconcile intent/revision, no blind retry |
| not_found | Data tidak tersedia. | Safe route, no stale object |
| locked | Buka kunci untuk melanjutkan. | Native reauth, no private preview |
| credential_missing | Aktifkan keamanan perangkat untuk tindakan ini. | OS enrollment or safe help; no bypass |
| canceled_before_commit | Tindakan dibatalkan. | Only if confirmed no committed effect |
| busy | Penyimpanan sedang memproses tindakan lain. | Bounded retry/query after lease; no duplicate |
| io_failure | Penyimpanan gagal. Perubahan belum dikonfirmasi. | Distinguish known rollback vs uncertain |
| commit_uncertain | Status penyimpanan belum pasti. Periksa hasil sebelum mengulangi. | Reconcile durable receipt and current set |
| resource_limit | Ruang atau memori tidak mencukupi. | Preserve live data, cleanup protected stage, no weaker crypto |
| key_unavailable | Data terkunci dan belum bisa dibuka. | Preserve ciphertext; verified recovery, never new key over old |
| integrity_failure | Penyimpanan perlu diperiksa. | Stop writes/progression; recovery safe mode |
| unsupported_version | Versi data belum didukung. | Compatible version guidance; no downgrade/reset |
| authentication_failed | File atau kata sandi tidak dapat diverifikasi. | Generic wrong passphrase/tamper; no parser |
| exported_unverified | File ditulis, tetapi belum bisa diverifikasi. | Reminder unchanged, user can verify again |
| cleanup_pending | Penghapusan sedang diselesaikan. | No old private display or automatic rollback |
| unexpected | Terjadi kendala. Coba kembali setelah pemeriksaan. | Redacted diagnostic code, no native exception payload |
No stack trace, private fields, file path, token, raw intent digest or secret in UI/log. Diagnostics bounded local 14d/1MiB candidate. Error localizations consistent, accessibility focus, distinguish offline expected capability from failure; no network retry or remote crash SDK. 
## Integration contracts
- Profile/Equipment/Catalog/Program/Workout/Sport expose typed query snapshots only through app service, no feature-owned direct SQL cross access. M07 pure context assembler outside engine and versioned reasons; M04/M07 application applies exact effect, M08 read-only.
- Store emits revision notification only after durable commit; subscribers use current generation/epoch and requery, not event payload as facts. Corrections/deletion clear affected projections immediately; lock invalidates all private observers. No event replay as mutation.
- Native adapter result carries request identity, scope and typed outcome; no raw secret exposed to view models. Auth broker must bind native proof to action/revision/generation/epoch/preview/destination as appropriate; one use and expiry; consume before effect, fresh prompt on retry where required. Prompt, picker, clock, protection and notification are capabilities, not authority for domain change. Use only explicit picker intent; no persistent provider path/grant by default. Secure import validates only bounded outer framing of immutable encrypted stage before step-up; authenticates payload and performs strict semantic validation after scoped authorization and before private preview; activation separate confirmation and reauth.
- Local-only contract: no remote config/network request, account/auth server, CDN image, telemetry or update poll; offline bundled guide and help. External provider may be cloud-backed outside app control, warn before selection. App distribution separate. 
- Preferences proposed portable allowlist (subject Phase IV wire freeze): locale (id), theme (system/light/dark), display_mass_unit (kg/lb if supported), reduced-motion presentation override, optional workout/sport reminder enabled boolean; no lock state, authorization, native handles, paths or device permissions. Imported preferences never change safety policy or enable OS permission without consent. Nonportable local security settings reset to conservative safe flow on restore. In-app backup age derives verified receipt, no fake portable verification. Exact keys/enum encoding before protocol freeze.
- Onboarding durable milestone candidate and draft sequence/operation identity need protected schema fields or typed store metadata; Phase III review before implementation. No unencrypted shared preference for private data. No arbitrary new table counts implied.
## Failure sequences
```mermaid
sequenceDiagram
 participant V as Workout VM
 participant A as App coordinator
 participant S as Write owner
 V->>A: Confirm with stable intent
 A->>S: Authorize and transact
 S->>S: Atomic actual + receipt
 Note over V,S: Response lost / process killed
 V->>A: Resume after protection/auth
 A->>S: Reconcile same operation and actual
 S-->>A: Committed or known absent / uncertain
 A-->>V: Accurate state; explicit next action
```
```mermaid
sequenceDiagram
 participant V as Restore VM
 participant N as Native broker
 participant C as Backup coordinator
 V->>C: Select immutable encrypted stage
 V->>N: Fresh preview proof
 N-->>C: Scoped capability
 C->>C: Authenticate and validate
 C-->>V: Authorized preview at revision R
 V->>N: Fresh activation proof and confirmation
 N-->>C: Bound single-use capability
 C->>C: Exclusive lease, recheck R and barrier
 C-->>V: Verified new generation or safe recovery
```
No private preview if background callback stale. Before committing destructive barrier can cancel if safe; after barrier cleanup must finish or recover. No automatic old-generation resurrection.
