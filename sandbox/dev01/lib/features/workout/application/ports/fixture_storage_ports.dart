import '../../domain/training_values.dart';

/// DEV06.1 contract specimen only. No production API, native proof, wire
/// format, physical schema, or durable result is implied by these types.
typedef FixtureScope = ({String generationId, int deletionEpoch});
typedef FixtureToken = ({FixtureScope scope, int revision});
typedef FixtureSetKey = ({String sessionId, String setId});

/// An opaque identity for test doubles, NOT an authorization credential.
/// Constructing one does not grant access to any double.
final class FixtureAccess {}

enum FixtureWriteKind { confirm, correct }
enum FixtureError {
  locked, staleContext, conflict, validation, notFound,
  knownAbsent, ioFailure, commitUncertain,
}
enum FixtureMutationDisposition { simulatedApplied, simulatedReplay }

sealed class FixtureResult<T> {
  const FixtureResult();
}
final class FixtureSuccess<T> extends FixtureResult<T> {
  const FixtureSuccess(this.value);
  final T value;
}
final class FixtureFailure<T> extends FixtureResult<T> {
  const FixtureFailure(this.error);
  final FixtureError error;
}

final class FixtureWriteIntent {
  const FixtureWriteIntent({
    required this.operationId,
    required this.expected,
    required this.key,
    required this.expectedSetRevision,
    required this.kind,
    required this.actual,
  });
  final String operationId;
  final FixtureToken expected;
  final FixtureSetKey key;
  final int expectedSetRevision;
  final FixtureWriteKind kind;
  final SampleActual actual;
}

final class FixtureSetHistory {
  FixtureSetHistory(List<SampleActual> revisions)
      : revisions = List<SampleActual>.unmodifiable(revisions) {
    if (revisions.isEmpty) throw ArgumentError('Fixture history must not be empty');
  }
  final List<SampleActual> revisions;
  int get revision => revisions.length;
  SampleActual get effective => revisions.last;
}

final class FixtureSnapshot {
  FixtureSnapshot(this.token, Map<FixtureSetKey, FixtureSetHistory> sets)
      : sets = Map<FixtureSetKey, FixtureSetHistory>.unmodifiable(sets);
  final FixtureToken token;
  final Map<FixtureSetKey, FixtureSetHistory> sets;
}

/// A test assertion artifact, never a production or durable receipt.
/// No intent digest, proof token, private field payload or secret.
final class FixtureReceipt {
  const FixtureReceipt(this.scope, this.operationId, this.key,
      this.committedRevision, this.setRevision);
  final FixtureScope scope;
  final String operationId;
  final FixtureSetKey key;
  final int committedRevision;
  final int setRevision;
  bool get durable => false;
}

final class FixtureMutation {
  const FixtureMutation(this.disposition, this.receipt);
  final FixtureMutationDisposition disposition;
  final FixtureReceipt receipt;
}

/// Application-facing candidate ports only; no implementation under lib/.
abstract interface class FixtureWorkoutQueries {
  Future<FixtureResult<FixtureSnapshot>> read(
    FixtureAccess access, FixtureScope scope);
}
abstract interface class FixtureWorkoutCommands {
  Future<FixtureResult<FixtureMutation>> submit(
    FixtureAccess access, FixtureWriteIntent intent);
  Future<FixtureResult<FixtureReceipt>> reconcile(
    FixtureAccess access, FixtureWriteIntent intent);
}
