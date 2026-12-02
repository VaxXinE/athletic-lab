# DEV06.2A WP03 — Canonical command intent HCI1 candidate
2026-12-02; 870ac401bf75d0695a63d97ab090d7e1b9b03b1e. Narrow test-only unilateral confirm/correct encoding, not production wire/backup or final digest policy. ARQ-092, PERSISTENCE_TRANSACTIONS, DEV06.1 ports.
Exactly 18 ASCII tokens separated by one vertical bar, no whitespace/BOM/newline/trailing delimiter. Encoding ASCII (identical UTF-8 bytes). Order: HCI1 | generation | epoch | operation | global_rev | session | set | set_rev | kind | target | mode | draft | day | observed_ms | lg | lr | rg | rr. IDs [a-z0-9-]{1,32}; exact bytes, no trim/casefold/normalization. kind confirm/correct; mode unilateralExternal; target t1 in fixture. Draft ID mandatory for confirm, ~ for correct. Day valid Gregorian YYYY-MM-DD, fixture 2026-01-01. Integer decimal 0 or nonzero leading digit followed by digits, <=9007199254740991; no leading zero, sign, decimal, exponent, Unicode. Components use ~ for unknown (not zero); at least one known; outcome derived, never caller-supplied. No null counter/time, unknown enum/version, extra token or missing field. Bound <=512 bytes; reject invalid/noncanonical before hashing, decode/re-encode equality. Observed day/ms must match frozen set fact. 
## Exact byte literals (no terminal LF)
B1:
```text
HCI1|g1|0|op1|0|s1|set1|0|confirm|t1|unilateralExternal|d1|2026-01-01|1000|5000|12|~|~
```
B2:
```text
HCI1|g1|0|op2|1|s1|set1|1|confirm|t1|unilateralExternal|d2|2026-01-01|1000|5000|12|5000|10
```
B3:
```text
HCI1|g1|0|op3|3|s1|set1|2|correct|t1|unilateralExternal|~|2026-01-01|1000|5000|13|5000|10
```
D1/D2/D3 = SHA-256 of corresponding exact bytes, 32 raw bytes. D9 = SHA-256(B2 with op token replaced by op9). Digest values not computed in this documentation-only task; independent reference digest approval required before execution. No new crypto package or hash experiment. Hash is candidate intent binding, NOT MAC/authorization; caller cannot supply digest instead of typed intent. No logs of digest/bytes, staged bytes protected and erased on settlement, receipt minimal reference. No arbitrary TTL.
## Port mapping and order
FixtureWriteIntent scope/operation/global/set/expected set/kind/actual map to HCI1; harness extends draft ID, immutable target ref and observed day/ms; target label not authority. Commit_ms fixed by trusted harness, timer/projection derived, access separate, not caller data. On replay check authorized scope/object before receipt lookup; matching digest and exact referenced effect existence then return original result without comparing current global rev or requiring consumed draft. New intent preflight expected global/set rev, semantic/active vs finished, draft; stage immutable bytes separately then recheck all inside serialized admission/transaction including exact staged intent match. Receipt+effect atomic. Known absent only after verified recovery, same pending intent and authoritative effect absence; no blind retry. No generation switching tested.
## Negative encoding vectors (paper)
Reject B1 plus LF; B1 plus delimiter; epoch 00; numeric +1; Unicode digit; HCI2; unknown mode; invalid day; missing rr; all four ~; confirm draft ~; correction draft d1; ID 33 bytes; integer 9007199254740992; input >512 bytes. Changing ~ to 0 or swapping unequal channel values must change encoded bytes. Reordered source map must encode identical bytes. No production encoding adoption.