import 'package:flutter/material.dart';
import '../../core/design/lab_components.dart';
import '../../core/design/app_tokens.dart';
import 'context_registry.dart';
import '../../features/workout/presentation/sample_rest_summary.dart';
import '../../features/workout/presentation/sample_logging.dart';
import '../../features/workout/application/sample_workout.dart';
import '../../features/program/presentation/seed_preview.dart';
import '../../features/catalog/presentation/catalog_preview.dart';
import 'preview_navigation.dart';

/// Context-specific synthetic display. No real data, input mutation or proof.
class ContextSpecimen extends StatelessWidget {
  const ContextSpecimen({super.key, required this.nav, required this.change, required this.now});
  final int Function() now;
  final PreviewNavigation nav;
  final void Function(VoidCallback) change;

  Widget action(String label, VoidCallback callback, {bool primary = false}) =>
      LabAction(label: label, onPressed: () => change(callback), primary: primary);

  @override
  Widget build(BuildContext context) {
    final item = labContexts[nav.current]!;
    if (item.scope == ContextScope.scoped) {
      return PreviewPage(title: item.label, children: const [
        PreviewNotice(title: 'Operasi masih HOLD', tone: NoticeTone.warning,
          message: 'Hanya specimen navigasi. Bukti native, preview data, picker dan operasi nyata belum tersedia.'),
        PreviewPanel(child: Text('Tidak ada data privat atau tindakan yang dapat dijalankan.')),
      ]);
    }
    final content = switch (item.id) {
      'boot' => <Widget>[
        const PreviewNotice(title: 'Pemeriksaan awal sintetis', message: 'Tidak ada pemeriksaan perangkat atau penyimpanan nyata.'),
        action('Simulasi instalasi awal', nav.beginSetup, primary: true),
        action('Buka contoh siap', nav.openReadyFixture),
        action('Bantuan aman', nav.openHelp),
      ],
      'locked' => <Widget>[
        const LabStateSurface(state: LabState.locked),
        const Text('Akses contoh ditolak sampai reviewer memilih skenario siap.'),
        action('Kembali ke contoh siap (bukan autentikasi)', nav.openReadyFixture),
        action('Bantuan aman', nav.openHelp),
      ],
      'recovery' || 'maintenance' => <Widget>[
        LabStateSurface(state: item.id == 'recovery' ? LabState.recovery : LabState.maintenance),
        const Text('Tidak ada operasi pemulihan, reset atau cleanup nyata.'),
        action('Bantuan aman', nav.openHelp),
        action('Kembali ke awal simulasi', () => nav.enterRoot(PreviewRoot.boot)),
      ],
      'public-help' => <Widget>[
        const PreviewPanel(child: Text('Bantuan lokal umum: hentikan aktivitas jika diperlukan. Aplikasi contoh tidak memeriksa atau memulihkan data.')),
        action('Kembali', nav.back),
      ],
      'setup-profile' => <Widget>[
        const PreviewNotice(title: 'Profil contoh', message: 'Batasan dan tujuan belum diketahui. Tidak ada input pribadi.'),
        action('Lanjut contoh peralatan', nav.nextSetup, primary: true),
      ],
      'setup-gear' => <Widget>[
        const PreviewNotice(title: 'Peralatan contoh', message: 'Rating peralatan belum diketahui. Tidak ada clearance latihan.'),
        action('Lanjut tinjauan program', nav.nextSetup, primary: true),
      ],
      'setup-plan' => <Widget>[
        const PreviewPanel(child: Text('Full Body A · fixture tampilan; bukan prescription yang disetujui.')),
        action('Selesai onboarding contoh', nav.nextSetup, primary: true),
      ],
      'readiness' => <Widget>[
        LabStateSurface(state: nav.hold ? LabState.held : LabState.unknown),
        action(nav.hold ? 'Hapus hold contoh' : 'Aktifkan hold contoh', () => nav.setHold(!nav.hold)),
        const Text('Mengubah fixture tidak menentukan kesiapan berolahraga.'),
      ],
      'plan-detail' => <Widget>[SeedDetails(day: nav.day)],
      'catalog' => <Widget>[CatalogPreview(onGuide: (id) => change(() => nav.openCatalogGuide(id)))],
      'guide' => <Widget>[CandidateGuide(id: nav.guideId)],
      'active' => <Widget>[ActiveSample(workout: nav.workout, onSelect: (id) => change(() => nav.selectTarget(id)))],
      'set-entry' => <Widget>[SampleSetEditor(key: ValueKey(nav.workout.target.id),
        workout: nav.workout, onEdit: nav.editSet, onRecord: () {
          var result = RecordResult.blocked;
          change(() => result = nav.recordSet());
          return result;
        }, onSkip: () {
          var result = false;
          change(() => result = nav.skipSet());
          return result;
        }, onDiscard: () => change(nav.discardSetDraft))],
      'rest' => <Widget>[RestDemo(rest: nav.rest, now: now,
        onStart: () => change(() => nav.startRest(now())),
        onSkip: () => change(() => nav.skipRest(now())),
        onReview: () => change(nav.reviewRest))],
      'session-actions' => <Widget>[
        action('Jeda sesi contoh', nav.pause),
        if (nav.workout.hasDrafts) const PreviewNotice(title: 'Draft belum diputuskan',
          message: 'Kembali ke slot yang memiliki draft; catat atau buang secara eksplisit.'),
        LabAction(label: 'Akhiri sesi contoh', onPressed: nav.workout.hasDrafts ? null : () => change(nav.finishFixture),
          state: nav.workout.hasDrafts ? LabActionState.unavailable : LabActionState.ready,
          reason: nav.workout.hasDrafts ? 'Draft masih ada.' : null),
        const Text('Tidak menghasilkan workout aktual atau catatan tersimpan.'),
      ],
      'summary' => <Widget>[SampleSummary(workout: nav.workout)],
      'decision-review' => const <Widget>[
        PreviewNotice(title: 'Usulan belum tersedia', message: 'Tidak ada evaluasi domain atau perubahan program.'),
        PreviewPanel(child: Text('Accepted dan applied akan dibedakan setelah kontrak diimplementasikan.')),
      ],
      'metric-detail' => const <Widget>[
        LabCountChart(maximum: 15, unit: 'reps', points: [
          LabChartPoint('A · fixture', 8), LabChartPoint('B · fixture', null),
        ]),
      ],
      'history' || 'history-detail' || 'correct-actual' => const <Widget>[
        LabStateSurface(state: LabState.empty),
        Text('Tidak ada riwayat nyata atau revisi yang dapat diubah.'),
      ],
      'backup' || 'import' || 'security' || 'data-management' => const <Widget>[
        PreviewNotice(title: 'Proteksi production belum tersedia', tone: NoticeTone.warning,
          message: 'Tidak ada file, penyimpanan, kunci, preview privat atau operasi data nyata.'),
      ],
      'cycle-review' || 'plan-edit' || 'goals' => const <Widget>[
        PreviewNotice(title: 'Tinjauan contoh', message: 'Tidak ada perubahan fase, target atau prioritas yang diterapkan.'),
      ],
      'sport-schedule' || 'sport-log' => const <Widget>[
        PreviewNotice(title: 'Aktivitas belum dicatat', message: 'Waktu, exposure dan pemulihan belum diketahui. Tidak ada clearance.'),
      ],
      'measurements' => const <Widget>[
        PreviewNotice(title: 'Pengukuran opsional', message: 'Tidak ada pengukuran atau tes maksimum yang dilakukan.'),
      ],
      'equipment' => const <Widget>[EquipmentPreview()],
      'preferences' => const <Widget>[
        PreviewPanel(child: Text('Tema dapat diubah dari top bar; preferensi hanya di memori.')),
      ],
      'help-credits' => const <Widget>[
        PreviewPanel(child: Text('Bantuan nonproduction. Konten lengkap dan review kredit masih pending.')),
      ],
      _ => const <Widget>[Text('Konteks preview; belum ada operasi domain.')],
    };
    return PreviewPage(title: item.label, children: [
      ...content,
      if (item.links.isNotEmpty) const SizedBox(height: AppTokens.spaceSm),
      for (final id in item.links)
        action('Buka ${labContexts[id]!.label}', () => nav.open(id)),
    ]);
  }
}
