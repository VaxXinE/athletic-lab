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
  testWidgets('sample recording survives pause and appears in summary', (tester) async {
    await tester.pumpWidget(const AthleticLabApp());
    await tapLabel(tester, 'Buka contoh siap');
    await tapLabel(tester, 'Latihan');
    await tapLabel(tester, 'Mulai sesi contoh');
    await tapLabel(tester, 'Buka Catat set');
    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(2));
    await tester.ensureVisible(fields.at(0));
    await tester.enterText(fields.at(0), '5000');
    await tester.ensureVisible(fields.at(1));
    await tester.enterText(fields.at(1), '12');
    await tapLabel(tester, 'Catat observasi contoh');
    expect(find.text('Status dalam memori: complete'), findsOneWidget);
    await tapLabel(tester, 'Stop sesi contoh');
    await tapLabel(tester, 'Lanjutkan sesi contoh');
    await tapLabel(tester, 'Buka Opsi sesi & penghentian');
    await tapLabel(tester, 'Akhiri sesi contoh');
    expect(find.text('Lengkap: 1'), findsOneWidget);
    expect(find.text('Belum dicatat: 2'), findsOneWidget);
  });
}
