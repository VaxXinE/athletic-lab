import 'package:athletic_lab_dev01/app/athletic_lab_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> tapText(WidgetTester tester, String text) async {
  final finder = find.text(text);
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('boot and onboarding have no five tabs; completion opens ready preview', (tester) async {
    await tester.pumpWidget(const AthleticLabApp());
    expect(find.text('Pemeriksaan awal'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    await tapText(tester, 'Simulasi instalasi awal');
    await tapText(tester, 'Lanjut contoh peralatan');
    await tapText(tester, 'Lanjut tinjauan program');
    expect(find.byType(NavigationBar), findsNothing);
    await tapText(tester, 'Selesai onboarding contoh');
    expect(find.text('Hari ini'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('nested route preserved through tab switch and back', (tester) async {
    await tester.pumpWidget(const AthleticLabApp());
    await tapText(tester, 'Buka contoh siap');
    await tapText(tester, 'Program');
    await tapText(tester, 'Buka Pustaka latihan');
    await tapText(tester, 'Buka Panduan gerakan');
    await tapText(tester, 'Profil');
    await tapText(tester, 'Program');
    expect(find.text('Panduan gerakan'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Pustaka latihan'), findsOneWidget);
  });

  testWidgets('lock hides tabs and private context; reviewer return clears history', (tester) async {
    await tester.pumpWidget(const AthleticLabApp());
    await tapText(tester, 'Buka contoh siap');
    await tapText(tester, 'Profil');
    await tester.tap(find.byTooltip('Skenario reviewer'));
    await tester.pumpAndSettle();
    await tapText(tester, 'Simulasi terkunci');
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('Profil — preview'), findsNothing);
    await tapText(tester, 'Bantuan aman');
    await tapText(tester, 'Kembali');
    expect(find.text('Aplikasi terkunci'), findsOneWidget);
    await tapText(tester, 'Kembali ke contoh siap (bukan autentikasi)');
    expect(find.text('Hari ini'), findsOneWidget);
  });

  testWidgets('scoped preview stays non-operational', (tester) async {
    await tester.pumpWidget(const AthleticLabApp());
    await tapText(tester, 'Buka contoh siap');
    await tapText(tester, 'Profil');
    await tapText(tester, 'Buka Cadangan & pemulihan');
    await tapText(tester, 'Buka Buat cadangan');
    expect(find.text('Operasi masih HOLD'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('stop available on another tab and resume is explicit', (tester) async {
    await tester.pumpWidget(const AthleticLabApp());
    await tapText(tester, 'Buka contoh siap');
    await tapText(tester, 'Latihan');
    await tapText(tester, 'Mulai sesi contoh');
    expect(find.text('Latihan aktif'), findsOneWidget);
    await tapText(tester, 'Program');
    await tapText(tester, 'Stop sesi contoh');
    await tapText(tester, 'Latihan');
    expect(find.text('Lanjutkan sesi contoh'), findsOneWidget);
    await tapText(tester, 'Lanjutkan sesi contoh');
    expect(find.text('Latihan aktif'), findsOneWidget);
  });
}
