import 'package:athletic_lab_dev01/features/intelligence/domain/sample_evidence.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_metrics.dart';
import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:athletic_lab_dev01/features/sport/domain/sample_sport.dart';
import 'package:athletic_lab_dev01/features/measurements/domain/sample_body_mass.dart';
import 'package:flutter_test/flutter_test.dart';

SampleWorkout complete(String reps,{String? rir}){
  final w=SampleWorkout()..reset(includedSlots:{'sample-1'});
  w.edit(Field.totalGrams,'5000');w.edit(Field.reps,reps);
  if(rir!=null)w.editRir(rir);
  w.record();w.seal();return w;
}
void main(){
  test('history filters read effective revisions and do not mutate evidence',(){
    final h=SampleHistory()..capture(1,complete('12'))..capture(2,SampleWorkout()..seal())..capture(3,complete('10'));
    expect(filterHistory(h,FixtureHistoryFilter.unresolved).map((s)=>s.sequence),[2]);
    expect(filterHistory(h,FixtureHistoryFilter.corrected),isEmpty);
    h.correct(3,0,'sample-1',Field.reps,13);
    expect(filterHistory(h,FixtureHistoryFilter.corrected).single.actuals['sample-1']!.fields[Field.reps],13);
    expect(h.originals.last.actuals['sample-1']!.fields[Field.reps],10);
    expect(adjacentRepDeltas(slotEvidence(h.sessions,'sample-1')),isEmpty);
  });
  test('contiguous window keeps gap and outside roster, exact RIR median with coverage',(){
    final h=SampleHistory();
    for(var i=1;i<=4;i++){h.capture(i,complete('12',rir:'${i+1}'));}
    h.capture(5,complete('12'));
    final absent=SampleWorkout()..reset(includedSlots:{'sample-2'})..seal();
    h.capture(6,absent);
    final rows=slotEvidence(h.sessions,'sample-1');
    final all=FixtureSlotReport(rows);
    expect(all.rirMedianTwice,BigInt.from(7));expect(all.rirValues.length,4);expect(all.rirApplicable,5);
    final recent=FixtureSlotReport(latestFixtureRows(rows,3));
    expect(recent.total,3);expect(recent.coverage[ObservationCoverage.notInRoster],1);
    expect(recent.rirMedianTwice,BigInt.from(10));expect(recent.rirApplicable,2);
    expect(adjacentRepDeltas(rows),isEmpty);
    expect(()=>latestFixtureRows(rows,0),throwsArgumentError);
  });
  test('unknown RIR distinct from known zero, partial not counted as complete',(){
    final w=SampleWorkout()..editRir('4')..edit(Field.totalGrams,'5000')..record()..seal();
    final h=SampleHistory()..capture(1,complete('12',rir:'0'))..capture(2,complete('12'))..capture(3,w);
    final report=FixtureSlotReport(slotEvidence(h.sessions,'sample-1'));
    expect(report.rirMedianTwice,BigInt.zero);expect(report.rirApplicable,2);
    expect(report.coverage[ObservationCoverage.partial],1);
    expect(FixtureSlotReport([]).rirMedianTwice,isNull);
  });
  test('sport filter does not change global totals or evidence revision',(){
    final s=SampleSport();
    for(final scenario in SportScenario.values){s.prepare();s.select(scenario);s.capture();}
    final rev=s.revision;
    expect(filterSportByDuration(s.entries,SportProvenance.observed).length,2);
    expect(filterSportByDuration(s.entries,SportProvenance.estimated).length,1);
    expect(filterSportByDuration(s.entries,SportProvenance.unknown).length,1);
    expect(s.totals.count,4);expect(s.totals.auNumerator,BigInt.from(18000));expect(s.revision,rev);
  });
  test('body mass delta needs two observations; signed exact value, no draft credit',(){
    final m=SampleBodyMass()..prepare()..edit('60000')..capture();
    expect(m.latestDeltaGrams,isNull);
    m.prepare();m.edit('59000');expect(m.latestDeltaGrams,isNull);m.capture();
    expect(m.latestDeltaGrams,BigInt.from(-1000));
    m.prepare();m.edit('59000');m.capture();expect(m.latestDeltaGrams,BigInt.zero);
    m.clear();expect(m.latestDeltaGrams,isNull);
  });
}
