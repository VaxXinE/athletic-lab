import 'package:athletic_lab_dev01/core/design/app_theme.dart';
import 'package:athletic_lab_dev01/core/design/lab_components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget host(Widget child, {Brightness brightness = Brightness.light}) => MaterialApp(
  theme: AppTheme.build(brightness),
  home: Scaffold(body: SingleChildScrollView(child: Padding(
    padding: const EdgeInsets.all(16), child: child))),
);

void main() {
  testWidgets('busy and unavailable actions have no callback; stop remains enabled', (tester) async {
    var calls = 0;
    var stops = 0;
    await tester.pumpWidget(host(Column(children: [
      LabAction(label: 'Simpan contoh', onPressed: () => calls++, state: LabActionState.busy),
      LabAction(label: 'Tidak tersedia', onPressed: () => calls++,
        state: LabActionState.unavailable, reason: 'Konteks belum lengkap.'),
      LabSafetyStop(onStop: () => stops++),
    ])));
    final button = tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Sedang diproses: Simpan contoh'));
    expect(button.onPressed, isNull);
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Tidak tersedia')).onPressed, isNull);
    expect(find.text('Konteks belum lengkap.'), findsOneWidget);
    await tester.tap(find.text('Hentikan aktivitas'));
    expect(stops, 1);
    expect(calls, 0);
  });

  testWidgets('action emits one callback per tap', (tester) async {
    var calls = 0;
    await tester.pumpWidget(host(LabAction(label: 'Tinjau', onPressed: () => calls++)));
    await tester.tap(find.text('Tinjau'));
    expect(calls, 1);
  });

  testWidgets('input keeps decimal spelling and caller error', (tester) async {
    final controller = TextEditingController();
    final focus = FocusNode();
    addTearDown(controller.dispose);
    addTearDown(focus.dispose);
    var observed = '';
    await tester.pumpWidget(host(LabInput(label: 'Beban', unit: 'kg',
      controller: controller, focusNode: focus, error: 'Periksa angka',
      onChanged: (value) => observed = value)));
    await tester.enterText(find.byType(TextField), '5,50');
    expect(controller.text, '5,50');
    expect(observed, '5,50');
    expect(find.text('Periksa angka'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('selection starts unknown and emits chosen value', (tester) async {
    String? observed;
    await tester.pumpWidget(host(LabSelection<String>(label: 'Mode',
      options: const {'a': 'Shared', 'b': 'Timed'},
      selected: null, onSelected: (value) => observed = value)));
    expect(tester.widgetList<ChoiceChip>(find.byType(ChoiceChip)).every((w) => !w.selected), isTrue);
    await tester.tap(find.text('Timed'));
    expect(observed, 'b');
  });

  testWidgets('uncertain timer does not invent duration or enable skip', (tester) async {
    var skips = 0;
    await tester.pumpWidget(host(LabTimer(remainingSeconds: null, onAdjust: () {}, onSkip: () => skips++)));
    expect(find.text('—:—'), findsOneWidget);
    expect(find.text('0:00'), findsNothing);
    expect(tester.widget<OutlinedButton>(find.widgetWithText(OutlinedButton, 'Lewati contoh istirahat')).onPressed, isNull);
    expect(skips, 0);
  });

  testWidgets('known timer shows zero only for a known zero', (tester) async {
    await tester.pumpWidget(host(LabTimer(remainingSeconds: 0, onAdjust: () {}, onSkip: () {})));
    expect(find.text('0:00'), findsOneWidget);
  });

  testWidgets('stale proposal cannot accept but can decline or defer', (tester) async {
    var accepted = 0;
    var deferred = 0;
    await tester.pumpWidget(host(LabDecisionDelta(before: '5 kg', after: '6 kg', evidence: 'Fixture',
      scope: 'Contoh', stale: true, onAccept: () => accepted++,
      onDecline: () {}, onDefer: () => deferred++)));
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Setujui contoh')).onPressed, isNull);
    await tester.ensureVisible(find.text('Tunda contoh'));
    await tester.tap(find.text('Tunda contoh'));
    expect(deferred, 1);
    expect(accepted, 0);
  });

  testWidgets('chart preserves unknown gap and exact count table', (tester) async {
    await tester.pumpWidget(host(const LabCountChart(maximum: 15, unit: 'reps', points: [
      LabChartPoint('A', 0), LabChartPoint('B', null), LabChartPoint('C', 12),
    ])));
    expect(find.text('B: Belum diketahui'), findsOneWidget);
    expect(find.text('A: 0 reps'), findsOneWidget);
    expect(find.text('C: 12 reps'), findsOneWidget);
    expect(find.text('Celah · tidak tersedia'), findsOneWidget);
  });

  testWidgets('all generic state variants render in both themes', (tester) async {
    for (final brightness in Brightness.values) {
      for (final state in LabState.values) {
        await tester.pumpWidget(host(LabStateSurface(state: state), brightness: brightness));
        expect(find.byType(PreviewNotice), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    }
  });

  testWidgets('reversible dialog cancel returns false', (tester) async {
    bool? answer;
    await tester.pumpWidget(host(Builder(builder: (context) => TextButton(
      onPressed: () async {
        answer = await showLabChoiceDialog(context, title: 'Contoh', message: 'Reset memori saja', confirmLabel: 'Reset');
      }, child: const Text('Buka'),
    ))));
    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(answer, isFalse);
  });
}
