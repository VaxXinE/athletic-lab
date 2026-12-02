import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_evidence.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_assistant.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('default remains seven; expanded roster has distinct stable slots', () {
    final w = SampleWorkout();
    expect(w.targets.length, 7);
    w.reset(expanded: true);
    expect(w.targets.length, 14);
    expect(w.targets.map((t) => t.id).toSet().length, 14);
    expect(w.targets.where((t) => t.mode == ExecutionMode.unilateralExternal).length, 2);
    expect(() => w.targets.clear(), throwsUnsupportedError);
  });
  test('two sets isolate drafts and actuals, no duplicate terminal', () {
    final w = SampleWorkout()..reset(expanded: true);
    w.edit(Field.totalGrams, '5000'); w.edit(Field.reps, '12');
    expect(w.select('sample-1-set-2'), isTrue);
    expect(w.draft, isEmpty);
    w.edit(Field.totalGrams, '5000'); w.edit(Field.reps, '10');
    expect(w.record(), RecordResult.recorded);
    expect(w.record(), RecordResult.terminal);
    expect(w.hasDraftFor('sample-1'), isTrue);
    w.select('sample-1'); expect(w.record(), RecordResult.recorded);
    expect(w.actuals['sample-1']!.fields[Field.reps], 12);
    expect(w.actuals['sample-1-set-2']!.fields[Field.reps], 10);
    expect(w.hasDrafts, isFalse);
  });
  test('size choice cannot change active or paused roster; lock preserves fixture', () {
    final n = PreviewNavigation()..openReadyFixture()..select(AppSection.workout);
    expect(n.selectFixtureSize(true), isTrue);
    n.startOrResume();
    expect(n.workout.targets.length, 14);
    n.pause();
    expect(n.selectFixtureSize(false), isFalse);
    n.enterRoot(PreviewRoot.locked); n.openReadyFixture(); n.select(AppSection.workout);
    n.startOrResume();
    expect(n.workout.targets.length, 14);
    n.enterRoot(PreviewRoot.boot);
    expect(n.workout.targets.length, 7);
    expect(n.expandedFixture, isFalse);
  });
  test('history retains roster through reset and known-field correction', () {
    final w = SampleWorkout()..reset(expanded: true)..select('sample-1-set-2')
      ..edit(Field.totalGrams, '5000')..edit(Field.reps, '10')..record()..seal();
    final h = SampleHistory()..capture(1, w);
    w.reset();
    expect(h.sessions.single.roster.length, 14);
    expect(h.sessions.single.pending, 13);
    expect(h.correct(1,0,'sample-1-set-2',Field.reps,11),isTrue);
    expect(h.sessions.single.roster.length,14);
    expect(h.originals.single.actuals['sample-1-set-2']!.fields[Field.reps],10);
    expect(h.sessions.single.actuals['sample-1-set-2']!.fields[Field.reps],11);
  });
  test('outside roster is distinct from missing and cannot create favorable pair', () {
    final w = SampleWorkout()..reset(expanded:true)..select('sample-1-set-2')
      ..edit(Field.totalGrams,'5000')..edit(Field.reps,'12')..record()..seal();
    final h = SampleHistory()..capture(1,w);
    h.capture(2,SampleWorkout()..seal());
    h.capture(3,SampleWorkout()..reset(expanded:true)..seal());
    final rows = slotEvidence(h.sessions,'sample-1-set-2');
    expect(rows.map((r)=>r.coverage),[ObservationCoverage.complete,ObservationCoverage.notInRoster,ObservationCoverage.missing]);
    expect(rows.where((r)=>r.inRoster).length,2);
    expect(assessSample(h,'sample-1-set-2').latestPairSameFixtureLoad,isFalse);
    expect(assessSample(h,'sample-1-set-2').canEscalate,isFalse);
  });
}
