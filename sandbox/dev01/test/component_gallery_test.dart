import 'package:athletic_lab_dev01/app/athletic_lab_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> openGallery(WidgetTester tester) async {
  await tester.pumpWidget(const AthleticLabApp());
    await tester.ensureVisible(find.text('Buka contoh siap'));
    await tester.tap(find.text('Buka contoh siap'));
    await tester.pumpAndSettle();
  await tester.tap(find.text('Profil'));
  await tester.pumpAndSettle();
  await tester.ensureVisible(find.text('Buka component gallery'));
  await tester.tap(find.text('Buka component gallery'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('gallery validation focuses invalid field and clears error on edit', (tester) async {
    await openGallery(tester);
    await tester.ensureVisible(find.text('Validasi contoh'));
    await tester.tap(find.text('Validasi contoh'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byType(TextField)).focusNode!.hasFocus, isTrue);
    expect(find.text('Isi angka contoh, misalnya 5,5.'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '5,5');
    await tester.pumpAndSettle();
    expect(find.text('Isi angka contoh, misalnya 5,5.'), findsNothing);
  });

  testWidgets('gallery stop ends busy simulation without a save', (tester) async {
    await openGallery(tester);
    await tester.ensureVisible(find.text('Simulasi proses'));
    await tester.tap(find.text('Simulasi proses'));
    await tester.pumpAndSettle();
    expect(find.text('Sedang diproses: Simulasi proses'), findsOneWidget);
    await tester.tap(find.text('Stop simulasi'));
    await tester.pumpAndSettle();
    expect(find.text('Sedang diproses: Simulasi proses'), findsNothing);
    expect(find.text('Simulasi proses'), findsOneWidget);
  });

  testWidgets('gallery categories preserve app branch on return', (tester) async {
    await openGallery(tester);
    await tester.tap(find.text('Metrik'));
    await tester.pumpAndSettle();
    expect(find.text('Repetisi contoh'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Profil — preview'), findsOneWidget);
  });
}
