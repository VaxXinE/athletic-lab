import 'package:athletic_lab_dev01/app/athletic_lab_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> tapLabel(WidgetTester tester, String label) async {
  final finder = find.text(label);
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}
void main() {
  testWidgets('HOLD review acknowledgement never enables program change', (tester) async {
    await tester.pumpWidget(const AthleticLabApp());
    await tapLabel(tester, 'Buka contoh siap');
    await tapLabel(tester, 'Buka Tinjau rekomendasi');
    await tapLabel(tester, 'Ambil snapshot review contoh');
    final button = find.widgetWithText(FilledButton, 'Setujui perubahan program');
    expect(tester.widget<FilledButton>(button).onPressed, isNull);
    await tapLabel(tester, 'Tandai HOLD telah ditinjau');
    expect(find.text('HOLD telah ditinjau (bukan approval perubahan)'), findsOneWidget);
    expect(tester.widget<FilledButton>(button).onPressed, isNull);
    expect(find.text('Delta: tidak tersedia · Applied: tidak ada'), findsOneWidget);
  });
}
