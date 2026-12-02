import 'package:athletic_lab_dev01/app/athletic_lab_app.dart';
import 'package:athletic_lab_dev01/core/design/app_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('five synthetic branches and preview CTA', (tester) async {
    await tester.pumpWidget(const AthleticLabApp());
    await tester.ensureVisible(find.text('Buka contoh siap'));
    await tester.tap(find.text('Buka contoh siap'));
    await tester.pumpAndSettle();
    expect(find.text('Hari ini'), findsOneWidget);
    expect(find.text('DEV03 · NONPRODUCTION · DATA SINTETIS'), findsOneWidget);
    await tester.tap(find.text('Lihat preview latihan'));
    await tester.pumpAndSettle();
    expect(find.text('Latihan — preview'), findsOneWidget);
    const destinations = {'Program': 'Program latihan', 'Progres': 'Progres — preview',
      'Profil': 'Profil — preview', 'Beranda': 'Hari ini', 'Latihan': 'Latihan — preview'};
    for (final entry in destinations.entries) {
      await tester.tap(find.text(entry.key));
      await tester.pumpAndSettle();
      expect(find.text(entry.value), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
    expect(find.text('Mulai latihan'), findsNothing);
    expect(find.text('Konfirmasi set'), findsNothing);
  });
  testWidgets('theme changes preserve branch', (tester) async {
    await tester.pumpWidget(const AthleticLabApp());
    await tester.ensureVisible(find.text('Buka contoh siap'));
    await tester.tap(find.text('Buka contoh siap'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Progres'));
    await tester.pumpAndSettle();
    for (final entry in {'Tema gelap': AppPalette.dark, 'Tema terang': AppPalette.light}.entries) {
      await tester.tap(find.byTooltip('Pilih tema'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(entry.key));
      await tester.pumpAndSettle();
      final context = tester.element(find.text('Progres — preview'));
      expect(Theme.of(context).colorScheme.primary, entry.value.accent);
    }
  });
  testWidgets('compact enlarged text navigation', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 720);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(const AthleticLabApp());
    await tester.ensureVisible(find.text('Buka contoh siap'));
    await tester.tap(find.text('Buka contoh siap'));
    await tester.pumpAndSettle();
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Profil — preview'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
