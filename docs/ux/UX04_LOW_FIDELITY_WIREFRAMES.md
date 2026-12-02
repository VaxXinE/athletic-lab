# UX04 — Provisional low-fidelity wireframes v1.0
2026-12-02; pinned source 8efb2c0c20b46315b8cb12d4cbcf260e0a57fca8. Owner explicitly requests stopping H0–H2 diagnostics and continuing UX04. H0–H2 DEFERRED BY OWNER, NOT PASSED; H1/H2 NOT AUTHORIZED/NOT RUN; prior host, provider, reviewer, recovery and security blockers preserved. UX04 desk design only, no application code, production assets, Figma, interactive prototype, dependency/install, build, CI, signing, spend or freeze. No private data. Indonesian-first mobile Android/iOS, local-only, synthetic examples. Source: [UX02 inventory](UX02_SCREEN_INVENTORY_AND_TRACEABILITY.md), [UX03 journeys](UX03_USER_JOURNEYS_AND_TASK_FLOWS.md), [UX03 states](UX03_STATE_ACCESSIBILITY_AND_ACCEPTANCE.md), [UX03 trace](UX03_TASK_FLOW_TRACEABILITY.md). 45 conceptual contexts, not 45 final routes; 21 journeys; 51 use cases incl UC51 deferred. Five branches retained; root/overlays not additional branches.
## Layout decisions (proposed)
Use a single column, current status first, actionable content next, primary CTA and secondary links; a sticky lower action zone when useful, no overlap with keyboard/safe areas; five tabs only in authorized branch shells (not safe/bootstrap/scoped or modal surfaces). Active exercise focus with accessible session overview, direct guide, timer, and always available stop; never forced sequence. Focused set entry in context, not route proliferation. Large text/wide layout may wrap/scroll; candidate 48 logical px controls, non-color status, labeled units, no swipe-only essential control. All auth prompts/pickers are OS-owned, placeholders only. No final colors, font, pixel grid, state implementation or measurements. Review the [state atlas](UX04_STATE_AND_REVIEW.md) and [traceability](UX04_WIREFRAME_TRACEABILITY.md).
## Wireframe atlas
Each ordered sketch shows hierarchy top to bottom, not a pixel-perfect screen. The lower action area remains reachable. Private tab shell is inherited only where appropriate; shared/detail contexts may return to origin rather than duplicate tabs. All listed actions are conceptual and require service authorization; held/unresolved actions are unavailable or review-only.

### boot — Pemeriksaan awal
Safe root · root · scope: safe · UC01

```text
[ Pemeriksaan awal ]
[ Status penyimpanan ]
[ pemeriksaan keamanan ]
--------------------------------
[ Bantuan aman ]
```
**Alternate / guard:** Key unavailable bukan instalasi baru; jangan tampilkan data pribadi.

**Inherited purpose:** No private data; verified empty distinct from unavailable; root coordinator decides

### locked — Aplikasi terkunci
Safe root · root · scope: safe · UC02, UC03

```text
[ Aplikasi terkunci ]
[ Petunjuk umum ]
[ native auth (milik OS) ]
--------------------------------
[ Buka kunci ]
[ Bantuan aman ]
```
**Alternate / guard:** Auth batal/gagal: tetap terkunci; tanpa tab atau preview privat.

**Inherited purpose:** Native authentication; no private stack or route restoration

### recovery — Pemulihan
Safe root · root · scope: safe · UC01, UC02, UC44, UC50

```text
[ Pemulihan ]
[ Data tidak dapat dibuka ]
[ penjelasan umum ]
--------------------------------
[ Bantuan ]
[ Opsi pemulihan yang eligible ]
```
**Alternate / guard:** Restore/rollback recovery khusus masih gap kontrak; jangan tampilkan tombol aktif yang belum sah.

**Inherited purpose:** Generic safe help; eligible rollback/restore only via separately authorized recovery contract; exact entry unresolved

### maintenance — Operasi data berlangsung
Safe root · root · scope: safe · UC01, UC39, UC42, UC44, UC46, UC47

```text
[ Operasi data berlangsung ]
[ Status generik ]
[ fase operasi bila diketahui ]
--------------------------------
[ Batal jika pra-commit dan aman ]
```
**Alternate / guard:** Setelah batas commit: finishing/cleanup/recovery; tidak ada akses privat.

**Inherited purpose:** Generic status; authorized detail only with current proof; cancel before safe boundary only

### public-help — Bantuan aman
Safe root · destination · scope: safe · UC50

```text
[ Bantuan aman ]
[ Panduan offline umum ]
[ keamanan ]
[ bantuan ]
--------------------------------
[ Kembali ]
```
**Alternate / guard:** Tidak ada identitas, data, atau diagnostik privat.

**Inherited purpose:** Bundled generic help/urgent guidance, no personal values

### setup-profile — Profil awal & batasan
Onboarding · destination · scope: bootstrap · UC04, UC05, UC06

```text
[ Langkah 1/3 · Profil ]
[ Tujuan ]
[ fakta opsional ]
[ batasan/unknown ]
--------------------------------
[ Lanjut ]
[ Kembali ]
```
**Alternate / guard:** Verified empty atau milestone sah; jangan memaksa pengukuran; tidak ada plaintext durable.

**Inherited purpose:** Verified first install; ephemeral before encrypted store; no durable plaintext; optional unknown

### setup-gear — Peralatan awal
Onboarding · destination · scope: bootstrap · UC04, UC07, UC12

```text
[ Langkah 2/3 · Peralatan ]
[ Daftar alat ]
[ jumlah ]
[ massa total ]
[ rating/unknown ]
--------------------------------
[ Lanjut ]
[ Kembali ]
```
**Alternate / guard:** Rating tak diketahui bukan terverifikasi; data tidak disimpan sebelum store terlindungi.

**Inherited purpose:** Persist only after protected store established; exact gear/rating unknown

### setup-plan — Tinjau program awal
Onboarding · destination · scope: bootstrap · UC04, UC09, UC13, UC15

```text
[ Langkah 3/3 · Tinjau ]
[ Preview program ]
[ tujuan ]
[ batasan ]
[ belum diresepkan bila kurang fakta ]
--------------------------------
[ Konfirmasi program ]
[ Kembali ]
```
**Alternate / guard:** Konfirmasi eksplisit; tidak memulai sesi otomatis.

**Inherited purpose:** Unprescribed preview if facts insufficient; explicit reviewed initial plan, no auto-start

### home — Hari ini
Beranda · destination · scope: private · UC08, UC09, UC10, UC19, UC37

```text
[ Hari ini ]
[ Status kesiapan ]
[ sesi aktif/resume dahulu ]
[ sesi terencana ]
[ rekomendasi ]
[ voli/cadangan jika relevan ]
--------------------------------
[ Mulai latihan / Lanjutkan sesi ]
[ Tinjau ]
[ Beranda | Program | Latihan | Progres | Profil ]
```
**Alternate / guard:** Jika hold, tampilkan alasan dan resolusi; jika loading/empty/error beda; tab hanya authorized.

**Inherited purpose:** Consistent snapshot; eligible start, resume, readiness and backup status; no duplicate ownership

### readiness — Kesiapan & batasan
Shared training context · context · scope: private · UC06, UC09

```text
[ Kesiapan & batasan ]
[ Fakta terkini ]
[ kondisi tidak diketahui ]
[ pembatasan ]
[ panduan ]
--------------------------------
[ Simpan fakta ]
[ Kembali ]
[ Hentikan aktivitas ]
```
**Alternate / guard:** Tidak ada default jawaban aman; stop fisik tidak tergantung save.

**Inherited purpose:** Accessible from home/train/program/profile; immediate stop guidance even before save; unknown preserved

### program — Program & jadwal
Program · destination · scope: private · UC13, UC15

```text
[ Program & jadwal ]
[ Minggu/fase ]
[ hari ]
[ daftar sesi wajib/opsional ]
[ pustaka ]
[ voli ]
--------------------------------
[ Rincian sesi ]
[ Tinjau fase ]
[ Beranda | Program | Latihan | Progres | Profil ]
```
**Alternate / guard:** Pending bukan missed; jadwal tidak mempromosikan fase otomatis.

**Inherited purpose:** Week/day/phase and required vs optional; no pending->missed guess

### plan-detail — Rincian sesi terencana
Program · destination · scope: private · UC09, UC12, UC13, UC14

```text
[ Rincian sesi ]
[ Target disetujui ]
[ daftar exercise ]
[ alat ]
[ batasan ]
[ estimasi berlabel ]
--------------------------------
[ Panduan ]
[ Sesuaikan ]
[ Kembali ]
```
**Alternate / guard:** Preview bukan start; kandidat tidak menggantikan target.

**Inherited purpose:** Approved target vs candidate; no start by navigation; show gear/time constraints

### cycle-review — Tinjauan fase & siklus
Program · destination · scope: private · UC15, UC14, UC27

```text
[ Tinjauan fase ]
[ Bukti dan coverage ]
[ keputusan maintain/repeat/deload ]
[ alasan ]
--------------------------------
[ Tinjau rekomendasi ]
[ Kembali ]
```
**Alternate / guard:** Eligibility tidak otomatis berubah karena kalender.

**Inherited purpose:** Eligibility/repeat/maintain/deload; no calendar promotion

### plan-edit — Sesuaikan program
Program · destination · scope: private · UC12, UC14, UC23

```text
[ Sesuaikan program ]
[ Rencana saat ini ]
[ perubahan masa depan ]
[ alasan ]
[ scope ]
--------------------------------
[ Tinjau perubahan ]
[ Batal ]
```
**Alternate / guard:** Core reschedule/substitute tetap tersedia; optional editor hanya cakupan disetujui; L2 review.

**Inherited purpose:** Core reschedule/substitute Must distinct from optional editor/priorities; proposals only

### catalog — Pustaka latihan
Program · destination · scope: private · UC16

```text
[ Pustaka latihan ]
[ Cari lokal ]
[ filter mode/alat/tujuan ]
[ hasil dan review status ]
--------------------------------
[ Buka panduan ]
[ Reset filter ]
```
**Alternate / guard:** Empty/error dibedakan; unreviewed content tidak diberi klaim aman.

**Inherited purpose:** Local alias, gear, mode/purpose filters; reviewed status; no automatic prescription

### guide — Panduan gerakan
Program · destination · scope: private · UC17

```text
[ Panduan gerakan ]
[ Nama/varian ]
[ placeholder ilustrasi ]
[ langkah ]
[ cue ]
[ keselamatan ]
--------------------------------
[ Kembali ke konteks asal ]
```
**Alternate / guard:** Versi tepat; historic retired read-only; tanpa media produksi.

**Inherited purpose:** Contextual from active/plan/history; exact version/purpose; retired history read-only

### sport-schedule — Jadwal voli & pemulihan
Program · destination · scope: private · UC31, UC09

```text
[ Jadwal voli & pemulihan ]
[ Daftar practice/match ]
[ waktu known/unknown ]
[ konflik latihan ]
--------------------------------
[ Catat aktivitas ]
[ Tinjau kesiapan ]
```
**Alternate / guard:** Tidak ada auto-clearance atau forced jump.

**Inherited purpose:** Event date/start known vs unknown, practice/match, conflicts; no forced jumps

### sport-log — Catat aktivitas voli
Program · destination · scope: private · UC32, UC31

```text
[ Catat aktivitas voli ]
[ Jenis/role ]
[ durasi ]
[ RPE/fatigue ]
[ observed/estimated/unknown exposure ]
--------------------------------
[ Simpan catatan ]
[ Batal ]
```
**Alternate / guard:** Koreksi bukan event baru; unknown bukan nol.

**Inherited purpose:** Observed/estimated/unknown exposure, role/duration/RPE/fatigue; correction not new event

### train — Sesi latihan
Latihan · destination · scope: private · UC09, UC18, UC19, UC24

```text
[ Sesi latihan ]
[ Sesi aktif jika ada ]
[ target hari ini ]
[ readiness ]
[ daftar ringkas ]
--------------------------------
[ Lanjutkan / Mulai latihan ]
[ Rincian ]
[ Beranda | Program | Latihan | Progres | Profil ]
```
**Alternate / guard:** Revalidasi sebelum mulai; route entry bukan mutasi.

**Inherited purpose:** Intent to start/resume; no mutation on route entry; existing session first

### active — Latihan aktif
Latihan · destination · scope: session · UC19, UC20, UC21, UC22, UC23, UC24, UC25, UC26

```text
[ Latihan aktif · exercise/set ]
[ Status sesi ]
[ current exercise ]
[ target/previous ]
[ set-entry ]
[ timer ]
[ overview ]
--------------------------------
[ Catat set ]
[ Daftar sesi ]
[ Panduan ]
[ Stop ]
```
**Alternate / guard:** Satu session owner; warmup/work/cooldown; stop selalu tersedia; pindah exercise tidak memaksa sequence.

**Inherited purpose:** One session owner, warmup/work/cooldown, immediate stop, no forced completion

### set-entry — Catat set
Latihan · context · scope: session · UC20, UC21

```text
[ Catat set ]
[ Target | Previous | Aktual draft ]
[ mode/side ]
[ unit ]
[ partial/unknown/N/A ]
--------------------------------
[ Konfirmasi set ]
[ Batal ]
```
**Alternate / guard:** Receipt sebelum tersimpan; uncertain -> reconcile, bukan retry baru; previous bukan actual.

**Inherited purpose:** Mode-aware fields; prior vs target vs actual; partial/unknown/N/A; explicit confirm

### rest — Istirahat
Latihan · context · scope: session · UC26

```text
[ Istirahat ]
[ Timer visual ]
[ status clock ]
[ kontrol durasi ]
[ cue opt-in ]
--------------------------------
[ Sesuaikan ]
[ Lewati istirahat ]
[ Stop ]
```
**Alternate / guard:** Clock uncertain tidak mengarang waktu; cue tidak wajib.

**Inherited purpose:** Durable timer semantics; current adjustment not plan mutation; cue opt-in

### session-actions — Opsi sesi & penghentian
Latihan · context · scope: session · UC22, UC23, UC24, UC25, UC06

```text
[ Opsi sesi ]
[ Pause ]
[ skip/reduce ]
[ substitute/extra eligible ]
[ finish partial ]
--------------------------------
[ Hentikan aktivitas sekarang ]
[ Kembali ]
```
**Alternate / guard:** Stop fisik segera, tidak menunggu save; dirty draft keep/discard/stay jika sah.

**Inherited purpose:** Immediate physical stop; draft keep/discard/stay as applicable; governed extra/substitute

### summary — Ringkasan sesi
Latihan · destination · scope: private · UC25, UC27, UC29, UC33, UC35

```text
[ Ringkasan sesi ]
[ Committed actual ]
[ partial/skipped ]
[ coverage ]
[ durasi bila diketahui ]
--------------------------------
[ Tinjau rekomendasi ]
[ Riwayat ]
```
**Alternate / guard:** Uncertain tidak jadi completed; tidak ada completion guilt.

**Inherited purpose:** Committed completed/partial only; L1 internal effect never fabricated approval

### decision-review — Tinjau rekomendasi
Shared training context · destination · scope: private · UC10, UC11, UC14, UC23, UC27, UC28, UC29, UC30

```text
[ Tinjau rekomendasi ]
[ L0/L1/L2/L3 sesuai konteks ]
[ alasan ]
[ before/after ]
[ dampak ]
[ status ]
--------------------------------
[ Setujui L2 / Tolak / Tunda ]
[ Kembali ]
```
**Alternate / guard:** L1 bukan approval; accepted != applied; stale -> tinjau ulang; L3 hold tidak bisa diabaikan.

**Inherited purpose:** One canonical proposal view; exact delta/reason/context; accepted != applied; stale revalidate

### progress — Ringkasan progres
Progres · destination · scope: private · UC33

```text
[ Ringkasan progres ]
[ Periode ]
[ mode/sisi ]
[ coverage ]
[ observed PR ]
[ riwayat ]
--------------------------------
[ Rincian metrik ]
[ Riwayat ]
[ Pengukuran ]
[ Beranda | Program | Latihan | Progres | Profil ]
```
**Alternate / guard:** Unknown bukan nol; recalculating/error; tanpa 1RM/heatmap.

**Inherited purpose:** Read-only exact effective records; coverage and units; unknown not zero

### metric-detail — Rincian metrik & laporan
Progres · destination · scope: private · UC33

```text
[ Rincian metrik ]
[ Filter periode sebanding ]
[ unit/mode/sisi ]
[ data coverage ]
[ tabel/diagram placeholder ]
--------------------------------
[ Lihat sumber riwayat ]
[ Kembali ]
```
**Alternate / guard:** Tidak mengarang chart atau mengubah prescription dari chart.

**Inherited purpose:** Comparable periods/side/PR/sport; no estimated 1RM or anatomical heatmap

### history — Riwayat sesi
Progres · destination · scope: private · UC33, UC35

```text
[ Riwayat sesi ]
[ Filter ]
[ daftar tanggal asli ]
[ completed/partial ]
[ coverage ]
--------------------------------
[ Buka rincian ]
```
**Alternate / guard:** Data dihapus tidak muncul; bounded pagination.

**Inherited purpose:** Bounded history and original day; deleted results not accessible

### history-detail — Rincian riwayat
Progres · destination · scope: private · UC35

```text
[ Rincian riwayat ]
[ Frozen target ]
[ effective actual ]
[ revisi ]
[ versi panduan ]
--------------------------------
[ Koreksi catatan ]
[ Panduan ]
```
**Alternate / guard:** Data stale disegarkan; target historis tidak diubah.

**Inherited purpose:** Frozen target, effective actual and revisions; historic guide read-only

### correct-actual — Koreksi catatan
Progres · context · scope: private · UC36

```text
[ Koreksi catatan ]
[ Actual lama ]
[ actual revisi ]
[ unit ]
[ alasan bila berlaku ]
--------------------------------
[ Tinjau dan simpan ]
[ Batal ]
```
**Alternate / guard:** Revisi baru; invalidate metric/decision; receipt sebelum sukses.

**Inherited purpose:** New revision, no target rewrite; preserve occurrence and invalidate decisions

### measurements — Pengukuran opsional
Progres · destination · scope: private · UC34, UC33

```text
[ Pengukuran opsional ]
[ Massa tubuh manual ]
[ jump type/method/context ]
[ unknown ]
--------------------------------
[ Catat ]
[ Lewati ]
```
**Alternate / guard:** Tidak wajib; tanpa sensor/max test atau ukuran deferred.

**Inherited purpose:** Manual mass/jump type/method/context, no sensor/max test; decline valid

### profile — Profil & pengaturan
Profil · destination · scope: private · UC05, UC06, UC11, UC48

```text
[ Profil & pengaturan ]
[ Profil lokal ]
[ alat ]
[ tujuan ]
[ preferensi ]
[ cadangan ]
[ keamanan ]
[ data ]
[ bantuan ]
--------------------------------
[ Buka pengaturan terkait ]
[ Beranda | Program | Latihan | Progres | Profil ]
```
**Alternate / guard:** Tidak ada akun online; fakta beda dengan proposal goal.

**Inherited purpose:** Local athlete; no account; factual edits separate goal proposal

### equipment — Peralatan
Profil · destination · scope: private · UC07, UC12

```text
[ Peralatan ]
[ Daftar alat ]
[ count ]
[ massa total ]
[ rating/compatibility ]
--------------------------------
[ Tinjau perubahan ]
[ Simpan ]
```
**Alternate / guard:** Unknown rating tidak disulap verified; dependent target hold/revalidate.

**Inherited purpose:** Mass includes hardware, shared inventory, verified rating; gear changes hold dependent targets

### goals — Tujuan & prioritas
Profil · destination · scope: private · UC11, UC14

```text
[ Tujuan & prioritas ]
[ Tujuan sekarang ]
[ kandidat perubahan ]
[ prioritas opsional ]
--------------------------------
[ Tinjau rekomendasi ]
[ Batal ]
```
**Alternate / guard:** Goal L2; tidak langsung mengubah program.

**Inherited purpose:** Goal change L2; optional priorities governed, no direct mutation

### preferences — Preferensi
Profil · destination · scope: private · UC48, UC49

```text
[ Preferensi ]
[ Bahasa ]
[ tema ]
[ unit ]
[ aksesibilitas ]
[ cue foreground opt-in ]
--------------------------------
[ Simpan ]
[ Kembali ]
```
**Alternate / guard:** Tidak ada OS background reminders; cancel/denied cue tidak menghambat timer.

**Inherited purpose:** Language/theme/units/accessibility; foreground cue; no OS background reminders

### backup — Cadangan & pemulihan
Profil · destination · scope: private · UC37, UC38, UC39, UC40

```text
[ Cadangan & pemulihan ]
[ Coverage snapshot ]
[ status receipt/readback ]
[ pengingat ]
--------------------------------
[ Buat cadangan ]
[ Pilih cadangan ]
```
**Alternate / guard:** Written-unverified bukan verified; standalone verify gap ditandai; tidak auto-upload.

**Inherited purpose:** Snapshot coverage vs readback/receipt; explicit independent backup; verify intent gap

### export — Buat cadangan
Profil · context · scope: scoped · UC38, UC39

```text
[ Buat cadangan ]
[ Scope snapshot ]
[ passphrase rahasia ]
[ OS picker ]
[ fresh proof ]
--------------------------------
[ Konfirmasi ekspor ]
[ Batal ]
```
**Alternate / guard:** Tidak tampilkan passphrase di ringkasan; uncertain/unverified terpisah; provider sync warning.

**Inherited purpose:** Native picker then fresh auth; exact destination, passphrase secret; unverified distinct

### import — Pilih cadangan
Profil · context · scope: private · UC40

```text
[ Pilih cadangan ]
[ Petunjuk file terenkripsi ]
[ OS picker ]
[ bounded stage ]
--------------------------------
[ Pilih file ]
[ Batal ]
```
**Alternate / guard:** Jangan tampilkan payload sebelum proof; invalid/tamper generic.

**Inherited purpose:** Bounded encrypted stage; no private payload before proof

### restore-preview — Tinjau pemulihan
Profil · destination · scope: scoped · UC41, UC42

```text
[ Tinjau pemulihan ]
[ Fresh preview proof ]
[ cakupan file ]
[ replace warning ]
[ resurrection warning ]
--------------------------------
[ Lanjut ke fresh activation proof ]
[ Batal ]
```
**Alternate / guard:** Tidak merge; preview tidak memberi izin aktivasi; session restored paused; stale invalid.

**Inherited purpose:** Fresh preview proof; exact replace+second fresh activation proof; warn resurrection

### security — Keamanan aplikasi
Profil · destination · scope: private · UC43, UC44, UC03

```text
[ Keamanan aplikasi ]
[ Status proteksi ]
[ optional app lock ]
[ penjelasan native proof ]
--------------------------------
[ Kelola lock ]
[ Perlindungan kunci ]
```
**Alternate / guard:** Encryption bukan optional; native prompt tidak ditiru; key unavailable recovery.

**Inherited purpose:** Encryption independent of optional lock; sensitive proof, no fake PIN

### key-rotation — Perbarui perlindungan kunci
Profil · context · scope: scoped · UC44

```text
[ Perbarui perlindungan kunci ]
[ Scope perubahan ]
[ prasyarat ]
[ fresh proof ]
[ recovery info ]
--------------------------------
[ Tinjau dan konfirmasi ]
[ Batal ]
```
**Alternate / guard:** Tidak hapus kunci lama secara prematur; maintenance/recovery; no below-floor rollback.

**Inherited purpose:** Exact native mechanism pending; preserve sole eligible recovery, maintenance status

### data-management — Kelola data
Profil · destination · scope: private · UC45, UC46, UC47

```text
[ Kelola data ]
[ Kategori data ]
[ cakupan penghapusan ]
[ reset terpisah ]
--------------------------------
[ Tinjau penghapusan ]
[ Reset data ]
```
**Alternate / guard:** Tidak ada penghapusan langsung dari menu; scope dan proof.

**Inherited purpose:** Scope and dependency impact; no direct destructive action

### deletion-preview — Tinjau penghapusan
Profil · destination · scope: scoped · UC45, UC46

```text
[ Tinjau penghapusan ]
[ Cakupan tepat ]
[ dampak riwayat/metrics ]
[ irreversible boundary ]
[ fresh proof ]
--------------------------------
[ Konfirmasi penghapusan ]
[ Batal ]
```
**Alternate / guard:** Cleanup pending bukan selesai; tidak menampilkan data yang dihapus; no cancel pasca commit.

**Inherited purpose:** Fresh auth preview and separate commit proof; cleanup pending distinct

### reset-confirm — Reset data lokal
Profil · context · scope: scoped · UC47

```text
[ Reset data lokal ]
[ Scope reset ]
[ dampak ]
[ backup status ]
[ fresh proof ]
--------------------------------
[ Konfirmasi reset ]
[ Batal ]
```
**Alternate / guard:** Tidak reset otomatis; verified empty baru setelah operasi sah; cleanup/recovery.

**Inherited purpose:** Explicit full reset confirmation and fresh proof; external copies remain; no auto-empty

### help-credits — Bantuan, privasi & kredit
Profil · destination · scope: private · UC50

```text
[ Bantuan, privasi & kredit ]
[ Panduan lokal ]
[ sumber/rights status ]
[ privasi ]
[ bantuan aman ]
--------------------------------
[ Kembali ]
```
**Alternate / guard:** Tidak ada telemetry, upload, atau diagnostik pribadi.

**Inherited purpose:** Offline vetted help/rights/manual update support; public subset separate, no remote updater


2026-12-02: [Owner approved the provisional UX04 baseline](UX04_OWNER_APPROVAL.md). No change to IA, sketches, or acceptance evidence; UX05 authorized separately.
