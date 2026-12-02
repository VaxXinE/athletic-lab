import 'package:flutter/material.dart';
import '../../core/design/lab_components.dart';
import '../../core/design/app_tokens.dart';
import 'context_registry.dart';
import '../../features/profile/presentation/profile_facts_preview.dart';
import '../../features/program/presentation/cycle_preview.dart';
import '../../features/measurements/presentation/body_mass_preview.dart';
import '../../features/workout/presentation/session_lifecycle_preview.dart';
import '../../features/catalog/presentation/equipment_fixture_preview.dart';
import '../../features/program/presentation/plan_edit_preview.dart';
import '../../core/design/protected_hold_panel.dart';
import '../../features/intelligence/presentation/review_preview.dart';
import '../../features/intelligence/presentation/history_preview.dart';
import '../../features/sport/presentation/sport_preview.dart';
import '../../features/readiness/presentation/readiness_preview.dart';
import '../../features/intelligence/presentation/assistant_preview.dart';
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
        ProtectedHoldPanel(),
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
        ProfileFactsPreview(profile:nav.profile,editable:nav.canEditProfile,
          onMinutes:(v)=>change(()=>nav.setProfileMinutes(v)),onInterest:(v)=>change(()=>nav.setProfileInterest(v))),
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
      'readiness' => <Widget>[ReadinessPreview(readiness: nav.readiness, held: nav.hold,
        onReport: (region, value) => change(() => nav.setFatigue(region, value)),
        onHold: (value) => change(() => nav.setHold(value)))],
      'plan-detail' => <Widget>[SeedDetails(day: nav.day, ceiling: nav.ceiling, onCeiling: (value) => change(() => nav.selectCeiling(value)))],
      'catalog' => <Widget>[CatalogPreview(onGuide: (id) => change(() => nav.openCatalogGuide(id)))],
      'guide' => <Widget>[CandidateGuide(id: nav.guideId)],
      'active' => <Widget>[ActiveSample(workout: nav.workout, onSelect: (id) => change(() => nav.selectTarget(id)),
        actions: [
          for (final id in item.links)
            LabAction(label: 'Buka ${labContexts[id]!.label}', primary: id == 'set-entry',
              onPressed: nav.canOpen(id) ? () => change(() => nav.open(id)) : null,
              state: nav.canOpen(id) ? LabActionState.ready : LabActionState.unavailable,
              reason: nav.canOpen(id) ? null : 'Konteks belum mengizinkan navigasi.'),
        ]),
        SessionNotesPreview(notes: nav.sessionNotes.value, onReport: (part, report) => change(() => nav.reportSessionPart(part, report)))],
      'set-entry' => <Widget>[SampleSetEditor(key: ValueKey(nav.workout.target.id),
        workout: nav.workout, onEdit: nav.editSet, onRir: nav.editRir, onRecord: () {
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
        FixtureFinishAction(label:'Akhiri sesi contoh', hasDrafts:nav.workout.hasDrafts, onFinish: () {
          var ok=false;change(()=>ok=nav.finishFixture());return ok;
        }),
        const Text('Tidak menghasilkan workout aktual atau catatan tersimpan.'),
      ],
      'summary' => <Widget>[SampleSummary(workout: nav.workout), SessionNotesSummary(notes: nav.sessionNotes.value)],
      'decision-review' => <Widget>[
        AssistantPreview(history: nav.history, onReview: (slot) => change(() => nav.captureReview(slot))),
        ReviewPreview(review: nav.review, stamp: nav.reviewStamp,
          onChoice: (choice) => change(() => nav.respondReview(choice))),
      ],
      'metric-detail' => <Widget>[SampleMetricsPreview(history: nav.history)],
      'history' => <Widget>[HistoryPreview(history: nav.history, onOpen: (id) => change(() => nav.openHistoryDetail(id)))],
      'history-detail' => <Widget>[HistoryDetails(history: nav.history, sequence: nav.selectedHistory)],
      'correct-actual' => <Widget>[CorrectionPreview(history: nav.history, sequence: nav.selectedHistory,
        onCorrect: (sequence, revision, slot, field, value) {
          var ok = false;
          change(() => ok = nav.correctHistory(sequence, revision, slot, field, value));
          return ok;
        })],
      'backup' || 'import' || 'security' || 'data-management' => const <Widget>[
        ProtectedHoldPanel(),
      ],
      'plan-edit' => <Widget>[PlanEditPreview(day: nav.day, ceiling: nav.ceiling,
        draft: nav.planDraft, revision: nav.planContextRevision,
        onPropose: (id, after) { var ok = false; change(() => ok = nav.proposePlanEdit(id, after)); return ok; },
        onRespond: (value) => change(() => nav.respondPlanEdit(value)))],
      'cycle-review' => const <Widget>[CyclePreview()],
      'goals' => <Widget>[ProfileFactsPreview(profile:nav.profile,editable:nav.canEditProfile,
        onMinutes:(v)=>change(()=>nav.setProfileMinutes(v)),onInterest:(v)=>change(()=>nav.setProfileInterest(v)))],
      'sport-schedule' => const <Widget>[SportSchedulePreview()],
      'sport-log' => <Widget>[SportLogPreview(sport: nav.sport, onSelect: (value) => change(() => nav.selectSport(value)),
        onPrepare: () => change(nav.prepareSportEvent), onCapture: () => change(nav.captureSportEvent),
        onCancel: () => change(nav.cancelSportEvent))],
      'measurements' => <Widget>[BodyMassPreview(mass:nav.bodyMass,
        onPrepare: () {var ok=false;change(()=>ok=nav.prepareBodyMass());return ok;},
        onEdit: nav.editBodyMass,
        onCapture: () {var ok=false;change(()=>ok=nav.captureBodyMass());return ok;},
        onCancel: () {var ok=false;change(()=>ok=nav.cancelBodyMass());return ok;})],
      'equipment' => <Widget>[const EquipmentPreview(), EquipmentFixturePreview(gear: nav.gear, editable: nav.canEditGear,
        onMass: (fact, value) => change(() => nav.setGearMass(fact, value)),
        onPairs: (value) => change(() => nav.setGearPairs(value)),
        onPlateCount: (value) => change(() => nav.setGearPlateCount(value)),
        onBasis: (value) => change(() => nav.setGearBasis(value)))],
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
        if (item.id != 'active')
        LabAction(label: 'Buka ${labContexts[id]!.label}', primary:false,
          onPressed: nav.canOpen(id) ? () => change(() => nav.open(id)) : null,
          state: nav.canOpen(id) ? LabActionState.ready : LabActionState.unavailable,
          reason: nav.canOpen(id) ? null : 'Konteks belum mengizinkan navigasi.'),
    ]);
  }
}
