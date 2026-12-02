import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:athletic_lab_dev01/features/workout/presentation/sample_logging.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_evidence.dart';
import 'package:athletic_lab_dev01/features/intelligence/presentation/history_preview.dart';
import 'package:athletic_lab_dev01/features/sport/domain/sample_sport.dart';
import 'package:athletic_lab_dev01/features/sport/presentation/sport_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> tapLabel(WidgetTester tester,String text) async {
  final finder=find.text(text);
  expect(finder,findsOneWidget);
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}
void main(){
  testWidgets('RIR detail collapsed by default; discard clears optional draft and input',(tester)async{
    final w=SampleWorkout();
    await tester.pumpWidget(MaterialApp(home:Scaffold(body:SingleChildScrollView(child:
      SampleSetEditor(workout:w,onEdit:w.edit,onRecord:w.record,onSkip:w.skip,onDiscard:w.discardDraft,onRir:w.editRir)))));
    expect(find.byType(TextField),findsNWidgets(2));
    await tapLabel(tester,'Detail opsional · RIR');
    final field=find.byWidgetPredicate((w)=>w is TextField && w.decoration?.labelText=='RIR contoh');
    expect(field,findsOneWidget);
    await tester.ensureVisible(field);await tester.enterText(field,'3');await tester.pump();
    expect(w.rirDraft,'3');
    await tapLabel(tester,'Buang draft contoh');
    expect(w.hasDrafts,isFalse);
    expect(tester.widget<TextField>(field).controller!.text,isEmpty);
    expect(tester.takeException(),isNull);
  });
  testWidgets('history filter is display-only and exposes corrected effective snapshot',(tester)async{
    final w=SampleWorkout()..reset(includedSlots:{'sample-1'})..edit(Field.totalGrams,'5000')..edit(Field.reps,'12')..record()..seal();
    final h=SampleHistory()..capture(1,w)..capture(2,SampleWorkout()..seal());
    h.correct(1,0,'sample-1',Field.reps,13);
    final rev=h.revision;
    await tester.pumpWidget(MaterialApp(home:Scaffold(body:SingleChildScrollView(child:
      HistoryPreview(history:h,onOpen:(_){})))));
    await tapLabel(tester,'Pernah dikoreksi');
    expect(find.text('Lihat sesi contoh 1'),findsOneWidget);
    expect(find.text('Lihat sesi contoh 2'),findsNothing);
    expect(h.revision,rev);
    await tapLabel(tester,'Semua sesi');
    expect(find.text('Lihat sesi contoh 2'),findsOneWidget);
    expect(tester.takeException(),isNull);
  });
  testWidgets('sport provenance filter leaves all-event subtotal intact',(tester)async{
    final sport=SampleSport()..prepare()..select(SportScenario.observed)..capture()
      ..prepare()..select(SportScenario.estimated)..capture();
    final rev=sport.revision;
    await tester.pumpWidget(MaterialApp(home:Scaffold(body:SingleChildScrollView(child:
      SportLogPreview(sport:sport,onSelect:(_){},onPrepare:(){},onCapture:(){},onCancel:(){})))));
    await tapLabel(tester,'Durasi estimated');
    expect(find.text('Event contoh 1'),findsNothing);
    expect(find.text('Event contoh 2'),findsOneWidget);
    expect(find.text('Event tercatat: 2'),findsOneWidget);
    expect(sport.revision,rev);
    expect(tester.takeException(),isNull);
  });
}
