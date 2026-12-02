import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:athletic_lab_dev01/app/athletic_lab_app.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/protected_integration_boundary.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_review.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_metrics.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_evidence.dart';
import 'package:athletic_lab_dev01/features/program/domain/sample_program.dart';
import 'package:athletic_lab_dev01/features/program/domain/sample_plan_edit.dart';
import 'package:athletic_lab_dev01/features/catalog/domain/sample_equipment.dart';
import 'package:athletic_lab_dev01/features/sport/domain/sample_sport.dart';
import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/sample_session_notes.dart';
import 'package:athletic_lab_dev01/features/workout/domain/sample_rest.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> tapLabel(WidgetTester tester,String label) async {
  final finder=find.text(label);
  expect(finder,findsOneWidget,reason:label);
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}
void verifyHold(){
  for(final op in ProtectedOperation.values){
    expect(ProtectedIntegrationBoundary.admission(op),ProtectedAdmission.hold);
  }
  expect(ProtectedIntegrationBoundary.durableConfirmationAvailable,isFalse);
  expect(ProtectedIntegrationBoundary.providerConnected,isFalse);
  expect(ProtectedIntegrationBoundary.nativeSecurityConnected,isFalse);
}
void recordShared(PreviewNavigation n,String reps){
  expect(n.open('set-entry'),isTrue);
  expect(n.editSet(Field.totalGrams,'5000'),isTrue);
  expect(n.editSet(Field.reps,reps),isTrue);
  expect(n.recordSet(),RecordResult.recorded);
  expect(n.back(),isTrue);
}
void finishActive(PreviewNavigation n){
  expect(n.open('session-actions'),isTrue);
  expect(n.finishFixture(),isTrue);
  expect(n.current,'summary');
}
void main(){
  test('ISA-JA onboarding, plan, gear, two sets, timer interruption and paused partial finish',(){
    final n=PreviewNavigation();
    expect(n.startOrResume(),isFalse);
    expect(n.beginSetup(),isTrue);
    for(var i=0;i<3;i++){expect(n.nextSetup(),isTrue);}
    expect(n.ready,isTrue);
    n.select(AppSection.program);expect(n.selectDay(SampleDay.fri),isTrue);
    n.open('plan-detail');expect(n.selectCeiling(SeedCeiling.c),isTrue);
    n.open('plan-edit');expect(n.proposePlanEdit('seed-v03-fri-1',0),isTrue);
    expect(n.respondPlanEdit(PlanDraftResponse.deferred),isTrue);
    expect(n.planDraft!.applied,isFalse);
    n.select(AppSection.profile);n.open('equipment');
    expect(n.setGearMass(FixtureGearFact.handle,1000),isTrue);
    expect(n.setGearMass(FixtureGearFact.collar,100),isTrue);
    expect(n.setGearPairs(0),isTrue);
    expect(n.gear.assembledGrams,1200);expect(n.gear.canPrescribe,isFalse);
    n.select(AppSection.workout);expect(n.selectFixtureSize(true),isTrue);
    expect(n.startOrResume(),isTrue);
    expect(n.reportSessionPart(SessionPart.warmup,PartReport.reportedDone),isTrue);
    recordShared(n,'12');
    expect(n.selectTarget('sample-1-set-2'),isTrue);
    n.open('set-entry');n.editSet(Field.totalGrams,'5000');
    expect(n.recordSet(),RecordResult.recorded);
    n.editSet(Field.reps,'10');n.back();n.open('rest');
    expect(n.startRest(1000),isTrue);expect(n.rest.remainingAt(2000),89);
    n.select(AppSection.home);expect(n.rest.state,SampleRestState.uncertain);
    n.open('readiness');n.setHold(true);
    expect(n.session,PreviewSession.paused);n.select(AppSection.workout);
    expect(n.current,'train');expect(n.startOrResume(),isFalse);
    expect(n.finishPausedFixture(),isFalse);
    expect(n.discardPausedDraft('sample-1-set-2'),isTrue);
    expect(n.finishPausedFixture(),isTrue);
    final session=n.history.sessions.single;
    expect(session.roster.length,14);expect(session.pending,12);
    expect(session.count(SetOutcome.complete),1);expect(session.count(SetOutcome.partial),1);
    expect(session.actuals['sample-1-set-2']!.fields[Field.reps],isNull);
    expect(session.notes.warmup,PartReport.reportedDone);
    expect(session.notes.cooldown,PartReport.unknown);
    expect(n.finishPausedFixture(),isFalse);verifyHold();
  });
  test('ISA-JB correction invalidates review, sport provenance remains separate, mass is isolated',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    recordShared(n,'12');finishActive(n);n.back();n.startOrResume();
    recordShared(n,'10');finishActive(n);
    expect(adjacentRepDeltas(slotEvidence(n.history.sessions,'sample-1')).single.delta,BigInt.from(-2));
    n.select(AppSection.home);n.open('decision-review');n.captureReview('sample-1');
    n.select(AppSection.progress);n.open('history');n.openHistoryDetail(2);n.open('correct-actual');
    expect(n.correctHistory(2,0,'sample-1',Field.reps,13),isTrue);
    expect(n.correctHistory(2,0,'sample-1',Field.reps,14),isFalse);
    expect(n.history.originals.last.actuals['sample-1']!.fields[Field.reps],10);
    expect(adjacentRepDeltas(slotEvidence(n.history.sessions,'sample-1')).single.delta,BigInt.one);
    n.select(AppSection.home);expect(n.review!.isStale(n.reviewStamp),isTrue);
    expect(n.respondReview(ReviewChoice.acknowledged),isFalse);
    n.captureReview('sample-1');n.back();n.open('sport-schedule');n.open('sport-log');
    for(final scenario in [SportScenario.observed,SportScenario.estimated,SportScenario.zeroContacts,SportScenario.unknown]){
      expect(n.prepareSportEvent(),isTrue);n.selectSport(scenario);expect(n.captureSportEvent(),isTrue);
      expect(n.captureSportEvent(),isFalse);
    }
    expect(n.sport.totals.observedContacts,BigInt.from(12));
    expect(n.sport.totals.estimatedContacts,BigInt.from(12));expect(n.sport.totals.unknownContacts,1);
    expect(n.sport.totals.auNumerator,BigInt.from(18000));expect(n.sport.totals.auKnown,2);
    n.back();n.back();n.open('decision-review');expect(n.review!.isStale(n.reviewStamp),isTrue);
    n.captureReview('sample-1');final stamp=n.reviewStamp;
    n.select(AppSection.progress);n.back();n.back();n.back();n.open('measurements');
    n.prepareBodyMass();n.editBodyMass('60000');expect(n.captureBodyMass(),isTrue);
    expect(n.reviewStamp,stamp);
    n.select(AppSection.home);expect(n.respondReview(ReviewChoice.acknowledged),isTrue);
    expect(n.review!.canAcceptChange,isFalse);expect(n.review!.applied,isFalse);
    expect(n.history.sessions.length,2);verifyHold();
  });
  test('ISA-JC lock preserves volatile draft, reset clears, scoped contexts stay HOLD',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    n.open('set-entry');n.editSet(Field.totalGrams,'5000');
    n.enterRoot(PreviewRoot.locked);expect(n.session,PreviewSession.paused);
    expect(n.recordSet(),RecordResult.blocked);expect(n.select(AppSection.profile),isFalse);
    n.openHelp();expect(n.openReadyFixture(),isFalse);n.back();
    n.openReadyFixture();n.select(AppSection.workout);
    expect(n.session,PreviewSession.paused);expect(n.workout.draft[Field.totalGrams],'5000');
    n.startOrResume();n.open('set-entry');n.editSet(Field.reps,'12');
    expect(n.recordSet(),RecordResult.recorded);n.back();finishActive(n);
    n.select(AppSection.profile);n.open('backup');n.open('import');n.open('restore-preview');verifyHold();
    n.select(AppSection.home);n.select(AppSection.profile);expect(n.current,'import');
    n.enterRoot(PreviewRoot.recovery);expect(n.openReadyFixture(),isFalse);
    expect(n.history.sessions,isEmpty);expect(n.workout.actuals,isEmpty);
    expect(n.openHelp(),isTrue);n.back();n.enterRoot(PreviewRoot.boot);
    expect(n.current,'boot');verifyHold();
  });
  testWidgets('ISA-JD application journey from onboarding to summary and corrected history',(tester)async{
    addTearDown(tester.view.resetPhysicalSize);addTearDown(tester.view.resetDevicePixelRatio);
    tester.view.devicePixelRatio=1;tester.view.physicalSize=const Size(390,1000);
    await tester.pumpWidget(const AthleticLabApp());
    await tapLabel(tester,'Simulasi instalasi awal');
    await tapLabel(tester,'Lanjut contoh peralatan');
    await tapLabel(tester,'Lanjut tinjauan program');
    await tapLabel(tester,'Selesai onboarding contoh');
    await tapLabel(tester,'Latihan');await tapLabel(tester,'Mulai sesi contoh');
    await tapLabel(tester,'Buka Catat set');
    final fields=find.byType(TextField);expect(fields,findsNWidgets(2));
    await tester.ensureVisible(fields.at(0));await tester.enterText(fields.at(0),'5000');
    await tester.ensureVisible(fields.at(1));await tester.enterText(fields.at(1),'12');
    await tapLabel(tester,'Catat observasi contoh');
    await tester.tap(find.byType(BackButton));await tester.pumpAndSettle();
    await tapLabel(tester,'Buka Opsi sesi & penghentian');await tapLabel(tester,'Akhiri sesi contoh');
    expect(find.text('Lengkap: 1'),findsOneWidget);
    await tapLabel(tester,'Progres');await tapLabel(tester,'Buka Riwayat sesi');
    await tapLabel(tester,'Lihat sesi contoh 1');await tapLabel(tester,'Buka Koreksi catatan');
    await tapLabel(tester,'Goblet Squat · Set 1');await tapLabel(tester,'Repetisi');
    await tester.enterText(find.byType(TextField),'13');
    await tapLabel(tester,'Konfirmasi revisi contoh');
    expect(find.text('Revisi contoh dicatat dalam memori; asli tetap ada.'),findsOneWidget);
    await tester.tap(find.byType(BackButton));await tester.pumpAndSettle();
    expect(find.text('Repetisi: 13'),findsOneWidget);expect(find.text('Asli: 12'),findsOneWidget);
    expect(tester.takeException(),isNull);verifyHold();
  });
  testWidgets('ISA-JE visible safety hold then finish without resume, protected surface has no proof',(tester)async{
    addTearDown(tester.view.resetPhysicalSize);addTearDown(tester.view.resetDevicePixelRatio);
    tester.view.devicePixelRatio=1;tester.view.physicalSize=const Size(390,1000);
    await tester.pumpWidget(const AthleticLabApp());
    await tapLabel(tester,'Buka contoh siap');await tapLabel(tester,'Latihan');await tapLabel(tester,'Mulai sesi contoh');
    await tapLabel(tester,'Buka Kesiapan & batasan');await tapLabel(tester,'Aktifkan hold contoh');
    expect(find.text('Hapus hold contoh'),findsOneWidget);
    expect(find.text('Stop sesi contoh'),findsNothing);
    await tester.tap(find.byType(BackButton));await tester.pumpAndSettle();
    final resume=find.widgetWithText(FilledButton,'Lanjutkan sesi contoh');
    expect(tester.widget<FilledButton>(resume).onPressed,isNull);
    await tapLabel(tester,'Tinjau akhir sesi terjeda');await tapLabel(tester,'Konfirmasi akhir sesi terjeda');
    expect(find.text('Sesi contoh berakhir'),findsOneWidget);
    await tapLabel(tester,'Profil');await tapLabel(tester,'Buka Cadangan & pemulihan');await tapLabel(tester,'Buka Buat cadangan');
    expect(find.text('Operasi masih HOLD'),findsOneWidget);expect(find.byType(TextField),findsNothing);
    expect(tester.takeException(),isNull);verifyHold();
  });
}
