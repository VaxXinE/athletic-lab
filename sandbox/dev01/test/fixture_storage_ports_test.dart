import 'package:athletic_lab_dev01/features/workout/application/ports/fixture_storage_ports.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/memory_fixture_workout_store.dart';

const scope = (generationId: 'fixture-generation-a', deletionEpoch: 0);
const key = (sessionId: 'fixture-session-a', setId: 'fixture-set-a');
const target = TrainingTarget('fixture-slot-a', 'fixture-exercise-a',
  ExecutionMode.unilateralExternal, 'Fixture only');

SampleActual partial(int reps) => SampleActual.record(SetDraft(target, {
  Field.leftGrams: 5000, Field.leftReps: reps,
}));
SampleActual complete(int left, int right) => SampleActual.record(SetDraft(target, {
  Field.leftGrams: 5000, Field.leftReps: left,
  Field.rightGrams: 5000, Field.rightReps: right,
}));
FixtureWriteIntent intent(String id, SampleActual actual, {
  int revision = 0, int setRevision = 0, FixtureScope namespace = scope,
  FixtureWriteKind kind = FixtureWriteKind.confirm, FixtureSetKey setKey = key,
}) => FixtureWriteIntent(operationId: id, expected: (scope: namespace, revision: revision),
  key: setKey, expectedSetRevision: setRevision, kind: kind, actual: actual);

T valueOf<T>(FixtureResult<T> result) {
  expect(result, isA<FixtureSuccess<T>>());
  return (result as FixtureSuccess<T>).value;
}
void expectError<T>(FixtureResult<T> result, FixtureError error) {
  expect(result, isA<FixtureFailure<T>>());
  expect((result as FixtureFailure<T>).error, error);
}

void main() {
  late MemoryFixtureWorkoutStore store;
  late FixtureAccess access;
  setUp(() {
    store = MemoryFixtureWorkoutStore(scope: scope, targets: const {key: target});
    access = store.openFixtureAccess();
  });

  test('query starts empty only under explicit test access', () async {
    final queries = store as FixtureWorkoutQueries;
    expectError(await queries.read(FixtureAccess(), scope), FixtureError.locked);
    final snapshot = valueOf(await queries.read(access, scope));
    expect(snapshot.token.revision, 0);
    expect(snapshot.sets, isEmpty);
  });
  test('publish one simulated revision and immutable receipt, never durable', () async {
    final commands = store as FixtureWorkoutCommands;
    final mutation = valueOf(await commands.submit(access, intent('op-1', complete(12, 10))));
    expect(mutation.disposition, FixtureMutationDisposition.simulatedApplied);
    expect(mutation.receipt.durable, isFalse);
    final snapshot = valueOf(await store.read(access, scope));
    expect(snapshot.token.revision, 1);
    expect(snapshot.sets[key]!.effective.fields[Field.rightReps], 10);
    expect(snapshot.sets[key]!.revision, 1);
    expect(() => snapshot.sets.clear(), throwsUnsupportedError);
    expect(() => snapshot.sets[key]!.revisions.clear(), throwsUnsupportedError);
  });
  test('locked replay and reconciliation do not inspect receipt; rotating lease invalidates old', () async {
    final command = intent('op-1', partial(12));
    await store.submit(access, command);
    final count = store.receiptLookups;
    store.revokeFixtureAccess();
    expectError(await store.submit(access, command), FixtureError.locked);
    expectError(await store.reconcile(access, command), FixtureError.locked);
    final newer = store.openFixtureAccess();
    expectError(await store.submit(access, command), FixtureError.locked);
    expect(store.receiptLookups, count);
    expect(valueOf(await store.reconcile(newer, command)).durable, isFalse);
  });
  test('obsolete generation and deletion epoch rejected before lookup', () async {
    await store.submit(access, intent('op-1', partial(12)));
    final count = store.receiptLookups;
    for (final wrong in [
      (generationId: 'fixture-generation-b', deletionEpoch: 0),
      (generationId: scope.generationId, deletionEpoch: 1),
    ]) {
      final command = intent('op-1', partial(12), namespace: wrong);
      expectError(await store.submit(access, command), FixtureError.staleContext);
      expectError(await store.reconcile(access, command), FixtureError.staleContext);
      expectError(await store.read(access, wrong), FixtureError.staleContext);
    }
    expect(store.receiptLookups, count);
  });
  test('same typed operation replays despite stale expected revision without second effect', () async {
    final original = valueOf(await store.submit(access, intent('op-1', complete(12, 10))));
    final replay = valueOf(await store.submit(access, intent('op-1', complete(12, 10))));
    expect(replay.disposition, FixtureMutationDisposition.simulatedReplay);
    expect(replay.receipt, same(original.receipt));
    expect(valueOf(await store.read(access, scope)).token.revision, 1);
  });
  test('same ID different typed intent conflicts, including changed expected revision', () async {
    await store.submit(access, intent('op-1', complete(12, 10)));
    expectError(await store.submit(access, intent('op-1', complete(13, 10))), FixtureError.conflict);
    expectError(await store.reconcile(access, intent('op-1', complete(12, 10), revision: 1)), FixtureError.conflict);
    expect(valueOf(await store.read(access, scope)).token.revision, 1);
  });
  test('new operation cannot bypass expected revision or terminal slot', () async {
    await store.submit(access, intent('op-1', complete(12, 10)));
    expectError(await store.submit(access, intent('op-2', complete(12, 10))), FixtureError.staleContext);
    expectError(await store.submit(access, intent('op-3', complete(12, 10), revision: 1)), FixtureError.conflict);
    expectError(await store.submit(access, intent('op-4', complete(12, 10), revision: 1, setRevision: 1)), FixtureError.conflict);
    expect(valueOf(await store.read(access, scope)).token.revision, 1);
  });
  test('partial completion preserves known sides and rejects rewriting during confirm', () async {
    await store.submit(access, intent('op-1', partial(12)));
    expectError(await store.submit(access, intent('op-bad', complete(99, 10), revision: 1, setRevision: 1)), FixtureError.conflict);
    final result = valueOf(await store.submit(access, intent('op-2', complete(12, 10), revision: 1, setRevision: 1)));
    final history = valueOf(await store.read(access, scope)).sets[key]!;
    expect(result.receipt.setRevision, 2);
    expect(history.revisions.first.fields[Field.rightReps], isNull);
    expect(history.effective.fields[Field.leftReps], 12);
    expect(history.effective.fields[Field.rightReps], 10);
  });
  test('correction creates revision while preserving original and receipt replay does not overwrite', () async {
    final first = intent('op-1', complete(12, 10));
    await store.submit(access, first);
    final correction = intent('op-2', complete(13, 10), revision: 1, setRevision: 1, kind: FixtureWriteKind.correct);
    await store.submit(access, correction);
    final replay = valueOf(await store.submit(access, first));
    expect(replay.receipt.setRevision, 1);
    final snapshot = valueOf(await store.read(access, scope));
    expect(snapshot.token.revision, 2);
    expect(snapshot.sets[key]!.revisions.first.fields[Field.leftReps], 12);
    expect(snapshot.sets[key]!.effective.fields[Field.leftReps], 13);
    expect(snapshot.sets[key]!.effective.target, same(target));
  });
  test('correction cannot add missing fact or no-op', () async {
    await store.submit(access, intent('op-1', partial(12)));
    expectError(await store.submit(access, intent('op-2', complete(12, 10), revision: 1, setRevision: 1, kind: FixtureWriteKind.correct)), FixtureError.validation);
    expectError(await store.submit(access, intent('op-3', partial(12), revision: 1, setRevision: 1, kind: FixtureWriteKind.correct)), FixtureError.validation);
    expect(valueOf(await store.read(access, scope)).token.revision, 1);
  });
  test('known rollback changes neither fact, revision nor receipt', () async {
    final command = intent('op-1', complete(12, 10));
    store.nextFault = FixtureFault.rollbackBeforePublish;
    expectError(await store.submit(access, command), FixtureError.ioFailure);
    expectError(await store.reconcile(access, command), FixtureError.knownAbsent);
    final snapshot = valueOf(await store.read(access, scope));
    expect(snapshot.sets, isEmpty);
    expect(snapshot.token.revision, 0);
  });
  test('uncertain before publication reconciles absent, explicit same intent can then succeed', () async {
    final command = intent('op-1', complete(12, 10));
    store.nextFault = FixtureFault.uncertainBeforePublish;
    expectError(await store.submit(access, command), FixtureError.commitUncertain);
    expectError(await store.reconcile(access, command), FixtureError.knownAbsent);
    expect(valueOf(await store.submit(access, command)).disposition, FixtureMutationDisposition.simulatedApplied);
    expect(valueOf(await store.read(access, scope)).token.revision, 1);
  });
  test('lost reply after publication reconciles receipt, replay has no second effect', () async {
    final command = intent('op-1', complete(12, 10));
    store.nextFault = FixtureFault.lostReplyAfterPublish;
    expectError(await store.submit(access, command), FixtureError.commitUncertain);
    final receipt = valueOf(await store.reconcile(access, command));
    expect(receipt.durable, isFalse);
    final replay = valueOf(await store.submit(access, command));
    expect(replay.receipt, same(receipt));
    expect(replay.disposition, FixtureMutationDisposition.simulatedReplay);
    expect(valueOf(await store.read(access, scope)).token.revision, 1);
  });
  test('foreign target and missing stable set rejected without effect', () async {
    const other = TrainingTarget('fixture-slot-b', 'fixture-exercise-b', ExecutionMode.bodyweight, 'Fixture only');
    final bad = SampleActual.record(SetDraft(other, {Field.reps: 12}));
    expectError(await store.submit(access, intent('op-1', bad)), FixtureError.validation);
    expectError(await store.submit(access, intent('op-2', complete(12, 10),
      setKey: (sessionId: 'fixture-session-b', setId: 'fixture-set-b'))), FixtureError.notFound);
    expect(valueOf(await store.read(access, scope)).sets, isEmpty);
  });
  test('two competing intents in single isolate cannot both advance same expected revision', () async {
    final results = await Future.wait([
      store.submit(access, intent('op-1', partial(12))),
      store.submit(access, intent('op-2', partial(13))),
    ]);
    expect(results.whereType<FixtureSuccess<FixtureMutation>>().length, 1);
    expect(results.whereType<FixtureFailure<FixtureMutation>>().single.error, FixtureError.staleContext);
    expect(valueOf(await store.read(access, scope)).token.revision, 1);
  });
}
