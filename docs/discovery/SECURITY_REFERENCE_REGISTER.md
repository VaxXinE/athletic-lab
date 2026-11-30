# Security reference register — v0.6

Targeted review 2026-12-01, official standard/vendor documentation and indexed summaries. Apple JS-only pages partly reviewed via indexed summaries, platform details need native API verification. No exhaustive review, audit or standards certification. No package selected; freeze revisions and per-control MASTG IDs during architecture/QA. DR-01–15 from v0.5 retained.

| ID | Reference | Application |
|---|---|---|
| SRF-01 | [OWASP MASVS](https://mas.owasp.org/MASVS/) | Eight control groups; exact revision/profile and per-control mapping later |
| SRF-02 | [OWASP MASTG](https://mas.owasp.org/MASTG/) | Mobile verification methods; freeze applicable test IDs at QA |
| SRF-03 | [OWASP using MASVS](https://mas.owasp.org/MASVS/03-Using_the_MASVS/) | Testing guidance and broader SDLC |
| SRF-04 | [Microsoft STRIDE](https://learn.microsoft.com/en-us/azure/security/develop/threat-modeling-tool-threats) | Threat categories and design-time analysis |
| SRF-05 | [Android Keystore](https://developer.android.com/privacy-and-security/keystore) | Nonexportable keys, hardware and authentication caveats |
| SRF-06 | [Android biometric prompt](https://developer.android.com/identity/sign-in/biometric-auth) | Native auth and authenticator support matrix |
| SRF-07 | [Android exported components](https://developer.android.com/privacy-and-security/risks/android-exported) | Explicit IPC exposure review |
| SRF-08 | [Android Auto Backup](https://developer.android.com/identity/data/autobackup) | OS cloud/transfer exclusion |
| SRF-09 | [Apple Keychain accessibility](https://developer.apple.com/documentation/security/restricting-keychain-item-accessibility) | Accessibility and device-only choices; validate passcode behavior |
| SRF-10 | [Apple device-only Keychain](https://developer.apple.com/documentation/security/ksecattraccessiblewhenunlockedthisdeviceonly) | Device-only unlocked access |
| SRF-11 | [Apple Face ID/Touch ID Keychain](https://developer.apple.com/documentation/localauthentication/accessing-keychain-items-with-face-id-or-touch-id) | User presence access controls |
| SRF-12 | [Apple backup exclusion](https://developer.apple.com/documentation/foundation/optimizing-your-app-s-data-for-icloud-backup) | Exclude sensitive files; verify actual behavior |
| SRF-13 | [Apple privacy manifest](https://developer.apple.com/documentation/bundleresources/privacy-manifest-files) | Review required reason APIs and SDK declarations |
| SRF-14 | [SQLCipher design](https://www.zetetic.net/sqlcipher/design/) | Candidate encrypted SQLite, encrypted WAL pages; verify integration |
| SRF-15 | [RFC 9106](https://www.rfc-editor.org/rfc/rfc9106.html) | Argon2id candidate and vectors |
| SRF-16 | [RFC 8439](https://www.rfc-editor.org/rfc/rfc8439.html) | AEAD and nonce uniqueness, vectors |
| SRF-17 | [GitHub secure Actions](https://docs.github.com/en/actions/reference/security/secure-use) | Full SHA pinning and untrusted PR handling |
| SRF-18 | [GitHub rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/about-rulesets) | Owner configuration, branch/tag review |
| SRF-19 | [GitHub secret scanning](https://docs.github.com/en/code-security/concepts/secret-security/secret-scanning) | Detection and immediate rotation |
| SRF-20 | [Android app signing](https://developer.android.com/studio/publish/app-signing) | Signing vs upload key, platform updates |
| SRF-21 | [Android apksigner](https://developer.android.com/tools/apksigner) | Artifact signature verification |
| SRF-22 | [Apple distribution](https://developer.apple.com/documentation/xcode/distributing-your-app-for-beta-testing-and-releases) | Supported distribution route and signing review |
| SRF-23 | [SLSA build track v1.2](https://slsa.dev/spec/v1.2/build-track-basics) | Provenance target, no achieved level |
| SRF-24 | [SLSA provenance v1.2](https://slsa.dev/spec/v1.2/build-provenance) | Build/source/artifact trace |
| SRF-25 | [NIST SSDF 1.1](https://csrc.nist.gov/pubs/sp/800/218/final) | Secure SDLC practice reference, not certification |

Product choices (optional app lock, 60s timeout, action binding, mandatory encryption, no-credential behavior, no remote attestation, release gates) are engineering proposals, not mandates of the referenced standards.
