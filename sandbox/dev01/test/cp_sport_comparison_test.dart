import 'package:athletic_lab_dev01/features/sport/domain/sample_sport.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_metrics.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_evidence.dart';
import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:flutter_test/flutter_test.dart';
SampleWorkout record(String reps) => SampleWorkout()..edit(Field.totalGrams,'5000')..edit(Field.reps,reps)..record()..seal();
void main(){
  test('event capture explicit, immutable, known zero distinct and no duplicate',(){
    final s=SampleSport();
    expect(s.capture(),isFalse);
    expect(s.prepare(),isTrue);s.select(SportScenario.observed);
    expect(s.capture(),isTrue);expect(s.capture(),isFalse);
    s.prepare();s.select(SportScenario.estimated);s.capture();
    s.prepare();s.select(SportScenario.zeroContacts);s.capture();
    s.prepare();s.capture();
    expect(s.entries.map((e)=>e.sequence),[1,2,3,4]);
    expect(s.totals.observedSeconds,BigInt.from(5400));
    expect(s.totals.estimatedSeconds,BigInt.from(3600));
    expect(s.totals.observedContacts,BigInt.from(12));
    expect(s.totals.estimatedContacts,BigInt.from(12));
    expect(s.totals.unknownContacts,1);
    expect(s.totals.auNumerator,BigInt.from(18000));expect(s.totals.auKnown,2);
    expect(()=>s.entries.clear(),throwsUnsupportedError);
  });
  test('unknown subtotal is null; known zero is not null; cancel no event',(){
    final s=SampleSport()..prepare()..capture();
    expect(s.totals.auNumerator,isNull);
    expect(s.totals.observedContacts,isNull);
    s.prepare();s.select(SportScenario.zeroContacts);s.capture();
    expect(s.totals.auNumerator,BigInt.zero);expect(s.totals.observedContacts,BigInt.zero);
    s.prepare();s.cancel();expect(s.entries.length,2);
  });
  test('sport history guarded by context and cleared only at destructive root',(){
    final n=PreviewNavigation()..openReadyFixture();
    expect(n.prepareSportEvent(),isFalse);
    n.open('sport-schedule');n.open('sport-log');expect(n.prepareSportEvent(),isTrue);
    n.selectSport(SportScenario.observed);expect(n.captureSportEvent(),isTrue);
    n.enterRoot(PreviewRoot.locked);expect(n.sport.entries.length,1);
    expect(n.captureSportEvent(),isFalse);
    n.enterRoot(PreviewRoot.boot);expect(n.sport.entries,isEmpty);
  });
  test('adjacent deltas preserve correction and refuse gaps',(){
    final h=SampleHistory()..capture(1,record('12'))..capture(2,record('10'));
    List<FixtureFieldDelta> deltas()=>adjacentRepDeltas(slotEvidence(h.sessions,'sample-1'));
    expect(deltas().single.delta,BigInt.from(-2));
    expect(h.correct(2,0,'sample-1',Field.reps,13),isTrue);
    expect(deltas().single.delta,BigInt.one);
    expect(h.originals.last.actuals['sample-1']!.fields[Field.reps],10);
    h.capture(3,SampleWorkout()..seal());expect(deltas(),isEmpty);
  });
}
