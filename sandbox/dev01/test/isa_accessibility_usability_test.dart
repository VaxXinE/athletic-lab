import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:athletic_lab_dev01/app/athletic_lab_app.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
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
void main(){
  test('active guide binds exact selected candidate ID and no stale guide on other branch',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    expect(n.selectTarget('sample-2'),isTrue);expect(n.open('guide'),isTrue);
    expect(n.guideId,'floor-press');n.back();
    expect(n.selectTarget('sample-3'),isTrue);n.open('guide');expect(n.guideId,'one-arm-row');
    n.select(AppSection.program);n.open('catalog');n.open('guide');expect(n.guideId,isNull);
    n.select(AppSection.workout);expect(n.guideId,'one-arm-row');
    n.pause();expect(n.current,'train');expect(n.guideId,isNull);
  });
  test('paused shortcut clears stale workout subroute without resuming or losing draft',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout);
    expect(n.reviewPausedSession(),isFalse);
    n.startOrResume();n.open('set-entry');n.editSet(Field.totalGrams,'5000');
    n.back();n.open('readiness');n.setHold(true);
    expect(n.current,'readiness');expect(n.session,PreviewSession.paused);
    n.select(AppSection.home);
    expect(n.reviewPausedSession(),isTrue);
    expect(n.current,'train');expect(n.hold,isTrue);
    expect(n.session,PreviewSession.paused);
    expect(n.workout.draft[Field.totalGrams],'5000');
    expect(n.startOrResume(),isFalse);
    expect(n.finishPausedFixture(),isFalse);
    expect(n.discardPausedDraft('sample-1'),isTrue);
    expect(n.finishPausedFixture(),isTrue);
    expect(n.reviewPausedSession(),isFalse);
  });
  testWidgets('primary action precedes optional roster; focused set action unique',(tester)async{
    await tester.pumpWidget(const AthleticLabApp());
    await tapLabel(tester,'Buka contoh siap');await tapLabel(tester,'Latihan');
    expect(tester.getTopLeft(find.text('Mulai sesi contoh')).dy,
      lessThan(tester.getTopLeft(find.text('7 slot · 1 per mode')).dy));
    await tapLabel(tester,'Mulai sesi contoh');
    expect(find.text('Buka Catat set'),findsOneWidget);
    expect(tester.getTopLeft(find.text('Buka Catat set')).dy,
      lessThan(tester.getTopLeft(find.text('Pilih slot & lihat cakupan sesi')).dy));
    await tapLabel(tester,'Pilih slot & lihat cakupan sesi');
    await tapLabel(tester,'DB Floor Press · Set 1');
    await tapLabel(tester,'Buka Catat set');
    expect(find.byType(TextField),findsNWidgets(3));
    expect(tester.takeException(),isNull);
  });
  testWidgets('keyboard inset hides tabs but keeps stop, draft survives explicit pause',(tester)async{
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewInsets);
    tester.view.devicePixelRatio=1;tester.view.physicalSize=const Size(390,844);
    await tester.pumpWidget(const AthleticLabApp());
    await tapLabel(tester,'Buka contoh siap');await tapLabel(tester,'Latihan');
    await tapLabel(tester,'Mulai sesi contoh');await tapLabel(tester,'Buka Catat set');
    final field=find.byType(TextField).first;
    await tester.ensureVisible(field);await tester.enterText(field,'5000');
    tester.view.viewInsets=const FakeViewPadding(bottom:300);await tester.pumpAndSettle();
    expect(find.byType(NavigationBar),findsNothing);
    expect(find.text('Stop sesi contoh').hitTestable(),findsOneWidget);
    await tapLabel(tester,'Stop sesi contoh');
    tester.view.resetViewInsets();await tester.pumpAndSettle();
    expect(find.text('Lanjutkan sesi contoh'),findsOneWidget);
    await tapLabel(tester,'Lanjutkan sesi contoh');await tapLabel(tester,'Buka Catat set');
    expect(tester.widget<TextField>(find.byType(TextField).first).controller!.text,'5000');
    expect(tester.takeException(),isNull);
  });
  testWidgets('paused shortcut routes directly to train even with retained readiness child',(tester)async{
    await tester.pumpWidget(const AthleticLabApp());
    await tapLabel(tester,'Buka contoh siap');await tapLabel(tester,'Latihan');
    await tapLabel(tester,'Mulai sesi contoh');await tapLabel(tester,'Buka Kesiapan & batasan');
    await tapLabel(tester,'Aktifkan hold contoh');await tapLabel(tester,'Beranda');
    await tapLabel(tester,'Tinjau sesi terjeda');
    expect(find.text('Latihan — preview'),findsOneWidget);
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton,'Lanjutkan sesi contoh')).onPressed,isNull);
    expect(find.text('Tinjau akhir sesi terjeda'),findsOneWidget);
    expect(tester.takeException(),isNull);
  });
}
