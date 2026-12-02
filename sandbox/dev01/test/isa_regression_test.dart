import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_review.dart';
import 'package:athletic_lab_dev01/features/program/domain/sample_program.dart';
import 'package:athletic_lab_dev01/features/program/domain/sample_plan_edit.dart';
import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:athletic_lab_dev01/features/workout/presentation/session_lifecycle_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main(){
  test('successful active actual or skip invalidates review, rejected record does not',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    n.select(AppSection.home);n.open('decision-review');n.captureReview('sample-1');
    final stamp=n.reviewStamp;
    n.select(AppSection.workout);n.open('set-entry');
    expect(n.recordSet(),RecordResult.empty);expect(n.reviewStamp,stamp);
    n.editSet(Field.totalGrams,'5000');expect(n.recordSet(),RecordResult.recorded);
    n.select(AppSection.home);expect(n.review!.isStale(n.reviewStamp),isTrue);
    expect(n.respondReview(ReviewChoice.acknowledged),isFalse);
    n.captureReview('sample-1');n.select(AppSection.workout);n.back();
    n.selectTarget('sample-2');n.open('set-entry');expect(n.skipSet(),isTrue);
    n.select(AppSection.home);expect(n.review!.isStale(n.reviewStamp),isTrue);
  });
  test('active actual invalidates pending future-plan review without applying a target',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    n.select(AppSection.program);n.selectDay(SampleDay.fri);n.open('plan-edit');
    expect(n.proposePlanEdit('seed-v03-fri-1',0),isTrue);
    n.select(AppSection.workout);n.open('set-entry');n.editSet(Field.reps,'12');
    expect(n.recordSet(),RecordResult.recorded);
    n.select(AppSection.program);
    expect(n.planDraft!.stale(n.planContextRevision),isTrue);
    expect(n.respondPlanEdit(PlanDraftResponse.deferred),isFalse);
    expect(n.planDraft!.applied,isFalse);
  });
  test('hold from active readiness retains legal readiness, no implicit resume',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    n.open('readiness');expect(n.setHold(true),isTrue);
    expect(n.current,'readiness');expect(n.session,PreviewSession.paused);
    expect(n.setHold(false),isTrue);expect(n.session,PreviewSession.paused);
    n.back();expect(n.current,'train');expect(n.startOrResume(),isTrue);
  });
  test('same branch selection preserves scoped HOLD but switching drops it',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.profile);
    n.open('backup');n.open('export');n.select(AppSection.profile);
    expect(n.current,'export');n.select(AppSection.home);n.select(AppSection.profile);
    expect(n.current,'backup');
  });
  testWidgets('finish rejection is announced without false success',(tester)async{
    var calls=0;
    await tester.pumpWidget(MaterialApp(home:Scaffold(body:FixtureFinishAction(
      label:'Akhiri sesi contoh',hasDrafts:false,onFinish:(){calls++;return false;}))));
    await tester.tap(find.text('Akhiri sesi contoh'));await tester.pump();
    expect(calls,1);
    expect(find.textContaining('Akhir sesi tidak terkonfirmasi'),findsOneWidget);
    expect(find.text('Sesi contoh berakhir'),findsNothing);
  });
}
