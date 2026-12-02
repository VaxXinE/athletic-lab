import 'package:athletic_lab_dev01/app/protected_integration_boundary.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/core/design/protected_hold_panel.dart';
import 'package:athletic_lab_dev01/core/design/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reviewer ready never changes protected admission', () {
    final nav = PreviewNavigation()..openReadyFixture();
    expect(nav.ready, isTrue);
    for (final op in ProtectedOperation.values) {
      expect(ProtectedIntegrationBoundary.admission(op), ProtectedAdmission.hold);
    }
    expect(ProtectedIntegrationBoundary.providerConnected, isFalse);
    expect(ProtectedIntegrationBoundary.nativeSecurityConnected, isFalse);
    expect(ProtectedIntegrationBoundary.durableConfirmationAvailable, isFalse);
  });
  test('duplicate history sequence rejects finish without sealing active fixture', () {
    final nav = PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    expect(nav.history.capture(1, SampleWorkout()..seal()), isTrue);
    nav.open('session-actions');
    expect(nav.finishFixture(), isFalse);
    expect(nav.workout.sealed, isFalse);
    expect(nav.session, PreviewSession.active);
    expect(nav.finished, isFalse);
    expect(nav.history.sessions.length, 1);
  });
  testWidgets('protected HOLD surface has no operations in either theme', (tester) async {
    for (final brightness in Brightness.values) {
      await tester.pumpWidget(MaterialApp(theme: AppTheme.build(brightness),
        home: const Scaffold(body: ProtectedHoldPanel())));
      expect(find.text('Operasi masih HOLD'), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
      expect(find.byType(FilledButton), findsNothing);
      expect(find.byType(OutlinedButton), findsNothing);
      expect(tester.takeException(), isNull);
    }
  });
}
