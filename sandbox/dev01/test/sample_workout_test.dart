import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  test('invalid input leaves actual unchanged', () {
    final w = SampleWorkout()..edit(Field.totalGrams, '5000')..edit(Field.reps, 'bad');
    expect(w.record(), RecordResult.invalid);
    expect(w.actuals, isEmpty);
  });
  test('partial side completes same slot without replacing observed values', () {
    final w = SampleWorkout()..select('sample-3')..edit(Field.leftGrams, '5000')..edit(Field.leftReps, '12');
    expect(w.record(), RecordResult.recorded);
    expect(w.actual!.outcome, SetOutcome.partial);
    expect(w.edit(Field.leftReps, '99'), isFalse);
    w.edit(Field.rightGrams, '5000'); w.edit(Field.rightReps, '10');
    expect(w.record(), RecordResult.recorded);
    expect(w.actual!.outcome, SetOutcome.complete);
    expect(w.actual!.fields[Field.leftReps], 12);
    expect(w.actuals.length, 1);
    expect(w.record(), RecordResult.terminal);
  });
  test('skip does not erase a draft or fabricate zero', () {
    final w = SampleWorkout()..edit(Field.reps, '0');
    expect(w.skip(), isFalse);
    w.discardDraft();
    expect(w.skip(), isTrue);
    expect(w.actual!.fields, isEmpty);
    expect(w.actual!.outcome, SetOutcome.skipped);
  });
  test('pause and lock block recording and preserve fixture; reset clears it', () {
    final n = PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume()..open('set-entry');
    n.editSet(Field.totalGrams, '5000');
    n.pause();
    expect(n.recordSet(), RecordResult.blocked);
    expect(n.workout.draft[Field.totalGrams], '5000');
    n.enterRoot(PreviewRoot.locked);
    expect(n.recordSet(), RecordResult.blocked);
    n.enterRoot(PreviewRoot.boot);
    expect(n.workout.draft, isEmpty);
  });
  test('finish blocked by unsolved draft; terminal sealed', () {
    final n = PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume()..open('set-entry');
    n.editSet(Field.reps, '12');
    n.back(); n.open('session-actions');
    expect(n.finishFixture(), isFalse);
    n.back(); n.open('set-entry'); n.recordSet();
    n.back(); n.open('session-actions');
    expect(n.finishFixture(), isTrue);
    expect(n.workout.sealed, isTrue);
    expect(n.workout.record(), RecordResult.terminal);
  });
}
