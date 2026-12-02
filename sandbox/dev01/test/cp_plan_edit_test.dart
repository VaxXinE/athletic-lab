import 'package:athletic_lab_dev01/features/program/domain/sample_program.dart';
import 'package:athletic_lab_dev01/features/program/domain/sample_plan_edit.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  test('only explicit optional reduction proposals, never apply', () {
    expect(SamplePlanEdit.propose(SampleDay.mon,SeedCeiling.a,'seed-v03-mon-1',0,0),isNull);
    expect(SamplePlanEdit.propose(SampleDay.fri,SeedCeiling.a,'seed-v03-fri-1',2,0),isNull);
    final d=SamplePlanEdit.propose(SampleDay.fri,SeedCeiling.a,'seed-v03-fri-1',0,0)!;
    expect(d.row.slots,1); expect(d.after,0); expect(d.canApply,isFalse);
    expect(d.respond(PlanDraftResponse.deferred,0),isTrue);
    expect(d.respond(PlanDraftResponse.declined,0),isFalse);
    expect(d.applied,isFalse);
    expect(candidateSlotCount(SampleDay.fri,SeedCeiling.a),7);
  });
  test('future draft does not modify active roster, pause makes review stale', () {
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    final roster=n.workout.targets;
    n.select(AppSection.program); n.selectDay(SampleDay.fri); n.open('plan-edit');
    expect(n.proposePlanEdit('seed-v03-fri-1',0),isTrue);
    expect(n.workout.targets,same(roster));
    n.pause();
    expect(n.planDraft!.stale(n.planContextRevision),isTrue);
    expect(n.respondPlanEdit(PlanDraftResponse.deferred),isFalse);
    n.enterRoot(PreviewRoot.locked);
    expect(n.planDraft,isNull);
  });
}
