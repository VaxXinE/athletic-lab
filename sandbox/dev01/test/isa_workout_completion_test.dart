import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:athletic_lab_dev01/features/workout/domain/sample_rest.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_evidence.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('explicit subset is frozen, nonempty, and history keeps original roster', () {
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout);
    expect(n.selectFixtureSize(true),isTrue);
    for(final t in expandedSampleTargets.skip(1)){expect(n.setFixtureSlot(t.id,false),isTrue);}
    expect(n.setFixtureSlot('sample-1',false),isFalse);
    expect(n.setFixtureSlot('unknown',true),isFalse);
    expect(n.startOrResume(),isTrue);
    expect(n.workout.targets.map((t)=>t.id),['sample-1']);
    expect(n.setFixtureSlot('sample-2',true),isFalse);
    n.open('session-actions');expect(n.finishFixture(),isTrue);
    expect(n.history.sessions.single.pending,1);
    n.back();n.selectFixtureSize(false);n.startOrResume();
    expect(n.workout.targets.length,7);
    expect(n.history.sessions.single.roster.length,1);
    expect(slotEvidence(n.history.sessions,'sample-2').single.coverage,ObservationCoverage.notInRoster);
  });
  test('RIR optional, known zero retained, RIR alone does not create actual',(){
    final w=SampleWorkout();
    expect(w.editRir('0'),isTrue);expect(w.record(),RecordResult.empty);
    expect(w.hasDrafts,isTrue);expect(w.skip(),isFalse);
    w.edit(Field.totalGrams,'5000');expect(w.record(),RecordResult.recorded);
    expect(w.actual!.rir,0);expect(w.actual!.outcome,SetOutcome.partial);
    expect(w.editRir('2'),isFalse);
    w.edit(Field.reps,'12');expect(w.record(),RecordResult.recorded);
    expect(w.actual!.rir,0);expect(w.actual!.outcome,SetOutcome.complete);
    w.seal();final h=SampleHistory()..capture(1,w);
    expect(h.correct(1,0,'sample-1',Field.reps,13),isTrue);
    expect(h.sessions.single.actuals['sample-1']!.rir,0);
    expect(h.originals.single.actuals['sample-1']!.rir,0);
  });
  test('RIR draft isolated, discard explicit, unsupported mode rejected',(){
    final w=SampleWorkout();
    expect(w.editRir('-1'),isFalse);expect(w.editRir('2.5'),isFalse);
    w.editRir('3');w.select('sample-2');expect(w.editRir('3'),isFalse);
    expect(w.rirDraft,isEmpty);w.select('sample-1');expect(w.rirDraft,'3');
    w.discardDraft();expect(w.hasDrafts,isFalse);
    w.edit(Field.reps,'12');w.record();expect(w.actual!.rir,isNull);
  });
  test('timer explicitly bound to selected slot, interruption retains provenance',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    n.open('rest');expect(n.startRest(1000),isTrue);expect(n.rest.slotId,'sample-1');
    expect(n.rest.observed,isFalse);n.back();expect(n.rest.state,SampleRestState.uncertain);
    expect(n.rest.slotId,'sample-1');n.selectTarget('sample-2');n.open('rest');
    expect(n.startRest(3000),isTrue);expect(n.rest.slotId,'sample-2');
    n.pause();expect(n.rest.state,SampleRestState.uncertain);
    n.enterRoot(PreviewRoot.boot);expect(n.rest.slotId,isNull);
  });
}
