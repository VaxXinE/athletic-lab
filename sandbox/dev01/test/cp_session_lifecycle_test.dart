import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:athletic_lab_dev01/features/workout/domain/sample_session_notes.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:flutter_test/flutter_test.dart';

void main(){
  test('warmup/cooldown facts not work sets; snapshot retained after correction and new run',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    expect(n.reportSessionPart(SessionPart.warmup,PartReport.reportedDone),isTrue);
    n.open('set-entry');n.editSet(Field.totalGrams,'5000');n.editSet(Field.reps,'12');n.recordSet();n.back();
    expect(n.reportSessionPart(SessionPart.cooldown,PartReport.skipped),isTrue);
    n.open('session-actions');expect(n.finishFixture(),isTrue);
    expect(n.history.sessions.single.actuals.length,1);
    expect(n.history.sessions.single.notes,(warmup:PartReport.reportedDone,cooldown:PartReport.skipped));
    expect(n.history.correct(1,0,'sample-1',Field.reps,11),isTrue);
    expect(n.history.sessions.single.notes,n.history.originals.single.notes);
    n.back();n.startOrResume();expect(n.sessionNotes.value,emptySessionNotes);
    expect(n.history.sessions.single.notes.warmup,PartReport.reportedDone);
  });
  test('paused finish allowed under hold; drafts must be explicitly discarded',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    n.open('set-entry');n.editSet(Field.totalGrams,'5000');n.recordSet();n.editSet(Field.reps,'12');
    n.back();n.open('readiness');n.setHold(true);
    expect(n.current,'readiness');n.back();n.select(AppSection.workout);
    expect(n.session,PreviewSession.paused);expect(n.hold,isTrue);
    expect(n.finishPausedFixture(),isFalse);expect(n.workout.hasDrafts,isTrue);
    expect(n.discardPausedDraft('sample-2'),isFalse);
    expect(n.discardPausedDraft('sample-1'),isTrue);
    expect(n.finishPausedFixture(),isTrue);
    expect(n.history.sessions.single.actuals['sample-1']!.outcome,SetOutcome.partial);
    expect(n.history.sessions.single.actuals['sample-1']!.fields[Field.reps],isNull);
    expect(n.finishPausedFixture(),isFalse);
  });
  test('paused report denied and lock preserves notes until destructive reset',(){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    n.reportSessionPart(SessionPart.warmup,PartReport.reportedDone);n.pause();
    expect(n.reportSessionPart(SessionPart.cooldown,PartReport.reportedDone),isFalse);
    n.enterRoot(PreviewRoot.locked);expect(n.sessionNotes.value.warmup,PartReport.reportedDone);
    expect(n.finishPausedFixture(),isFalse);
    n.enterRoot(PreviewRoot.boot);expect(n.sessionNotes.value,emptySessionNotes);
  });
}
