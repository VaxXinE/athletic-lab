import 'package:athletic_lab_dev01/features/workout/application/ports/fixture_storage_ports.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';

/// TEST ONLY. No encryption, persistence, native auth, or crash guarantees.
/// All state is local to this object in one isolate.
enum FixtureFault { none, rollbackBeforePublish, uncertainBeforePublish, lostReplyAfterPublish }

typedef _RecordedOperation = ({FixtureWriteIntent intent, FixtureReceipt receipt});
final class _State {
  _State(this.revision, Map<FixtureSetKey, FixtureSetHistory> sets,
      Map<String, _RecordedOperation> operations)
      : sets = Map<FixtureSetKey, FixtureSetHistory>.unmodifiable(sets),
        operations = Map<String, _RecordedOperation>.unmodifiable(operations);
  final int revision;
  final Map<FixtureSetKey, FixtureSetHistory> sets;
  final Map<String, _RecordedOperation> operations;
}

/// Single synthetic writer. Async methods have no suspension point between
/// admission and publication. One state assignment models atomicity only.
final class MemoryFixtureWorkoutStore implements FixtureWorkoutQueries, FixtureWorkoutCommands {
  MemoryFixtureWorkoutStore({required this.scope, required Map<FixtureSetKey, TrainingTarget> targets})
      : _targets = Map<FixtureSetKey, TrainingTarget>.unmodifiable(targets);
  final FixtureScope scope;
  final Map<FixtureSetKey, TrainingTarget> _targets;
  _State _state = _State(0, {}, {});
  FixtureAccess? _lease;
  FixtureFault nextFault = FixtureFault.none;
  int receiptLookups = 0;

  FixtureAccess openFixtureAccess() => _lease = FixtureAccess();
  void revokeFixtureAccess() { _lease = null; }
  bool _allowed(FixtureAccess access) => _lease != null && identical(access, _lease);
  FixtureToken get _token => (scope: scope, revision: _state.revision);

  @override
  Future<FixtureResult<FixtureSnapshot>> read(FixtureAccess access, FixtureScope requested) async {
    if (!_allowed(access)) return const FixtureFailure(FixtureError.locked);
    if (requested != scope) return const FixtureFailure(FixtureError.staleContext);
    return FixtureSuccess(FixtureSnapshot(_token, _state.sets));
  }

  bool _sameTarget(TrainingTarget a, TrainingTarget b) =>
      a.id == b.id && a.exerciseId == b.exerciseId && a.mode == b.mode && a.label == b.label;

  /// Structural equality only; absent/null mean the same unknown here.
  /// Not a canonical serialization, digest or final intent registry.
  bool _sameIntent(FixtureWriteIntent a, FixtureWriteIntent b) =>
      a.operationId == b.operationId && a.expected == b.expected &&
      a.key == b.key && a.expectedSetRevision == b.expectedSetRevision &&
      a.kind == b.kind && _sameTarget(a.actual.target, b.actual.target) &&
      a.actual.outcome == b.actual.outcome && a.actual.rir == b.actual.rir &&
      fieldsByMode[a.actual.target.mode]!.every((f) => a.actual.fields[f] == b.actual.fields[f]);

  FixtureError? _admission(FixtureAccess access, FixtureWriteIntent intent) {
    if (!_allowed(access)) return FixtureError.locked;
    if (intent.expected.scope != scope) return FixtureError.staleContext;
    if (intent.operationId.trim().isEmpty || intent.expected.revision < 0 ||
        intent.expectedSetRevision < 0) return FixtureError.validation;
    return null;
  }
  _RecordedOperation? _lookup(String id) {
    receiptLookups++;
    return _state.operations[id];
  }

  bool _receiptStillExists(FixtureReceipt receipt) =>
      (_state.sets[receipt.key]?.revision ?? 0) >= receipt.setRevision;

  @override
  Future<FixtureResult<FixtureReceipt>> reconcile(FixtureAccess access, FixtureWriteIntent intent) async {
    final error = _admission(access, intent);
    if (error != null) return FixtureFailure(error);
    final old = _lookup(intent.operationId);
    if (old == null) return const FixtureFailure(FixtureError.knownAbsent);
    if (!_sameIntent(old.intent, intent)) return const FixtureFailure(FixtureError.conflict);
    if (!_receiptStillExists(old.receipt)) return const FixtureFailure(FixtureError.notFound);
    return FixtureSuccess(old.receipt);
  }

  @override
  Future<FixtureResult<FixtureMutation>> submit(FixtureAccess access, FixtureWriteIntent intent) async {
    final admission = _admission(access, intent);
    if (admission != null) return FixtureFailure(admission);
    // Authorize and check namespace BEFORE receipt lookup, including replay.
    final oldOperation = _lookup(intent.operationId);
    if (oldOperation != null) {
      if (!_sameIntent(oldOperation.intent, intent)) return const FixtureFailure(FixtureError.conflict);
      if (!_receiptStillExists(oldOperation.receipt)) return const FixtureFailure(FixtureError.notFound);
      return FixtureSuccess(FixtureMutation(FixtureMutationDisposition.simulatedReplay, oldOperation.receipt));
    }
    if (intent.expected != _token) return const FixtureFailure(FixtureError.staleContext);
    final target = _targets[intent.key];
    if (target == null) return const FixtureFailure(FixtureError.notFound);
    if (!_sameTarget(target, intent.actual.target) || intent.actual.outcome == SetOutcome.skipped) {
      return const FixtureFailure(FixtureError.validation);
    }
    final old = _state.sets[intent.key];
    if ((old?.revision ?? 0) != intent.expectedSetRevision) {
      return const FixtureFailure(FixtureError.conflict);
    }
    final before = old?.effective;
    final after = intent.actual;
    final fields = fieldsByMode[target.mode]!;
    if (intent.kind == FixtureWriteKind.confirm && before != null) {
      if (before.outcome != SetOutcome.partial ||
          (before.rir != null && before.rir != after.rir) ||
          fields.any((f) => before.fields[f] != null && before.fields[f] != after.fields[f]) ||
          !fields.any((f) => before.fields[f] == null && after.fields[f] != null)) {
        return const FixtureFailure(FixtureError.conflict);
      }
    }
    if (intent.kind == FixtureWriteKind.correct) {
      if (before == null || before.outcome != after.outcome || before.rir != after.rir ||
          fields.any((f) => (before.fields[f] == null) != (after.fields[f] == null)) ||
          !fields.any((f) => before.fields[f] != after.fields[f])) {
        return const FixtureFailure(FixtureError.validation);
      }
    }
    final fault = nextFault;
    nextFault = FixtureFault.none;
    if (fault == FixtureFault.rollbackBeforePublish) {
      return const FixtureFailure(FixtureError.ioFailure);
    }
    if (fault == FixtureFault.uncertainBeforePublish) {
      return const FixtureFailure(FixtureError.commitUncertain);
    }
    final next = FixtureSetHistory([...?old?.revisions, after]);
    final revision = _state.revision + 1;
    final receipt = FixtureReceipt(scope, intent.operationId, intent.key, revision, next.revision);
    // Only this synthetic state publication models an atomic write + receipt.
    // Timer, draft, decision effects and real database transactions are deferred.
    final candidate = _State(revision, {..._state.sets, intent.key: next},
      {..._state.operations, intent.operationId: (intent: intent, receipt: receipt)});
    _state = candidate;
    if (fault == FixtureFault.lostReplyAfterPublish) {
      return const FixtureFailure(FixtureError.commitUncertain);
    }
    return FixtureSuccess(FixtureMutation(FixtureMutationDisposition.simulatedApplied, receipt));
  }
}
